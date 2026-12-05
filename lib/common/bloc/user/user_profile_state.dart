part of 'user_profile_cubit.dart';

@freezed
abstract class UserProfileState with _$UserProfileState {
  const factory UserProfileState({
    @Default('Pengguna') String name,
    @Default('Kelola keuanganmu dengan lebih baik') String description,
  }) = _UserProfileState;
}
