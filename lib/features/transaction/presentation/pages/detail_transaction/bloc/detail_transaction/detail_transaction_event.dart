part of 'detail_transaction_bloc.dart';

@freezed
abstract class DetailTransactionEvent with _$DetailTransactionEvent {
  const factory DetailTransactionEvent.started(int id) =
      StartedDetailTransactionEvent;

  const factory DetailTransactionEvent.refresh(int id) =
      RefreshDetailTransactionEvent;

  const factory DetailTransactionEvent.delete(int id) =
      DeleteDetailTransactionEvent;

  const factory DetailTransactionEvent.reset() = ResetDetailTransactionEvent;
}
