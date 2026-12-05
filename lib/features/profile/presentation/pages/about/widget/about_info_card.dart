import 'package:flutter/material.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';

class AboutInfoCard extends StatelessWidget {
  const AboutInfoCard({super.key});

  static const _items = <(String, String)>[
    ('Versi', '1.0.0'),
    ('Penyimpanan', 'SQLite (money_tracker.db)'),
    ('State management', 'BLoC'),
    ('Arsitektur', 'Clean Architecture'),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            color: ColorsResources.primaryLight,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.account_balance_wallet_rounded,
            color: ColorsResources.colorsWhite,
            size: 40,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          'Money Tracker',
          style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Catat pemasukan dan pengeluaranmu dengan mudah.',
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                for (var i = 0; i < _items.length; i++) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            _items[i].$1,
                            style: textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                        Flexible(
                          child: Text(
                            _items[i].$2,
                            textAlign: TextAlign.right,
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (i != _items.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
