import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';

class DetailInfoCard extends StatelessWidget {
  final TransactionEntity transaction;

  const DetailInfoCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final note = transaction.note.trim();
    final rows = <(String, String)>[
      ('Jenis', transaction.type.label),
      ('Kategori', transaction.category),
      ('Tanggal', FormatService().fullDate.format(transaction.date)),
      ('Catatan', note.isEmpty ? '-' : note),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              _InfoRow(label: rows[i].$1, value: rows[i].$2),
              if (i != rows.length - 1) const Divider(height: 1),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
