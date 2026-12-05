import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class GetDetailTransaction {
  final TransactionRepository transactionRepository;

  GetDetailTransaction({required this.transactionRepository});

  Future<Either<AppException, TransactionEntity>> execute({
    required int id,
  }) async {
    return await transactionRepository.getDetailTransaction(id: id);
  }
}
