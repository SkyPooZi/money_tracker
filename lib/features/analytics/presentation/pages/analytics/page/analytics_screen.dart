import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/common_empty_widget.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/core/helper/error_widget.dart';

import '../bloc/analytics/analytics_bloc.dart';
import '../shimmer/analytics_shimmer.dart';
import '../widget/analytics_total_card.dart';
import '../widget/category_breakdown_tile.dart';
import '../widget/type_toggle.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  @override
  void initState() {
    super.initState();
    final bloc = context.read<AnalyticsBloc>();
    if (bloc.state is AnalyticsInitial) bloc.add(const AnalyticsEvent.started());
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<AnalyticsBloc>();
    bloc.add(const AnalyticsEvent.refresh());
    await bloc.stream.first.timeout(
      const Duration(seconds: 2),
      onTimeout: () => bloc.state,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analitik')),
      body: BlocBuilder<AnalyticsBloc, AnalyticsState>(
        builder: (context, state) {
          return switch (state) {
            AnalyticsLoaded(:final summary, :final selectedType) =>
              RefreshIndicator(
                onRefresh: _onRefresh,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  children: [
                    TypeToggle(
                      selected: selectedType,
                      onChanged: (type) => context.read<AnalyticsBloc>().add(
                        AnalyticsEvent.typeChanged(type),
                      ),
                    ),
                    const SizedBox(height: 16),
                    AnalyticsTotalCard(
                      type: selectedType,
                      total: summary.totalOf(selectedType),
                      count: summary.countOf(selectedType),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Berdasarkan Kategori',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (summary.categoriesOf(selectedType).isEmpty)
                      SizedBox(
                        height: 260,
                        child: CommonEmptyWidget(
                          icon: Icons.bar_chart_rounded,
                          title: 'Belum ada data',
                          message:
                              'Belum ada ${selectedType.label.toLowerCase()} yang tercatat.',
                        ),
                      )
                    else
                      for (final item in summary.categoriesOf(selectedType)) ...[
                        CategoryBreakdownTile(
                          item: item,
                          grandTotal: summary.totalOf(selectedType),
                          onTap: () => context.pushNamed(
                            Routes.categoryTransactions,
                            pathParameters: {
                              'type': item.type.dbValue,
                              'category': item.category,
                            },
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                  ],
                ),
              ),
            AnalyticsError(:final failure) => RefreshIndicator(
              onRefresh: _onRefresh,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [ErrorWidgetCustom(error: failure.message)],
              ),
            ),
            _ => const AnalyticsShimmer(),
          };
        },
      ),
    );
  }
}
