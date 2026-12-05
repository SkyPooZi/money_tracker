import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';

class CategoryTransactionsSummary extends StatelessWidget {
  final List<TransactionEntity> transactions;

  const CategoryTransactionsSummary({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final total = transactions.fold<double>(0, (sum, t) => sum + t.amount);
    final isIncome = transactions.isNotEmpty && transactions.first.isIncome;
    final color = isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total',
                    style: textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      FormatService().toCurrency(total),
                      key: const Key('category_total'),
                      style: textTheme.bodyLarge?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              '${transactions.length} transaksi',
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
