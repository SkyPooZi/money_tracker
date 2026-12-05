part of 'edit_profile_bloc.dart';

enum EditProfileStatus { initial, ready, submitting, success }

@freezed
abstract class EditProfileState with _$EditProfileState {
  const EditProfileState._();

  const factory EditProfileState({
    @Default('') String name,
    @Default('') String description,
    @Default(false) bool showErrors,
    @Default(EditProfileStatus.initial) EditProfileStatus status,
    @Default(0) int loadVersion,
  }) = _EditProfileState;

  String? get nameError =>
      showErrors ? ValidateHelper.isNameValidate(name) : null;

  String? get descriptionError =>
      showErrors ? ValidateHelper.isDescriptionValidate(description) : null;

  bool get isValid =>
      ValidateHelper.isNameValidate(name) == null &&
      ValidateHelper.isDescriptionValidate(description) == null;
}
