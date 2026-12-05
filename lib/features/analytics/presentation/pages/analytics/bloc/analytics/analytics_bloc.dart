import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../../transaction/domain/entities/transaction_type.dart';
import '../../../../../domain/entities/analytics_summary_entity.dart';
import '../../../../../domain/usecases/get_analytics_summary.dart';

part 'analytics_event.dart';

part 'analytics_state.dart';

part 'analytics_bloc.freezed.dart';

class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final GetAnalyticsSummary getAnalyticsSummary;

  AnalyticsBloc({required this.getAnalyticsSummary})
    : super(const AnalyticsInitial()) {
    on<StartedAnalyticsEvent>((event, emit) async {
      emit(const AnalyticsLoading());
      await _load(emit, TransactionType.expense);
    });

    on<RefreshAnalyticsEvent>((event, emit) async {
      final current = state;
      await _load(
        emit,
        current is AnalyticsLoaded ? current.selectedType : TransactionType.expense,
      );
    });

    on<TypeChangedAnalyticsEvent>((event, emit) {
      final current = state;
      if (current is AnalyticsLoaded) {
        emit(current.copyWith(selectedType: event.type));
      }
    });
  }

  Future<void> _load(
    Emitter<AnalyticsState> emit,
    TransactionType selectedType,
  ) async {
    Either<AppException, AnalyticsSummaryEntity> getSummaryLocal =
        await getAnalyticsSummary.execute();
    await getSummaryLocal.fold(
      (l) async {
        emit(AnalyticsError(failure: l));
      },
      (result) async {
        emit(AnalyticsLoaded(summary: result, selectedType: selectedType));
      },
    );
  }
}
