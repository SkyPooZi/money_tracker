import 'package:dartz/dartz.dart' hide id;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../../../core/helper/validate_helper.dart';
import '../../../../../domain/entities/transaction_categories.dart';
import '../../../../../domain/entities/transaction_entity.dart';
import '../../../../../domain/entities/transaction_type.dart';
import '../../../../../domain/usecases/add_transaction.dart';
import '../../../../../domain/usecases/get_detail_transaction.dart';
import '../../../../../domain/usecases/update_transaction.dart';

part 'form_transaction_event.dart';

part 'form_transaction_state.dart';

part 'form_transaction_bloc.freezed.dart';

class FormTransactionBloc
    extends Bloc<FormTransactionEvent, FormTransactionState> {
  final AddTransaction addTransaction;
  final UpdateTransaction updateTransaction;
  final GetDetailTransaction getDetailTransaction;

  FormTransactionBloc({
    required this.addTransaction,
    required this.updateTransaction,
    required this.getDetailTransaction,
  }) : super(FormTransactionState(date: _today())) {
    on<StartedFormTransactionEvent>((event, emit) async {
      final version = state.loadVersion + 1;
      final id = event.id;

      if (id == null) {
        emit(
          FormTransactionState(
            date: _today(),
            status: FormTransactionStatus.ready,
            loadVersion: version,
          ),
        );
        return;
      }

      emit(
        FormTransactionState(
          id: id,
          date: _today(),
          status: FormTransactionStatus.loading,
          loadVersion: version,
        ),
      );
      Either<AppException, TransactionEntity> getDetailLocal =
          await getDetailTransaction.execute(id: id);
      getDetailLocal.fold(
        (l) {
          emit(
            state.copyWith(
              status: FormTransactionStatus.loadFailed,
              errorMessage: l.message,
            ),
          );
        },
        (t) {
          emit(
            FormTransactionState(
              id: t.id,
              title: t.title,
              type: t.type,
              category: t.category,
              amountInput: _amountToInput(t.amount),
              date: t.date,
              note: t.note,
              status: FormTransactionStatus.ready,
              loadVersion: version,
            ),
          );
        },
      );
    });

    on<TitleChangedFormEvent>((event, emit) {
      emit(state.copyWith(title: event.title));
    });

    on<TypeChangedFormEvent>((event, emit) {
      final stillValid =
          state.category != null &&
          TransactionCategories.byType(event.type).contains(state.category);
      emit(
        state.copyWith(
          type: event.type,
          category: stillValid ? state.category : null,
        ),
      );
    });

    on<CategoryChangedFormEvent>((event, emit) {
      emit(state.copyWith(category: event.category));
    });

    on<AmountChangedFormEvent>((event, emit) {
      emit(state.copyWith(amountInput: event.amount));
    });

    on<DateChangedFormEvent>((event, emit) {
      emit(state.copyWith(date: event.date));
    });

    on<NoteChangedFormEvent>((event, emit) {
      emit(state.copyWith(note: event.note));
    });

    on<SubmittedFormTransactionEvent>((event, emit) async {
      if (state.status == FormTransactionStatus.submitting) return;

      if (!state.isValid) {
        emit(state.copyWith(showErrors: true));
        return;
      }

      emit(
        state.copyWith(
          showErrors: true,
          status: FormTransactionStatus.submitting,
          errorMessage: null,
        ),
      );

      final transaction = TransactionEntity(
        id: state.id,
        title: state.title.trim(),
        type: state.type!,
        category: state.category!,
        amount: double.parse(state.amountInput.trim()),
        date: state.date,
        note: state.note.trim(),
      );

      Either<AppException, dynamic> saveResult = state.isEditing
          ? await updateTransaction.execute(transaction: transaction)
          : await addTransaction.execute(transaction: transaction);

      saveResult.fold(
        (l) {
          emit(
            state.copyWith(
              status: FormTransactionStatus.failure,
              errorMessage: l.message,
            ),
          );
        },
        (r) {
          emit(state.copyWith(status: FormTransactionStatus.success));
        },
      );
    });

    on<ResetFormTransactionEvent>((event, emit) {
      emit(FormTransactionState(date: _today(), loadVersion: state.loadVersion));
    });
  }

  static DateTime _today() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  static String _amountToInput(double amount) {
    return amount == amount.truncateToDouble()
        ? amount.toInt().toString()
        : amount.toString();
  }
}
