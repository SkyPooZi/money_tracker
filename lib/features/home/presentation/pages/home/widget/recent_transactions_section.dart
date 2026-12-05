import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/common_empty_widget.dart';
import 'package:money_tracker/common/common_transaction_tile.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/features/navigation/presentation/bloc/navbar_cubit.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';

class RecentTransactionsSection extends StatelessWidget {
  final List<TransactionEntity> transactions;

  const RecentTransactionsSection({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Transaksi Terbaru',
                style: textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            TextButton(
              key: const Key('see_all_button'),
              onPressed: () => context.read<NavbarCubit>().loadNavbar(3),
              child: Text(
                'Lihat Semua',
                style: textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (transactions.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: CommonEmptyWidget(
              icon: Icons.receipt_long_outlined,
              title: 'Belum ada transaksi',
              message: 'Tekan tombol + untuk mencatat transaksi pertamamu.',
            ),
          )
        else
          for (final transaction in transactions) ...[
            CommonTransactionTile(
              transaction: transaction,
              useRelativeDate: true,
              showCategory: false,
              onTap: () => context.pushNamed(
                Routes.detailTransaction,
                pathParameters: {'id': '${transaction.id}'},
              ),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }
}
