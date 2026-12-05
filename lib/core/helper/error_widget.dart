import 'package:flutter/material.dart';

import '../styles/colors/colors.dart';

class ErrorWidgetCustom extends StatelessWidget {
  final String error;

  const ErrorWidgetCustom({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: screenWidth * 0.2),
        const Icon(
          Icons.error_outline,
          size: 56,
          color: ColorsResources.colorsExpense,
        ),
        const SizedBox(height: 12),
        Text(
          'Oh no!',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
          textAlign: TextAlign.center,
        ),
        Text(
          '$error\nSilahkan Refresh',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.w400,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
