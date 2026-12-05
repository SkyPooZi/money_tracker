part of 'detail_transaction_bloc.dart';

@freezed
abstract class DetailTransactionState with _$DetailTransactionState {
  const factory DetailTransactionState.initial() = DetailTransactionInitial;

  const factory DetailTransactionState.loading() = DetailTransactionLoading;

  const factory DetailTransactionState.error({
    required AppException failure,
  }) = DetailTransactionError;

  const factory DetailTransactionState.loaded({
    required TransactionEntity transaction,
  }) = DetailTransactionLoaded;

  const factory DetailTransactionState.deleted() = DetailTransactionDeleted;
}
