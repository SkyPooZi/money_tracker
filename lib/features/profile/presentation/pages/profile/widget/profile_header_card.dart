import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_tracker/common/bloc/user/user_profile_cubit.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';

class ProfileHeaderCard extends StatelessWidget {
  const ProfileHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BlocBuilder<UserProfileCubit, UserProfileState>(
      builder: (context, state) {
        final initial = state.name.trim().isEmpty
            ? '?'
            : state.name.trim()[0].toUpperCase();
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ColorsResources.gradientStart,
                ColorsResources.secondaryLight,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: ColorsResources.colorsWhite,
                child: Text(
                  initial,
                  style: textTheme.headlineSmall?.copyWith(
                    color: ColorsResources.primaryLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                state.name,
                key: const Key('profile_name'),
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(
                  color: ColorsResources.colorsWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                state.description,
                key: const Key('profile_description'),
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(
                  color: ColorsResources.colorsWhite.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
