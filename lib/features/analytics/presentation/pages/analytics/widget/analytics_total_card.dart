import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_type.dart';

class AnalyticsTotalCard extends StatelessWidget {
  final TransactionType type;
  final double total;
  final int count;

  const AnalyticsTotalCard({
    super.key,
    required this.type,
    required this.total,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final color = type.isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;
    final soft = type.isIncome
        ? ColorsResources.colorsIncomeSoft
        : ColorsResources.colorsExpenseSoft;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
              child: Icon(
                type.isIncome ? Icons.south_west : Icons.north_east,
                color: color,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total ${type.label}',
                    style: textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      FormatService().toCurrency(total),
                      key: const Key('analytics_total'),
                      style: textTheme.titleLarge?.copyWith(
                        color: color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '$count transaksi',
                    style: textTheme.labelLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
