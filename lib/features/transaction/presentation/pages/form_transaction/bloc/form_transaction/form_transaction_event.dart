part of 'form_transaction_bloc.dart';

@freezed
abstract class FormTransactionEvent with _$FormTransactionEvent {
  const factory FormTransactionEvent.started({int? id}) =
      StartedFormTransactionEvent;

  const factory FormTransactionEvent.titleChanged(String title) =
      TitleChangedFormEvent;

  const factory FormTransactionEvent.typeChanged(TransactionType type) =
      TypeChangedFormEvent;

  const factory FormTransactionEvent.categoryChanged(String? category) =
      CategoryChangedFormEvent;

  const factory FormTransactionEvent.amountChanged(String amount) =
      AmountChangedFormEvent;

  const factory FormTransactionEvent.dateChanged(DateTime date) =
      DateChangedFormEvent;

  const factory FormTransactionEvent.noteChanged(String note) =
      NoteChangedFormEvent;

  const factory FormTransactionEvent.submitted() = SubmittedFormTransactionEvent;

  const factory FormTransactionEvent.reset() = ResetFormTransactionEvent;
}
