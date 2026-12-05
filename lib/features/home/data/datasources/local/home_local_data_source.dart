import '../../models/home_summary_model.dart';

abstract class HomeLocalDataSource {
  Future<HomeSummaryModel> getHomeSummary({required int recentLimit});
}
