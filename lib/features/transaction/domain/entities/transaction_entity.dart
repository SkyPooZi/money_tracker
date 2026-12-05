import 'package:equatable/equatable.dart';

import 'transaction_type.dart';

class TransactionEntity extends Equatable {
  final int? id;
  final String title;
  final TransactionType type;
  final String category;
  final double amount;
  final DateTime date;
  final String note;

  const TransactionEntity({
    this.id,
    required this.title,
    required this.type,
    required this.category,
    required this.amount,
    required this.date,
    this.note = '',
  });

  static final empty = TransactionEntity(
    title: '',
    type: TransactionType.expense,
    category: '',
    amount: 0,
    date: DateTime(1970),
  );

  bool get isIncome => type.isIncome;

  TransactionEntity copyWith({
    int? id,
    String? title,
    TransactionType? type,
    String? category,
    double? amount,
    DateTime? date,
    String? note,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      type: type ?? this.type,
      category: category ?? this.category,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      note: note ?? this.note,
    );
  }

  @override
  List<Object?> get props => [id, title, type, category, amount, date, note];
}
