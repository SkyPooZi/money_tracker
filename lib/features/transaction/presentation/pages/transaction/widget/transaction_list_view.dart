import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/common_transaction_tile.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';

class TransactionListView extends StatelessWidget {
  final List<TransactionEntity> transactions;
  final ValueChanged<TransactionEntity> onDelete;

  const TransactionListView({
    super.key,
    required this.transactions,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      itemCount: transactions.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        return CommonTransactionTile(
          transaction: transaction,
          onTap: () => context.pushNamed(
            Routes.detailTransaction,
            pathParameters: {'id': '${transaction.id}'},
          ),
          onEdit: () => context.pushNamed(
            Routes.editTransaction,
            pathParameters: {'id': '${transaction.id}'},
          ),
          onDelete: () => onDelete(transaction),
        );
      },
    );
  }
}
