import 'package:flutter/material.dart';
import 'package:money_tracker/core/service/formatted_service.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_entity.dart';
import 'package:money_tracker/features/transaction/presentation/utils/category_icons.dart';

class DetailHeaderCard extends StatelessWidget {
  final TransactionEntity transaction;

  const DetailHeaderCard({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isIncome = transaction.isIncome;
    final color = isIncome
        ? ColorsResources.colorsIncome
        : ColorsResources.colorsExpense;
    final soft = isIncome
        ? ColorsResources.colorsIncomeSoft
        : ColorsResources.colorsExpenseSoft;

    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(color: soft, shape: BoxShape.circle),
              child: Icon(
                CategoryIcons.of(transaction.category),
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              transaction.title,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              FormatService().toSignedCurrency(
                transaction.amount,
                isIncome: isIncome,
              ),
              key: const Key('detail_amount'),
              style: textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: soft,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                transaction.type.label,
                style: textTheme.labelLarge?.copyWith(
                  color: color,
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
