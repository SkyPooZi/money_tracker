import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../common/bloc/data_changed/data_changed_cubit.dart';
import '../../../../config/router.dart';
import '../../../analytics/presentation/pages/analytics/bloc/analytics/analytics_bloc.dart';
import '../../../analytics/presentation/pages/analytics/page/analytics_screen.dart';
import '../../../home/presentation/pages/home/bloc/home/home_bloc.dart';
import '../../../home/presentation/pages/home/page/home_screen.dart';
import '../../../profile/presentation/pages/profile/bloc/profile/profile_bloc.dart';
import '../../../profile/presentation/pages/profile/page/profile_screen.dart';
import '../../../transaction/presentation/pages/transaction/bloc/transaction/transaction_bloc.dart';
import '../../../transaction/presentation/pages/transaction/page/transaction_screen.dart';
import '../bloc/navbar_cubit.dart';

class NavbarScreen extends StatefulWidget {
  final int? index;

  const NavbarScreen({super.key, this.index});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  late final PersistentTabController controller;
  late final NavbarCubit navbarCubit;

  @override
  void initState() {
    super.initState();
    controller = PersistentTabController(initialIndex: widget.index ?? 0);
    navbarCubit = context.read<NavbarCubit>();
    controller.addListener(_syncCubit);
  }

  void _syncCubit() => navbarCubit.loadNavbar(controller.index);

  @override
  void dispose() {
    controller.removeListener(_syncCubit);
    controller.dispose();
    super.dispose();
  }

  void _refreshAll(BuildContext context) {
    context.read<HomeBloc>().add(const HomeEvent.refresh());
    context.read<TransactionBloc>().add(const TransactionEvent.refresh());
    context.read<AnalyticsBloc>().add(const AnalyticsEvent.refresh());
    context.read<ProfileBloc>().add(const ProfileEvent.refresh());
  }

  PersistentTabConfig _tab({
    required Widget screen,
    required IconData icon,
    required String title,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return PersistentTabConfig(
      screen: screen,
      item: ItemConfig(
        icon: Icon(icon),
        title: title,
        textStyle: Theme.of(context).textTheme.labelLarge!.copyWith(
          fontWeight: FontWeight.w500,
        ),
        activeForegroundColor: colorScheme.primary,
        inactiveForegroundColor: colorScheme.onSurface,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return MultiBlocListener(
      listeners: [
        BlocListener<NavbarCubit, NavbarState>(
          listener: (context, state) {
            if (state.tabIndex != controller.index) {
              controller.jumpToTab(state.tabIndex);
            }
          },
        ),
        BlocListener<DataChangedCubit, DataChangedState>(
          listener: (context, state) => _refreshAll(context),
        ),
      ],
      child: Scaffold(
        body: PersistentTabView(
          controller: controller,
          tabs: [
            _tab(
              screen: const HomeScreen(),
              icon: Icons.home_rounded,
              title: 'Beranda',
            ),
            _tab(
              screen: const AnalyticsScreen(),
              icon: Icons.bar_chart_rounded,
              title: 'Analitik',
            ),
            PersistentTabConfig.noScreen(
              onPressed: (context) => context.pushNamed(Routes.addTransaction),
              item: ItemConfig(
                icon: const Icon(Icons.add),
                title: 'Tambah',
                activeForegroundColor: colorScheme.primary,
                inactiveForegroundColor: colorScheme.onPrimary,
                iconSize: 28,
              ),
            ),
            _tab(
              screen: const TransactionScreen(),
              icon: Icons.receipt_long_rounded,
              title: 'Transaksi',
            ),
            _tab(
              screen: const ProfileScreen(),
              icon: Icons.person_rounded,
              title: 'Profil',
            ),
          ],
          navBarBuilder: (navBarConfig) => Style15BottomNavBar(
            navBarConfig: navBarConfig,
            navBarDecoration: NavBarDecoration(color: colorScheme.surface),
          ),
        ),
      ),
    );
  }
}
