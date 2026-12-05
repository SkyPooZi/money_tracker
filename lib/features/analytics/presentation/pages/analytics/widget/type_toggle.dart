import 'package:flutter/material.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_type.dart';

class TypeToggle extends StatelessWidget {
  final TransactionType selected;
  final ValueChanged<TransactionType> onChanged;

  const TypeToggle({super.key, required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    const order = [TransactionType.expense, TransactionType.income];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: ColorsResources.colorsWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          for (final type in order)
            Expanded(
              child: GestureDetector(
                key: Key('toggle_${type.dbValue}'),
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(type),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selected == type
                        ? ColorsResources.primaryLight
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Text(
                    type.label,
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: selected == type
                          ? ColorsResources.colorsWhite
                          : ColorsResources.greyLight,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
