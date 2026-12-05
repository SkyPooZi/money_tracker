import 'package:dartz/dartz.dart';
import 'package:sqflite/sqflite.dart';

import '../../../../core/exception/app_exception.dart';
import '../../domain/entities/profile_stats_entity.dart';
import '../../domain/repositories/profile_repository.dart';
import '../datasources/local/profile_local_data_source.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileLocalDataSource profileLocalDataSource;

  ProfileRepositoryImpl({required this.profileLocalDataSource});

  @override
  Future<Either<AppException, ProfileStatsEntity>> getProfileStats() async {
    try {
      final result = await profileLocalDataSource.getProfileStats();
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
