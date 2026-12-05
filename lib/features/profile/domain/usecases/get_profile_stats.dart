import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/profile_stats_entity.dart';
import '../repositories/profile_repository.dart';

class GetProfileStats {
  final ProfileRepository profileRepository;

  GetProfileStats({required this.profileRepository});

  Future<Either<AppException, ProfileStatsEntity>> execute() async {
    return await profileRepository.getProfileStats();
  }
}
