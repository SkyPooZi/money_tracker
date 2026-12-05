part of 'home_bloc.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;

  const factory HomeState.loading() = HomeLoading;

  const factory HomeState.error({required AppException failure}) = HomeError;

  const factory HomeState.loaded({required HomeSummaryEntity summary}) =
      HomeLoaded;
}
