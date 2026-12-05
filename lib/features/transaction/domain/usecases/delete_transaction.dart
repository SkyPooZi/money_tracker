import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../repositories/transaction_repository.dart';

class DeleteTransaction {
  final TransactionRepository transactionRepository;

  DeleteTransaction({required this.transactionRepository});

  Future<Either<AppException, Unit>> execute({required int id}) async {
    return await transactionRepository.deleteTransaction(id: id);
  }
}
