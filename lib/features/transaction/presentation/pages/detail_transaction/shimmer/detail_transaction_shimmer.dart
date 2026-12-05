import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class DetailTransactionShimmer extends StatelessWidget {
  const DetailTransactionShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          ShimmerCommon(height: 170, width: double.infinity, radius: 16),
          SizedBox(height: 16),
          ShimmerCommon(height: 230, width: double.infinity, radius: 16),
        ],
      ),
    );
  }
}
