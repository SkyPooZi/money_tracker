import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../../../../core/helper/validate_helper.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class UpdateTransaction {
  final TransactionRepository transactionRepository;

  UpdateTransaction({required this.transactionRepository});

  Future<Either<AppException, Unit>> execute({
    required TransactionEntity transaction,
  }) async {
    if (transaction.id == null) {
      return const Left(AppException(message: 'ID transaksi tidak valid'));
    }
    final error =
        ValidateHelper.isTitleValidate(transaction.title) ??
        ValidateHelper.isSelectedValidate(transaction.category, 'Kategori') ??
        ValidateHelper.isAmountValueValidate(transaction.amount);
    if (error != null) {
      return Left(AppException(message: error));
    }
    return await transactionRepository.updateTransaction(
      transaction: transaction,
    );
  }
}
