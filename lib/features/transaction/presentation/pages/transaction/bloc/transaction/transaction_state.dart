part of 'transaction_bloc.dart';

enum TransactionAction { none, deleted }

@freezed
abstract class TransactionState with _$TransactionState {
  const factory TransactionState.initial({
    required List<TransactionEntity> listTransaction,
  }) = TransactionInitial;

  const factory TransactionState.loading({
    required List<TransactionEntity> listTransaction,
  }) = TransactionLoading;

  const factory TransactionState.error({
    required AppException failure,
    required List<TransactionEntity> listTransaction,
  }) = TransactionError;

  const factory TransactionState.loaded({
    required List<TransactionEntity> listTransaction,
    @Default(TransactionAction.none) TransactionAction action,
  }) = TransactionLoaded;
}
