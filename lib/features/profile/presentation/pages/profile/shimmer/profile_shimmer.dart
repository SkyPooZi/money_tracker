import 'package:flutter/material.dart';
import 'package:money_tracker/common/shimmer_common.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          ShimmerCommon(height: 170, width: double.infinity, radius: 20),
          SizedBox(height: 14),
          ShimmerCommon(height: 120, width: double.infinity, radius: 16),
        ],
      ),
    );
  }
}
