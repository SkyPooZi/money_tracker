import 'package:flutter/material.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';

Future<bool> showDeleteConfirmationDialog(
  BuildContext context, {
  required String title,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      final textTheme = Theme.of(dialogContext).textTheme;
      return AlertDialog(
        backgroundColor: ColorsResources.colorsWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          'Hapus transaksi?',
          style: textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        content: Text(
          '"$title" akan dihapus permanen dan tidak bisa dikembalikan.',
          style: textTheme.bodySmall,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(
              'Batal',
              style: textTheme.bodySmall?.copyWith(
                color: ColorsResources.greyLight,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(
              'Hapus',
              style: textTheme.bodySmall?.copyWith(
                color: ColorsResources.colorsExpense,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      );
    },
  );
  return result ?? false;
}
