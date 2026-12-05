import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/profile_stats_entity.dart';

part 'profile_stats_model.freezed.dart';

@freezed
abstract class ProfileStatsModel with _$ProfileStatsModel {
  const ProfileStatsModel._();

  const factory ProfileStatsModel({
    required int totalTransactions,
    required double totalIncome,
    required double totalExpense,
  }) = _ProfileStatsModel;

  ProfileStatsEntity toEntity() {
    return ProfileStatsEntity(
      totalTransactions: totalTransactions,
      totalIncome: totalIncome,
      totalExpense: totalExpense,
    );
  }
}
