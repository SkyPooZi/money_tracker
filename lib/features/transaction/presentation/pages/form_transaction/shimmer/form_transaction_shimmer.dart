import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class FormTransactionShimmer extends StatelessWidget {
  const FormTransactionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < 5; i++) ...[
            const ShimmerCommon(height: 14, width: 110, radius: 6),
            const SizedBox(height: 10),
            const ShimmerCommon(height: 48, width: double.infinity, radius: 10),
            const SizedBox(height: 18),
          ],
        ],
      ),
    );
  }
}
