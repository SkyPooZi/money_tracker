import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/profile_stats_entity.dart';
import '../../../../../domain/usecases/get_profile_stats.dart';

part 'profile_event.dart';

part 'profile_state.dart';

part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileStats getProfileStats;

  ProfileBloc({required this.getProfileStats}) : super(const ProfileInitial()) {
    on<StartedProfileEvent>((event, emit) async {
      emit(const ProfileLoading());
      await _load(emit);
    });

    on<RefreshProfileEvent>((event, emit) async {
      await _load(emit);
    });
  }

  Future<void> _load(Emitter<ProfileState> emit) async {
    Either<AppException, ProfileStatsEntity> getStatsLocal =
        await getProfileStats.execute();
    await getStatsLocal.fold(
      (l) async {
        emit(ProfileError(failure: l));
      },
      (result) async {
        emit(ProfileLoaded(stats: result));
      },
    );
  }
}
