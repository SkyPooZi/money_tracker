import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/analytics_summary_entity.dart';
import '../repositories/analytics_repository.dart';

class GetAnalyticsSummary {
  final AnalyticsRepository analyticsRepository;

  GetAnalyticsSummary({required this.analyticsRepository});

  Future<Either<AppException, AnalyticsSummaryEntity>> execute() async {
    return await analyticsRepository.getAnalyticsSummary();
  }
}
