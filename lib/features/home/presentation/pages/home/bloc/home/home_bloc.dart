import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/home_summary_entity.dart';
import '../../../../../domain/usecases/get_home_summary.dart';

part 'home_event.dart';

part 'home_state.dart';

part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetHomeSummary getHomeSummary;

  HomeBloc({required this.getHomeSummary}) : super(const HomeInitial()) {
    on<StartedHomeEvent>((event, emit) async {
      emit(const HomeLoading());
      await _load(emit);
    });

    on<RefreshHomeEvent>((event, emit) async {
      await _load(emit);
    });
  }

  Future<void> _load(Emitter<HomeState> emit) async {
    Either<AppException, HomeSummaryEntity> getSummaryLocal =
        await getHomeSummary.execute();
    await getSummaryLocal.fold(
      (l) async {
        emit(HomeError(failure: l));
      },
      (result) async {
        emit(HomeLoaded(summary: result));
      },
    );
  }
}
