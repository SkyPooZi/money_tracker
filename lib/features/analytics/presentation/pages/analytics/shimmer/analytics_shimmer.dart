import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class AnalyticsShimmer extends StatelessWidget {
  const AnalyticsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        const ShimmerCommon(height: 46, width: double.infinity, radius: 12),
        const SizedBox(height: 16),
        const ShimmerCommon(height: 110, width: double.infinity, radius: 16),
        const SizedBox(height: 20),
        for (var i = 0; i < 4; i++) ...[
          const ShimmerCommon(height: 76, width: double.infinity, radius: 16),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
