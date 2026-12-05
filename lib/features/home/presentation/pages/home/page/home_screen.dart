import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_tracker/core/helper/error_widget.dart';
import 'package:money_tracker/core/styles/colors/colors.dart';

import '../bloc/home/home_bloc.dart';
import '../shimmer/home_shimmer.dart';
import '../widget/balance_card.dart';
import '../widget/home_drawer.dart';
import '../widget/home_header.dart';
import '../widget/recent_transactions_section.dart';
import '../widget/summary_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<HomeBloc>();
    if (bloc.state is HomeInitial) bloc.add(const HomeEvent.started());
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<HomeBloc>();
    bloc.add(const HomeEvent.refresh());
    await bloc.stream.first.timeout(
      const Duration(seconds: 2),
      onTimeout: () => bloc.state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const HomeDrawer(),
      appBar: AppBar(
        centerTitle: true,
        scrolledUnderElevation: 0,
        title: const Text('Money Tracker'),
        actions: [
          IconButton(
            tooltip: 'Notifikasi',
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  const SnackBar(content: Text('Belum ada notifikasi')),
                );
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeLoaded(:final summary) => RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                    decoration: const BoxDecoration(
                      color: ColorsResources.primaryLight,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: HomeHeader(),
                        ),
                        const SizedBox(height: 16),
                        BalanceCard(balance: summary.balance),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: SummaryCard(
                                label: 'Pemasukan',
                                amount: summary.totalIncome,
                                isIncome: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: SummaryCard(
                                label: 'Pengeluaran',
                                amount: summary.totalExpense,
                                isIncome: false,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        RecentTransactionsSection(
                          transactions: summary.recentTransactions,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            HomeError(:final failure) => RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [ErrorWidgetCustom(error: failure.message)],
              ),
            ),
            _ => const HomeShimmer(),
          };
        },
      ),
    );
  }
}
