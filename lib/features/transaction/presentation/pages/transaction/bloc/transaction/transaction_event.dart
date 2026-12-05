part of 'transaction_bloc.dart';

@freezed
abstract class TransactionEvent with _$TransactionEvent {
  const factory TransactionEvent.started() = StartedTransactionEvent;

  const factory TransactionEvent.refresh() = RefreshTransactionEvent;

  const factory TransactionEvent.delete(int id) = DeleteTransactionEvent;
}
