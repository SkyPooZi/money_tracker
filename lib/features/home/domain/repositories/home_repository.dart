import 'package:dartz/dartz.dart';

import '../../../../core/exception/app_exception.dart';
import '../entities/home_summary_entity.dart';

abstract class HomeRepository {
  Future<Either<AppException, HomeSummaryEntity>> getHomeSummary({
    required int recentLimit,
  });
}
