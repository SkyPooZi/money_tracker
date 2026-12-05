import 'package:equatable/equatable.dart';

import '../../../transaction/domain/entities/transaction_entity.dart';

class HomeSummaryEntity extends Equatable {
  final double totalIncome;
  final double totalExpense;
  final List<TransactionEntity> recentTransactions;

  const HomeSummaryEntity({
    required this.totalIncome,
    required this.totalExpense,
    required this.recentTransactions,
  });

  static const empty = HomeSummaryEntity(
    totalIncome: 0,
    totalExpense: 0,
    recentTransactions: [],
  );

  double get balance => totalIncome - totalExpense;

  @override
  List<Object?> get props => [totalIncome, totalExpense, recentTransactions];
}
