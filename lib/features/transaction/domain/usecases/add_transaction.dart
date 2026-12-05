import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../../../../core/helper/validate_helper.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class AddTransaction {
  final TransactionRepository transactionRepository;

  AddTransaction({required this.transactionRepository});

  Future<Either<AppException, TransactionEntity>> execute({
    required TransactionEntity transaction,
  }) async {
    final error =
        ValidateHelper.isTitleValidate(transaction.title) ??
        ValidateHelper.isSelectedValidate(transaction.category, 'Kategori') ??
        ValidateHelper.isAmountValueValidate(transaction.amount);
    if (error != null) {
      return Left(AppException(message: error));
    }
    return await transactionRepository.addTransaction(
      transaction: transaction,
    );
  }
}
