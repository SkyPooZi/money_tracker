import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_tracker/common/bloc/user/user_profile_cubit.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocBuilder<UserProfileCubit, UserProfileState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, ${state.name}! 👋',
              key: const Key('home_greeting'),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.titleLarge?.copyWith(
                color: ColorsResources.colorsWhite,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Kelola keuanganmu dengan lebih baik',
              style: textTheme.bodySmall?.copyWith(
                color: ColorsResources.colorsWhite.withValues(alpha: 0.9),
              ),
            ),
          ],
        );
      },
    );
  }
}
