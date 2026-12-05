import 'package:flutter/material.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_categories.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_type.dart';
import 'package:money_tracker/features/transaction/presentation/utils/category_icons.dart';

class CategoryDropdown extends StatelessWidget {
  final TransactionType? type;
  final String? value;
  final ValueChanged<String?> onChanged;
  final String? errorText;

  const CategoryDropdown({
    super.key,
    required this.type,
    required this.value,
    required this.onChanged,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final categories = type == null
        ? const <String>[]
        : TransactionCategories.byType(type!);

    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(width: 1.5, color: color),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Kategori', style: textTheme.bodyMedium),
        const SizedBox(height: 10),
        DropdownButtonFormField<String>(
          key: ValueKey('category_${type?.dbValue}_$value'),
          initialValue: categories.contains(value) ? value : null,
          isExpanded: true,
          style: textTheme.bodySmall,
          dropdownColor: ColorsResources.colorsWhite,
          icon: const Icon(Icons.keyboard_arrow_down),
          hint: Text(
            type == null ? 'Pilih jenis transaksi dulu' : 'Pilih kategori',
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurface),
          ),
          items: [
            for (final category in categories)
              DropdownMenuItem<String>(
                value: category,
                child: Row(
                  children: [
                    Icon(
                      CategoryIcons.of(category),
                      size: 18,
                      color: ColorsResources.primaryLight,
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(category, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                ),
              ),
          ],
          onChanged: type == null ? null : onChanged,
          decoration: InputDecoration(
            filled: true,
            fillColor: Theme.of(context).cardColor,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 10,
            ),
            errorText: errorText,
            errorStyle: textTheme.labelLarge?.copyWith(color: colorScheme.error),
            enabledBorder: border(colorScheme.primary),
            focusedBorder: border(colorScheme.primary),
            disabledBorder: border(ColorsResources.stroke),
            errorBorder: border(colorScheme.error),
            focusedErrorBorder: border(colorScheme.error),
          ),
        ),
      ],
    );
  }
}
