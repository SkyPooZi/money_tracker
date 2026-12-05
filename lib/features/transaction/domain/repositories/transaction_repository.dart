import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/transaction_entity.dart';

abstract class TransactionRepository {
  Future<Either<AppException, List<TransactionEntity>>> getAllTransaction();

  Future<Either<AppException, TransactionEntity>> getDetailTransaction({
    required int id,
  });

  Future<Either<AppException, TransactionEntity>> addTransaction({
    required TransactionEntity transaction,
  });

  Future<Either<AppException, Unit>> updateTransaction({
    required TransactionEntity transaction,
  });

  Future<Either<AppException, Unit>> deleteTransaction({required int id});
}
