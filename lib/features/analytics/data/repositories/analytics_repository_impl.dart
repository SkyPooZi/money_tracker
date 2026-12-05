import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/exception/app_exception.dart';
import '../../../transaction/domain/entities/transaction_entity.dart';
import '../../../transaction/domain/entities/transaction_type.dart';
import '../../domain/entities/analytics_summary_entity.dart';
import '../../domain/repositories/analytics_repository.dart';
import '../datasources/local/analytics_local_data_source.dart';

class AnalyticsRepositoryImpl extends AnalyticsRepository {
  final AnalyticsLocalDataSource analyticsLocalDataSource;

  AnalyticsRepositoryImpl({required this.analyticsLocalDataSource});

  static const _databaseError = AppException(
    message: 'Terjadi kesalahan pada database',
  );

  @override
  Future<Either<AppException, AnalyticsSummaryEntity>>
  getAnalyticsSummary() async {
    try {
      final rows = await analyticsLocalDataSource.getCategoryTotals();
      return Right(
        AnalyticsSummaryEntity(categories: rows.map((e) => e.toEntity()).toList()),
      );
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }

  @override
  Future<Either<AppException, List<TransactionEntity>>>
  getTransactionsByCategory({
    required TransactionType type,
    required String category,
  }) async {
    try {
      final rows = await analyticsLocalDataSource.getTransactionsByCategory(
        type: type.dbValue,
        category: category,
      );
      return Right(rows.map((e) => e.toEntity()).toList());
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(_databaseError);
    }
  }
}
