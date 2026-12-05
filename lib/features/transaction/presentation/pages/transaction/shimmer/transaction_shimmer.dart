import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class TransactionShimmer extends StatelessWidget {
  const TransactionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.all(16),
      itemCount: 7,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, _) => const Row(
        children: [
          ShimmerCommon(height: 44, width: 44, radius: 22),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ShimmerCommon(height: 14, width: 140, radius: 6),
                SizedBox(height: 8),
                ShimmerCommon(height: 12, width: 100, radius: 6),
              ],
            ),
          ),
          ShimmerCommon(height: 14, width: 80, radius: 6),
        ],
      ),
    );
  }
}
