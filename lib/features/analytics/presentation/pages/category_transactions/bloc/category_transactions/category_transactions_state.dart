part of 'category_transactions_bloc.dart';

@freezed
abstract class CategoryTransactionsState with _$CategoryTransactionsState {
  const factory CategoryTransactionsState.initial() =
      CategoryTransactionsInitial;

  const factory CategoryTransactionsState.loading() =
      CategoryTransactionsLoading;

  const factory CategoryTransactionsState.error({
    required AppException failure,
  }) = CategoryTransactionsError;

  const factory CategoryTransactionsState.loaded({
    required List<TransactionEntity> transactions,
  }) = CategoryTransactionsLoaded;
}
