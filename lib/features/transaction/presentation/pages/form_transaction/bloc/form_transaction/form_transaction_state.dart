part of 'form_transaction_bloc.dart';

enum FormTransactionStatus {
  initial,
  loading,
  ready,
  loadFailed,
  submitting,
  success,
  failure,
}

@freezed
abstract class FormTransactionState with _$FormTransactionState {
  const FormTransactionState._();

  const factory FormTransactionState({
    int? id,
    @Default('') String title,
    TransactionType? type,
    String? category,
    @Default('') String amountInput,
    required DateTime date,
    @Default('') String note,
    @Default(false) bool showErrors,
    @Default(FormTransactionStatus.initial) FormTransactionStatus status,
    String? errorMessage,
    @Default(0) int loadVersion,
  }) = _FormTransactionState;

  bool get isEditing => id != null;

  String? get titleError =>
      showErrors ? ValidateHelper.isTitleValidate(title) : null;

  String? get typeError =>
      showErrors ? ValidateHelper.isSelectedValidate(type, 'Jenis transaksi') : null;

  String? get categoryError => showErrors
      ? ValidateHelper.isSelectedValidate(category, 'Kategori')
      : null;

  String? get amountError =>
      showErrors ? ValidateHelper.isAmountValidate(amountInput) : null;

  bool get isValid =>
      ValidateHelper.isTitleValidate(title) == null &&
      ValidateHelper.isSelectedValidate(type, 'Jenis transaksi') == null &&
      ValidateHelper.isSelectedValidate(category, 'Kategori') == null &&
      ValidateHelper.isAmountValidate(amountInput) == null;
}
