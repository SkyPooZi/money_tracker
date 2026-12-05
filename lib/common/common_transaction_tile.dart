import 'package:flutter/material.dart';

import '../core/service/formatted_service.dart';
import '../core/styles/colors/colors.dart';
import '../features/transaction/domain/entities/transaction_entity.dart';
import '../features/transaction/presentation/utils/category_icons.dart';

class CommonTransactionTile extends StatelessWidget {
  final TransactionEntity transaction;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;
  final bool useRelativeDate;
  final bool showCategory;

  const CommonTransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
    this.onEdit,
    this.onDelete,
    this.useRelativeDate = false,
    this.showCategory = true,
  });

  @override
  Widget build(BuildContext context) {
    final formatService = FormatService();
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isIncome = transaction.isIncome;
    final color = isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;
    final soft = isIncome
        ? ColorsResources.colorsIncomeSoft
        : ColorsResources.colorsExpenseSoft;
    final dateText = useRelativeDate
        ? formatService.toRelativeDate(transaction.date)
        : formatService.formattedDate.format(transaction.date);
    final hasActions = onEdit != null || onDelete != null;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: soft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  CategoryIcons.of(transaction.category),
                  color: color,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transaction.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      showCategory ? '${transaction.category} • $dateText' : dateText,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.labelLarge?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatService.toSignedCurrency(
                      transaction.amount,
                      isIncome: isIncome,
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: color,
                    ),
                  ),
                  if (hasActions)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (onEdit != null)
                          _ActionButton(
                            icon: Icons.edit_outlined,
                            tooltip: 'Edit',
                            color: ColorsResources.primaryLight,
                            onPressed: onEdit!,
                          ),
                        if (onDelete != null)
                          _ActionButton(
                            icon: Icons.delete_outline,
                            tooltip: 'Hapus',
                            color: ColorsResources.colorsExpense,
                            onPressed: onDelete!,
                          ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color color;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon, size: 20, color: color),
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.all(4),
      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
    );
  }
}
