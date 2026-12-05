import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class CategoryTransactionsShimmer extends StatelessWidget {
  const CategoryTransactionsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        for (var i = 0; i < 6; i++) ...[
          const ShimmerCommon(height: 68, width: double.infinity, radius: 16),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
