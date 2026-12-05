import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/profile/domain/entities/profile_stats_entity.dart';

class ProfileStatsCard extends StatelessWidget {
  final ProfileStatsEntity stats;

  const ProfileStatsCard({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    final format = FormatService();
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            _StatRow(
              label: 'Total Transaksi',
              value: '${stats.totalTransactions}',
              valueKey: const Key('stat_count'),
            ),
            const Divider(height: 1),
            _StatRow(
              label: 'Total Pemasukan',
              value: format.toCurrency(stats.totalIncome),
              color: ColorsResources.colorsIncome,
              valueKey: const Key('stat_income'),
            ),
            const Divider(height: 1),
            _StatRow(
              label: 'Total Pengeluaran',
              value: format.toCurrency(stats.totalExpense),
              color: ColorsResources.colorsExpense,
              valueKey: const Key('stat_expense'),
            ),
            const Divider(height: 1),
            _StatRow(
              label: 'Saldo',
              value: format.toCurrency(stats.balance),
              color: ColorsResources.primaryLight,
              valueKey: const Key('stat_balance'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? color;
  final Key valueKey;

  const _StatRow({
    required this.label,
    required this.value,
    required this.valueKey,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                key: valueKey,
                style: textTheme.bodySmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
