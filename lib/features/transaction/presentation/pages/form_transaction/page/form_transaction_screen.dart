import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/bloc/data_changed/data_changed_cubit.dart';
import 'package:money_tracker/common/common_button.dart';
import 'package:money_tracker/common/common_text_field.dart';
import 'package:money_tracker/core/helper/error_widget.dart';
import 'package:money_tracker/core/helper/snackbar.dart';

import '../bloc/form_transaction/form_transaction_bloc.dart';
import '../shimmer/form_transaction_shimmer.dart';
import '../widget/category_dropdown.dart';
import '../widget/date_picker_field.dart';
import '../widget/transaction_type_selector.dart';

class FormTransactionScreen extends StatefulWidget {
  final int? id;

  const FormTransactionScreen({super.key, this.id});

  @override
  State<FormTransactionScreen> createState() => _FormTransactionScreenState();
}

class _FormTransactionScreenState extends State<FormTransactionScreen> {
  late final FormTransactionBloc _bloc;
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _bloc = context.read<FormTransactionBloc>()
      ..add(FormTransactionEvent.started(id: widget.id));
  }

  @override
  void dispose() {
    if (!_bloc.isClosed) _bloc.add(const FormTransactionEvent.reset());
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _fillControllers(FormTransactionState state) {
    _titleController.text = state.title;
    _amountController.text = state.amountInput;
    _noteController.text = state.note;
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.id != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Transaksi' : 'Tambah Transaksi'),
      ),
      body: MultiBlocListener(
        listeners: [
          BlocListener<FormTransactionBloc, FormTransactionState>(
            listenWhen: (prev, curr) => prev.loadVersion != curr.loadVersion,
            listener: (context, state) {
              if (state.status == FormTransactionStatus.ready) {
                _fillControllers(state);
              }
            },
          ),
          BlocListener<FormTransactionBloc, FormTransactionState>(
            listenWhen: (prev, curr) =>
                prev.status == FormTransactionStatus.loading &&
                curr.status == FormTransactionStatus.ready,
            listener: (context, state) => _fillControllers(state),
          ),
          BlocListener<FormTransactionBloc, FormTransactionState>(
            listenWhen: (prev, curr) => prev.status != curr.status,
            listener: (context, state) {
              if (state.status == FormTransactionStatus.success) {
                SnackBarSuccess.showSuccess(
                  context,
                  isEditing
                      ? 'Transaksi berhasil diperbarui'
                      : 'Transaksi berhasil ditambahkan',
                );
                context.read<DataChangedCubit>().notifyChanged();
                context.pop();
              } else if (state.status == FormTransactionStatus.failure) {
                SnackBarError.showError(
                  context,
                  state.errorMessage ?? 'Gagal menyimpan transaksi',
                );
              }
            },
          ),
        ],
        child: BlocBuilder<FormTransactionBloc, FormTransactionState>(
          builder: (context, state) {
            if (state.status == FormTransactionStatus.initial ||
                state.status == FormTransactionStatus.loading) {
              return const FormTransactionShimmer();
            }
            if (state.status == FormTransactionStatus.loadFailed) {
              return ErrorWidgetCustom(
                error: state.errorMessage ?? 'Transaksi tidak ditemukan',
              );
            }

            final isSubmitting =
                state.status == FormTransactionStatus.submitting;

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TransactionTypeSelector(
                      selected: state.type,
                      errorText: state.typeError,
                      onChanged: (type) => _bloc.add(
                        FormTransactionEvent.typeChanged(type),
                      ),
                    ),
                    const SizedBox(height: 18),
                    CommonTextFormField(
                      key: const Key('title_field'),
                      title: 'Nama Transaksi',
                      hint: 'Contoh: Makan siang',
                      type: TextInputType.text,
                      controller: _titleController,
                      validator: (_) => state.titleError,
                      onChanged: (value) => _bloc.add(
                        FormTransactionEvent.titleChanged(value),
                      ),
                    ),
                    const SizedBox(height: 8),
                    CategoryDropdown(
                      type: state.type,
                      value: state.category,
                      errorText: state.categoryError,
                      onChanged: (category) => _bloc.add(
                        FormTransactionEvent.categoryChanged(category),
                      ),
                    ),
                    const SizedBox(height: 18),
                    CommonTextFormField(
                      key: const Key('amount_field'),
                      title: 'Nominal',
                      hint: '0',
                      prefixText: 'Rp ',
                      type: const TextInputType.numberWithOptions(
                        signed: true,
                        decimal: true,
                      ),
                      controller: _amountController,
                      filteringTextInputFormatter:
                          FilteringTextInputFormatter.allow(RegExp(r'[0-9.\-]')),
                      validator: (_) => state.amountError,
                      onChanged: (value) => _bloc.add(
                        FormTransactionEvent.amountChanged(value),
                      ),
                    ),
                    const SizedBox(height: 8),
                    DatePickerField(
                      date: state.date,
                      onChanged: (date) =>
                          _bloc.add(FormTransactionEvent.dateChanged(date)),
                    ),
                    const SizedBox(height: 18),
                    CommonTextFormField(
                      key: const Key('note_field'),
                      title: 'Catatan (opsional)',
                      hint: 'Tambahkan catatan',
                      type: TextInputType.multiline,
                      maxline: 3,
                      controller: _noteController,
                      onChanged: (value) =>
                          _bloc.add(FormTransactionEvent.noteChanged(value)),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: CommonButton(
                        key: const Key('save_button'),
                        text: isEditing ? 'Simpan Perubahan' : 'Simpan',
                        haveRequirement: false,
                        isSelected: true,
                        isLoading: isSubmitting,
                        onPressed: () => _bloc.add(
                          const FormTransactionEvent.submitted(),
                        ),
                        borderRadius: 12,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
