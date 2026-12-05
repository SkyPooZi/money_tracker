part of 'home_bloc.dart';

@freezed
abstract class HomeEvent with _$HomeEvent {
  const factory HomeEvent.started() = StartedHomeEvent;

  const factory HomeEvent.refresh() = RefreshHomeEvent;
}
