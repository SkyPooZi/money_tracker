import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/transaction_type.dart';

part 'transaction_model.freezed.dart';
part 'transaction_model.g.dart';

@freezed
abstract class TransactionModel with _$TransactionModel {
  const TransactionModel._();

  const factory TransactionModel({
    @JsonKey(includeIfNull: false) int? id,
    required String title,
    required String type,
    required String category,
    required double amount,
    required String date,
    @Default('') String note,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) =>
      _$TransactionModelFromJson(json);

  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,
      title: title,
      type: TransactionType.fromDb(type),
      category: category,
      amount: amount,
      date: DateTime.parse(date),
      note: note,
    );
  }

  factory TransactionModel.fromEntity(TransactionEntity entity) {
    final d = entity.date;
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return TransactionModel(
      id: entity.id,
      title: entity.title.trim(),
      type: entity.type.dbValue,
      category: entity.category,
      amount: entity.amount,
      date: '${d.year.toString().padLeft(4, '0')}-$mm-$dd',
      note: entity.note.trim(),
    );
  }

  static List<TransactionModel> fromJsonList(List data) {
    if (data.isEmpty) return [];

    return data
        .map((e) => TransactionModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
