import '../../models/profile_stats_model.dart';

abstract class ProfileLocalDataSource {
  Future<ProfileStatsModel> getProfileStats();
}
