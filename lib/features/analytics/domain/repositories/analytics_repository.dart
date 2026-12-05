import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../../../transaction/domain/entities/transaction_entity.dart';
import '../../../transaction/domain/entities/transaction_type.dart';
import '../entities/analytics_summary_entity.dart';

abstract class AnalyticsRepository {
  Future<Either<AppException, AnalyticsSummaryEntity>> getAnalyticsSummary();

  Future<Either<AppException, List<TransactionEntity>>>
  getTransactionsByCategory({
    required TransactionType type,
    required String category,
  });
}
