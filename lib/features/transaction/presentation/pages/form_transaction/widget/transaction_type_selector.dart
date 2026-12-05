import 'package:flutter/material.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_type.dart';

class TransactionTypeSelector extends StatelessWidget {
  final TransactionType? selected;
  final ValueChanged<TransactionType> onChanged;
  final String? errorText;

  const TransactionTypeSelector({
    super.key,
    required this.selected,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Jenis Transaksi', style: textTheme.bodyMedium),
        const SizedBox(height: 10),
        Row(
          children: [
            for (final type in TransactionType.values) ...[
              Expanded(
                child: _TypeOption(
                  key: Key('type_${type.dbValue}'),
                  type: type,
                  isSelected: selected == type,
                  onTap: () => onChanged(type),
                ),
              ),
              if (type != TransactionType.values.last) const SizedBox(width: 12),
            ],
          ],
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(
              errorText!,
              style: textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }
}

class _TypeOption extends StatelessWidget {
  final TransactionType type;
  final bool isSelected;
  final VoidCallback onTap;

  const _TypeOption({
    super.key,
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = type.isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;
    final soft = type.isIncome
        ? ColorsResources.colorsIncomeSoft
        : ColorsResources.colorsExpenseSoft;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? soft : ColorsResources.colorsWhite,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? color : ColorsResources.stroke,
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              type.isIncome ? Icons.south_west : Icons.north_east,
              size: 18,
              color: isSelected ? color : ColorsResources.greyLight,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                type.label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected ? color : ColorsResources.greyLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
