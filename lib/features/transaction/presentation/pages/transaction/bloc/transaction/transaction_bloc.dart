import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../domain/entities/transaction_entity.dart';
import '../../../../../domain/usecases/delete_transaction.dart';
import '../../../../../domain/usecases/get_all_transaction.dart';

part 'transaction_event.dart';

part 'transaction_state.dart';

part 'transaction_bloc.freezed.dart';

class TransactionBloc extends Bloc<TransactionEvent, TransactionState> {
  final GetAllTransaction getAllTransaction;
  final DeleteTransaction deleteTransaction;

  TransactionBloc({
    required this.getAllTransaction,
    required this.deleteTransaction,
  }) : super(const TransactionInitial(listTransaction: [])) {
    on<StartedTransactionEvent>((event, emit) async {
      emit(const TransactionLoading(listTransaction: []));
      await _loadTransaction(emit);
    });

    on<RefreshTransactionEvent>((event, emit) async {
      await _loadTransaction(emit);
    });

    on<DeleteTransactionEvent>((event, emit) async {
      final currentList = state.listTransaction;

      Either<AppException, Unit> deleteResult = await deleteTransaction.execute(
        id: event.id,
      );
      await deleteResult.fold(
        (l) async {
          emit(TransactionError(failure: l, listTransaction: currentList));
        },
        (r) async {
          await _loadTransaction(emit, action: TransactionAction.deleted);
        },
      );
    });
  }

  Future<void> _loadTransaction(
    Emitter<TransactionState> emit, {
    TransactionAction action = TransactionAction.none,
  }) async {
    Either<AppException, List<TransactionEntity>> getAllTransactionLocal =
        await getAllTransaction.execute();
    await getAllTransactionLocal.fold(
      (l) async {
        emit(TransactionError(failure: l, listTransaction: state.listTransaction));
      },
      (result) async {
        emit(TransactionLoaded(listTransaction: result, action: action));
      },
    );
  }
}
