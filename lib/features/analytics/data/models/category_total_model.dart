import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../transaction/domain/entities/transaction_type.dart';
import '../../domain/entities/category_total_entity.dart';

part 'category_total_model.freezed.dart';
part 'category_total_model.g.dart';

@freezed
abstract class CategoryTotalModel with _$CategoryTotalModel {
  const CategoryTotalModel._();

  const factory CategoryTotalModel({
    required String type,
    required String category,
    required double total,
    required int count,
  }) = _CategoryTotalModel;

  factory CategoryTotalModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryTotalModelFromJson(json);

  CategoryTotalEntity toEntity() {
    return CategoryTotalEntity(
      type: TransactionType.fromDb(type),
      category: category,
      total: total,
      count: count,
    );
  }

  static List<CategoryTotalModel> fromJsonList(List data) {
    if (data.isEmpty) return [];

    return data
        .map((e) => CategoryTotalModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }
}
