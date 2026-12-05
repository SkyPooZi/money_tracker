import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_tracker/common/bloc/user/user_profile_cubit.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';
import 'package:money_tracker/features/navigation/presentation/bloc/navbar_cubit.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  static const _items = <(IconData, String, int)>[
    (Icons.home_rounded, 'Beranda', 0),
    (Icons.bar_chart_rounded, 'Analitik', 1),
    (Icons.receipt_long_rounded, 'Transaksi', 3),
    (Icons.person_rounded, 'Profil', 4),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Drawer(
      backgroundColor: ColorsResources.colorsWhite,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            color: ColorsResources.primaryLight,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 24,
              20,
              20,
            ),
            child: BlocBuilder<UserProfileCubit, UserProfileState>(
              builder: (context, state) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Money Tracker',
                    style: textTheme.bodyLarge?.copyWith(
                      color: ColorsResources.colorsWhite,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    state.name,
                    style: textTheme.bodySmall?.copyWith(
                      color: ColorsResources.colorsWhite.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
          ),
          for (final item in _items)
            ListTile(
              leading: Icon(item.$1, color: ColorsResources.primaryLight),
              title: Text(item.$2, style: textTheme.bodyMedium),
              onTap: () {
                Navigator.of(context).pop();
                context.read<NavbarCubit>().loadNavbar(item.$3);
              },
            ),
        ],
      ),
    );
  }
}
