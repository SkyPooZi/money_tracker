import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/core/helper/error_widget.dart';

import '../bloc/profile/profile_bloc.dart';
import '../shimmer/profile_shimmer.dart';
import '../widget/profile_header_card.dart';
import '../widget/profile_menu_tile.dart';
import '../widget/profile_stats_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<ProfileBloc>();
    if (bloc.state is ProfileInitial) bloc.add(const ProfileEvent.started());
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<ProfileBloc>();
    bloc.add(const ProfileEvent.refresh());
    await bloc.stream.first.timeout(
      const Duration(seconds: 2),
      onTimeout: () => bloc.state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          return switch (state) {
            ProfileLoaded(:final stats) => RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                children: [
                  const ProfileHeaderCard(),
                  const SizedBox(height: 14),
                  ProfileStatsCard(stats: stats),
                  const SizedBox(height: 14),
                  ProfileMenuTile(
                    icon: Icons.edit_outlined,
                    title: 'Edit Profil',
                    onTap: () => context.pushNamed(Routes.editProfile),
                  ),
                  const SizedBox(height: 10),
                  ProfileMenuTile(
                    icon: Icons.info_outline,
                    title: 'Tentang Aplikasi',
                    onTap: () => context.pushNamed(Routes.about),
                  ),
                ],
              ),
            ),
            ProfileError(:final failure) => RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [ErrorWidgetCustom(error: failure.message)],
              ),
            ),
            _ => const ProfileShimmer(),
          };
        },
      ),
    );
  }
}
