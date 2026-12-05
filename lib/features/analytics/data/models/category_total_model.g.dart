// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_total_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CategoryTotalModel _$CategoryTotalModelFromJson(Map<String, dynamic> json) =>
    _CategoryTotalModel(
      type: json['type'] as String,
      category: json['category'] as String,
      total: (json['total'] as num).toDouble(),
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$CategoryTotalModelToJson(_CategoryTotalModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'category': instance.category,
      'total': instance.total,
      'count': instance.count,
    };
