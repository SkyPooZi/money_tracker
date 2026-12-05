part of 'analytics_bloc.dart';

@freezed
abstract class AnalyticsState with _$AnalyticsState {
  const factory AnalyticsState.initial() = AnalyticsInitial;

  const factory AnalyticsState.loading() = AnalyticsLoading;

  const factory AnalyticsState.error({required AppException failure}) =
      AnalyticsError;

  const factory AnalyticsState.loaded({
    required AnalyticsSummaryEntity summary,
    required TransactionType selectedType,
  }) = AnalyticsLoaded;
}
