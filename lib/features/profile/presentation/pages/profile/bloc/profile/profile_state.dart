part of 'profile_bloc.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = ProfileInitial;

  const factory ProfileState.loading() = ProfileLoading;

  const factory ProfileState.error({required AppException failure}) =
      ProfileError;

  const factory ProfileState.loaded({required ProfileStatsEntity stats}) =
      ProfileLoaded;
}
