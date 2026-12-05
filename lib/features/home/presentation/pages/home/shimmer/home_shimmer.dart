import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      children: [
        const ShimmerCommon(height: 150, width: double.infinity, radius: 20),
        const SizedBox(height: 14),
        const Row(
          children: [
            Expanded(child: ShimmerCommon(height: 84, radius: 16)),
            SizedBox(width: 12),
            Expanded(child: ShimmerCommon(height: 84, radius: 16)),
          ],
        ),
        const SizedBox(height: 24),
        const ShimmerCommon(height: 18, width: 140, radius: 6),
        const SizedBox(height: 14),
        for (var i = 0; i < 4; i++) ...[
          const ShimmerCommon(height: 68, width: double.infinity, radius: 16),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}
