part of 'edit_profile_bloc.dart';

@freezed
abstract class EditProfileEvent with _$EditProfileEvent {
  const factory EditProfileEvent.started() = StartedEditProfileEvent;

  const factory EditProfileEvent.nameChanged(String name) =
      NameChangedEditProfileEvent;

  const factory EditProfileEvent.descriptionChanged(String description) =
      DescriptionChangedEditProfileEvent;

  const factory EditProfileEvent.submitted() = SubmittedEditProfileEvent;

  const factory EditProfileEvent.reset() = ResetEditProfileEvent;
}
