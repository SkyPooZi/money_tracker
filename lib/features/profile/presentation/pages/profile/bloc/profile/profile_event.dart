part of 'profile_bloc.dart';

@freezed
abstract class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.started() = StartedProfileEvent;

  const factory ProfileEvent.refresh() = RefreshProfileEvent;
}
