import 'package:equatable/equatable.dart';

import '../../../transaction/domain/entities/transaction_type.dart';
import 'category_total_entity.dart';

class AnalyticsSummaryEntity extends Equatable {
  final List<CategoryTotalEntity> categories;

  const AnalyticsSummaryEntity({required this.categories});

  static const empty = AnalyticsSummaryEntity(categories: []);

  List<CategoryTotalEntity> categoriesOf(TransactionType type) {
    final list = categories.where((c) => c.type == type).toList()
      ..sort((a, b) => b.total.compareTo(a.total));
    return list;
  }

  double totalOf(TransactionType type) =>
      categoriesOf(type).fold(0.0, (sum, c) => sum + c.total);

  int countOf(TransactionType type) =>
      categoriesOf(type).fold(0, (sum, c) => sum + c.count);

  double get balance =>
      totalOf(TransactionType.income) - totalOf(TransactionType.expense);

  @override
  List<Object?> get props => [categories];
}
