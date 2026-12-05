import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class GetAllTransaction {
  final TransactionRepository transactionRepository;

  GetAllTransaction({required this.transactionRepository});

  Future<Either<AppException, List<TransactionEntity>>> execute() async {
    return await transactionRepository.getAllTransaction();
  }
}
