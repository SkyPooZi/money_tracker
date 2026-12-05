import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../../../core/exception/app_exception.dart';
import '../../../../../../transaction/domain/entities/transaction_entity.dart';
import '../../../../../../transaction/domain/entities/transaction_type.dart';
import '../../../../../domain/usecases/get_category_transactions.dart';

part 'category_transactions_event.dart';

part 'category_transactions_state.dart';

part 'category_transactions_bloc.freezed.dart';

class CategoryTransactionsBloc
    extends Bloc<CategoryTransactionsEvent, CategoryTransactionsState> {
  final GetCategoryTransactions getCategoryTransactions;

  CategoryTransactionsBloc({required this.getCategoryTransactions})
    : super(const CategoryTransactionsInitial()) {
    on<StartedCategoryTransactionsEvent>((event, emit) async {
      emit(const CategoryTransactionsLoading());
      await _load(event.type, event.category, emit);
    });

    on<RefreshCategoryTransactionsEvent>((event, emit) async {
      await _load(event.type, event.category, emit);
    });

    on<ResetCategoryTransactionsEvent>((event, emit) {
      emit(const CategoryTransactionsInitial());
    });
  }

  Future<void> _load(
    TransactionType type,
    String category,
    Emitter<CategoryTransactionsState> emit,
  ) async {
    Either<AppException, List<TransactionEntity>> getLocal =
        await getCategoryTransactions.execute(type: type, category: category);
    await getLocal.fold(
      (l) async {
        emit(CategoryTransactionsError(failure: l));
      },
      (result) async {
        emit(CategoryTransactionsLoaded(transactions: result));
      },
    );
  }
}
