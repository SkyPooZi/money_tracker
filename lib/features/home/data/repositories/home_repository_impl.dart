import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/exception/app_exception.dart';
import '../../domain/entities/home_summary_entity.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/local/home_local_data_source.dart';

class HomeRepositoryImpl extends HomeRepository {
  final HomeLocalDataSource homeLocalDataSource;

  HomeRepositoryImpl({required this.homeLocalDataSource});

  @override
  Future<Either<AppException, HomeSummaryEntity>> getHomeSummary({
    required int recentLimit,
  }) async {
    try {
      final result = await homeLocalDataSource.getHomeSummary(
        recentLimit: recentLimit,
      );
      return Right(result.toEntity());
    } on AppException catch (e) {
      return Left(e);
    } on DatabaseException {
      return const Left(
        AppException(message: 'Terjadi kesalahan pada database'),
      );
    }
  }
}
