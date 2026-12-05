import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../../../transaction/domain/entities/transaction_entity.dart';
import '../../../transaction/domain/entities/transaction_type.dart';
import '../repositories/analytics_repository.dart';

class GetCategoryTransactions {
  final AnalyticsRepository analyticsRepository;

  GetCategoryTransactions({required this.analyticsRepository});

  Future<Either<AppException, List<TransactionEntity>>> execute({
    required TransactionType type,
    required String category,
  }) async {
    return await analyticsRepository.getTransactionsByCategory(
      type: type,
      category: category,
    );
  }
}
