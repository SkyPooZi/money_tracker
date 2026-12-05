import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../transaction/data/models/transaction_model.dart';
import '../../domain/entities/home_summary_entity.dart';

part 'home_summary_model.freezed.dart';

@freezed
abstract class HomeSummaryModel with _$HomeSummaryModel {
  const HomeSummaryModel._();

  const factory HomeSummaryModel({
    required double totalIncome,
    required double totalExpense,
    required List<TransactionModel> recentTransactions,
  }) = _HomeSummaryModel;

  HomeSummaryEntity toEntity() {
    return HomeSummaryEntity(
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      recentTransactions: recentTransactions.map((e) => e.toEntity()).toList(),
    );
  }
}
