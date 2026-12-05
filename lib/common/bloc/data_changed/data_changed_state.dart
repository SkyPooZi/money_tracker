part of 'data_changed_cubit.dart';

@freezed
abstract class DataChangedState with _$DataChangedState {
  const factory DataChangedState({
    @Default(0) int version,
  }) = _DataChangedState;
}
