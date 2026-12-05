import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:money_tracker/common/bloc/data_changed/data_changed_cubit.dart';
import 'package:money_tracker/common/common_empty_widget.dart';
import 'package:money_tracker/common/common_transaction_tile.dart';
import 'package:money_tracker/config/router.dart';
import 'package:money_tracker/core/helper/error_widget.dart';
import 'package:money_tracker/features/transaction/domain/entities/transaction_type.dart';

import '../bloc/category_transactions/category_transactions_bloc.dart';
import '../shimmer/category_transactions_shimmer.dart';
import '../widget/category_transactions_summary.dart';

class CategoryTransactionsScreen extends StatefulWidget {
  final TransactionType type;
  final String category;

  const CategoryTransactionsScreen({
    super.key,
    required this.type,
    required this.category,
  });

  @override
  State<CategoryTransactionsScreen> createState() =>
      _CategoryTransactionsScreenState();
}

class _CategoryTransactionsScreenState
    extends State<CategoryTransactionsScreen> {
  late final CategoryTransactionsBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = context.read<CategoryTransactionsBloc>()
      ..add(
        CategoryTransactionsEvent.started(
          type: widget.type,
          category: widget.category,
        ),
      );
  }

  @override
  void dispose() {
    if (!_bloc.isClosed) _bloc.add(const CategoryTransactionsEvent.reset());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DataChangedCubit, DataChangedState>(
      listener: (context, state) {
        if (_bloc.state is CategoryTransactionsLoaded) {
          _bloc.add(
            CategoryTransactionsEvent.refresh(
              type: widget.type,
              category: widget.category,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(widget.category)),
        body: BlocBuilder<CategoryTransactionsBloc, CategoryTransactionsState>(
          builder: (context, state) {
            return switch (state) {
              CategoryTransactionsLoaded(:final transactions) =>
                transactions.isEmpty
                    ? const CommonEmptyWidget(
                        icon: Icons.receipt_long_outlined,
                        title: 'Tidak ada transaksi',
                        message: 'Kategori ini belum memiliki transaksi.',
                      )
                    : ListView(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                        children: [
                          CategoryTransactionsSummary(transactions: transactions),
                          const SizedBox(height: 16),
                          for (final transaction in transactions) ...[
                            CommonTransactionTile(
                              transaction: transaction,
                              onTap: () => context.pushNamed(
                                Routes.detailTransaction,
                                pathParameters: {'id': '${transaction.id}'},
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ],
                      ),
              CategoryTransactionsError(:final failure) => ErrorWidgetCustom(
                error: failure.message,
              ),
              _ => const CategoryTransactionsShimmer(),
            };
          },
        ),
      ),
    );
  }
}
