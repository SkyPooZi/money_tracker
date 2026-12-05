import 'package:equatable/equatable.dart';

import '../../../transaction/domain/entities/transaction_type.dart';

class CategoryTotalEntity extends Equatable {
  final TransactionType type;
  final String category;
  final double total;
  final int count;

  const CategoryTotalEntity({
    required this.type,
    required this.category,
    required this.total,
    required this.count,
  });

  @override
  List<Object?> get props => [type, category, total, count];
}
