import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/bloc/data_changed/data_changed_cubit.dart';
import 'package:money_tracker/common/common_button.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/core/helper/error_widget.dart';
import 'package:money_tracker/core/helper/snackbar.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/presentation/utils/delete_confirmation_dialog.dart';

import '../bloc/detail_transaction/detail_transaction_bloc.dart';
import '../shimmer/detail_transaction_shimmer.dart';
import '../widget/detail_header_card.dart';
import '../widget/detail_info_card.dart';

class DetailTransactionScreen extends StatefulWidget {
  final int id;

  const DetailTransactionScreen({super.key, required this.id});

  @override
  State<DetailTransactionScreen> createState() =>
      _DetailTransactionScreenState();
}

class _DetailTransactionScreenState extends State<DetailTransactionScreen> {
  late final DetailTransactionBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<DetailTransactionBloc>()
      ..add(DetailTransactionEvent.started(widget.id));
  }

  @override
  void dispose() {
    if (!_bloc.isClosed) _bloc.add(const DetailTransactionEvent.reset());
    super.dispose();
  }

  Future<void> _confirmDelete(String title) async {
    final confirmed = await showDeleteConfirmationDialog(context, title: title);
    if (confirmed) _bloc.add(DetailTransactionEvent.delete(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<DataChangedCubit, DataChangedState>(
          listener: (context, state) {
            if (_bloc.state is DetailTransactionLoaded) {
              _bloc.add(DetailTransactionEvent.refresh(widget.id));
            }
          },
        ),
        BlocListener<DetailTransactionBloc, DetailTransactionState>(
          listenWhen: (previous, current) =>
              current is DetailTransactionDeleted ||
              (previous is DetailTransactionLoaded &&
                  current is DetailTransactionError),
          listener: (context, state) {
            if (state is DetailTransactionDeleted) {
              SnackBarSuccess.showSuccess(
                context,
                'Transaksi berhasil dihapus',
              );
              context.read<DataChangedCubit>().notifyChanged();
              context.pop();
            } else if (state is DetailTransactionError) {
              SnackBarError.showError(context, state.failure.message);
            }
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Detail Transaksi')),
        body: BlocBuilder<DetailTransactionBloc, DetailTransactionState>(
          builder: (context, state) {
            return switch (state) {
              DetailTransactionLoaded(:final transaction) => SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      DetailHeaderCard(transaction: transaction),
                      const SizedBox(height: 16),
                      DetailInfoCard(transaction: transaction),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: CommonButton(
                              key: const Key('detail_delete_button'),
                              text: 'Hapus',
                              haveRequirement: false,
                              onPressed: () => _confirmDelete(transaction.title),
                              textColor: ColorsResources.colorsExpense,
                              borderColor: ColorsResources.colorsExpense,
                              borderWidth: 1.5,
                              elevation: 0,
                              borderRadius: 12,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: CommonButton(
                              key: const Key('detail_edit_button'),
                              text: 'Edit',
                              haveRequirement: false,
                              isSelected: true,
                              onPressed: () => context.pushNamed(
                                Routes.editTransaction,
                                pathParameters: {'id': '${widget.id}'},
                              ),
                              borderRadius: 12,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              DetailTransactionError(:final failure) => ErrorWidgetCustom(
                error: failure.message,
              ),
              _ => const DetailTransactionShimmer(),
            };
          },
        ),
      ),
    );
  }
}
