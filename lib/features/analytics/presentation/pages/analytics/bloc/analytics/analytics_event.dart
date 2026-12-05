part of 'analytics_bloc.dart';

@freezed
abstract class AnalyticsEvent with _$AnalyticsEvent {
  const factory AnalyticsEvent.started() = StartedAnalyticsEvent;

  const factory AnalyticsEvent.refresh() = RefreshAnalyticsEvent;

  const factory AnalyticsEvent.typeChanged(TransactionType type) =
      TypeChangedAnalyticsEvent;
}
