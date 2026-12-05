import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/profile_stats_entity.dart';

abstract class ProfileRepository {
  Future<Either<AppException, ProfileStatsEntity>> getProfileStats();
}
