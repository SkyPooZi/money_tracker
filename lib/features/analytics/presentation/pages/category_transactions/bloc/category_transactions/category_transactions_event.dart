part of 'category_transactions_bloc.dart';

@freezed
abstract class CategoryTransactionsEvent with _$CategoryTransactionsEvent {
  const factory CategoryTransactionsEvent.started({
    required TransactionType type,
    required String category,
  }) = StartedCategoryTransactionsEvent;

  const factory CategoryTransactionsEvent.refresh({
    required TransactionType type,
    required String category,
  }) = RefreshCategoryTransactionsEvent;

  const factory CategoryTransactionsEvent.reset() =
      ResetCategoryTransactionsEvent;
}
