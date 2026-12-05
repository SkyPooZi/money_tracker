import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/home_summary_entity.dart';
import '../repositories/home_repository.dart';

class GetHomeSummary {
  final HomeRepository homeRepository;

  GetHomeSummary({required this.homeRepository});

  Future<Either<AppException, HomeSummaryEntity>> execute({
    int recentLimit = 5,
  }) async {
    return await homeRepository.getHomeSummary(recentLimit: recentLimit);
  }
}
