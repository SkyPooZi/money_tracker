import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/analytics/domain/entities/category_total_entity.dart';
import 'package:money_tracker/features/transaction/presentation/utils/category_icons.dart';

class CategoryBreakdownTile extends StatelessWidget {
  final CategoryTotalEntity item;
  final double grandTotal;
  final VoidCallback onTap;

  const CategoryBreakdownTile({
    super.key,
    required this.item,
    required this.grandTotal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isIncome = item.type.isIncome;
    final color = isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;
    final soft = isIncome
        ? ColorsResources.colorsIncomeSoft
        : ColorsResources.colorsExpenseSoft;
    final fraction = grandTotal <= 0 ? 0.0 : (item.total / grandTotal);
    final percent = (fraction * 100).toStringAsFixed(0);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
                    child: Icon(CategoryIcons.of(item.category), color: color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${item.count} transaksi',
                          style: textTheme.labelLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface,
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
                        FormatService().toCurrency(item.total),
                        style: textTheme.bodySmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '$percent%',
                        style: textTheme.labelLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: fraction.clamp(0.0, 1.0),
                  minHeight: 6,
                  color: color,
                  backgroundColor: soft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
