import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/transaction_entity.dart';
import '../../../../../domain/usecases/delete_transaction.dart';
import '../../../../../domain/usecases/get_detail_transaction.dart';

part 'detail_transaction_event.dart';

part 'detail_transaction_state.dart';

part 'detail_transaction_bloc.freezed.dart';

class DetailTransactionBloc
    extends Bloc<DetailTransactionEvent, DetailTransactionState> {
  final GetDetailTransaction getDetailTransaction;
  final DeleteTransaction deleteTransaction;

  DetailTransactionBloc({
    required this.getDetailTransaction,
    required this.deleteTransaction,
  }) : super(const DetailTransactionInitial()) {
    on<StartedDetailTransactionEvent>((event, emit) async {
      emit(const DetailTransactionLoading());
      await _loadDetail(event.id, emit);
    });

    on<RefreshDetailTransactionEvent>((event, emit) async {
      await _loadDetail(event.id, emit);
    });

    on<DeleteDetailTransactionEvent>((event, emit) async {
      final currentState = state;

      Either<AppException, Unit> deleteResult = await deleteTransaction.execute(
        id: event.id,
      );
      await deleteResult.fold(
        (l) async {
          emit(DetailTransactionError(failure: l));
          if (currentState is DetailTransactionLoaded) {
            emit(currentState);
          }
        },
        (r) async {
          emit(const DetailTransactionDeleted());
        },
      );
    });

    on<ResetDetailTransactionEvent>((event, emit) {
      emit(const DetailTransactionInitial());
    });
  }

  Future<void> _loadDetail(int id, Emitter<DetailTransactionState> emit) async {
    Either<AppException, TransactionEntity> getDetailLocal =
        await getDetailTransaction.execute(id: id);
    await getDetailLocal.fold(
      (l) async {
        emit(DetailTransactionError(failure: l));
      },
      (result) async {
        emit(DetailTransactionLoaded(transaction: result));
      },
    );
  }
}
