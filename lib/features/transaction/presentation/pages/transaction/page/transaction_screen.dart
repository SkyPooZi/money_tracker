import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_tracker/common/bloc/data_changed/data_changed_cubit.dart';
import 'package:money_tracker/common/common_empty_widget.dart';
import 'package:money_tracker/core/helper/error_widget.dart';
import 'package:money_tracker/core/helper/snackbar.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';
import 'package:money_tracker/features/transaction/presentation/utils/delete_confirmation_dialog.dart';

import '../bloc/transaction/transaction_bloc.dart';
import '../shimmer/transaction_shimmer.dart';
import '../widget/transaction_list_view.dart';

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key});

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<TransactionBloc>();
    if (bloc.state is TransactionInitial) {
      bloc.add(const TransactionEvent.started());
    }
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<TransactionBloc>();
    bloc.add(const TransactionEvent.refresh());
    await bloc.stream.first.timeout(
      const Duration(seconds: 2),
      onTimeout: () => bloc.state,
    );
  }

  Future<void> _onDelete(TransactionEntity transaction) async {
    final bloc = context.read<TransactionBloc>();
    final confirmed = await showDeleteConfirmationDialog(
      context,
      title: transaction.title,
    );
    if (confirmed && transaction.id != null) {
      bloc.add(TransactionEvent.delete(transaction.id!));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transaksi')),
      body: BlocConsumer<TransactionBloc, TransactionState>(
        listener: (context, state) {
          if (state is TransactionLoaded &&
              state.action == TransactionAction.deleted) {
            SnackBarSuccess.showSuccess(context, 'Transaksi berhasil dihapus');
            context.read<DataChangedCubit>().notifyChanged();
          } else if (state is TransactionError &&
              state.listTransaction.isNotEmpty) {
            SnackBarError.showError(context, state.failure.message);
          }
        },
        builder: (context, state) {
          if (state is TransactionInitial || state is TransactionLoading) {
            return const TransactionShimmer();
          }

          final transactions = state.listTransaction;
          final Widget content;
          if (state is TransactionError && transactions.isEmpty) {
            content = ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [ErrorWidgetCustom(error: state.failure.message)],
            );
          } else if (transactions.isEmpty) {
            content = ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.6,
                  child: const CommonEmptyWidget(
                    icon: Icons.receipt_long_outlined,
                    title: 'Belum ada transaksi',
                    message: 'Tekan tombol + untuk mencatat transaksi pertamamu.',
                  ),
                ),
              ],
            );
          } else {
            content = TransactionListView(
              transactions: transactions,
              onDelete: _onDelete,
            );
          }

          return RefreshIndicator(onRefresh: _onRefresh, child: content);
        },
      ),
    );
  }
}
