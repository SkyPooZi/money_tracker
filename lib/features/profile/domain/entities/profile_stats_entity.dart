import 'package:equatable/equatable.dart';

class ProfileStatsEntity extends Equatable {
  final int totalTransactions;
  final double totalIncome;
  final double totalExpense;

  const ProfileStatsEntity({
    required this.totalTransactions,
    required this.totalIncome,
    required this.totalExpense,
  });

  static const empty = ProfileStatsEntity(
    totalTransactions: 0,
    totalIncome: 0,
    totalExpense: 0,
  );

  double get balance => totalIncome - totalExpense;

  @override
  List<Object?> get props => [totalTransactions, totalIncome, totalExpense];
}
