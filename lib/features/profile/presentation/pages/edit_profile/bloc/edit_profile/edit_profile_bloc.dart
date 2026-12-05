import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../common/bloc/user/user_profile_cubit.dart';
import '../../../../../../../core/helper/validate_helper.dart';

part 'edit_profile_event.dart';

part 'edit_profile_state.dart';

part 'edit_profile_bloc.freezed.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final UserProfileCubit userProfileCubit;

  EditProfileBloc({required this.userProfileCubit})
    : super(const EditProfileState()) {
    on<StartedEditProfileEvent>((event, emit) {
      final profile = userProfileCubit.state;
      emit(
        EditProfileState(
          name: profile.name,
          description: profile.description,
          status: EditProfileStatus.ready,
          loadVersion: state.loadVersion + 1,
        ),
      );
    });

    on<NameChangedEditProfileEvent>((event, emit) {
      emit(state.copyWith(name: event.name));
    });

    on<DescriptionChangedEditProfileEvent>((event, emit) {
      emit(state.copyWith(description: event.description));
    });

    on<SubmittedEditProfileEvent>((event, emit) async {
      if (state.status == EditProfileStatus.submitting) return;

      if (!state.isValid) {
        emit(state.copyWith(showErrors: true));
        return;
      }

      emit(
        state.copyWith(showErrors: true, status: EditProfileStatus.submitting),
      );
      await userProfileCubit.updateProfile(
        name: state.name,
        description: state.description,
      );
      emit(state.copyWith(status: EditProfileStatus.success));
    });

    on<ResetEditProfileEvent>((event, emit) {
      emit(EditProfileState(loadVersion: state.loadVersion));
    });
  }
}
