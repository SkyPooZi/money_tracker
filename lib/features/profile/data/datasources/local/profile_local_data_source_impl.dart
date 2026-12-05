import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/database_instance.dart';
import '../../models/profile_stats_model.dart';
import 'profile_local_data_source.dart';

class ProfileLocalDataSourceImpl extends ProfileLocalDataSource {
  final DatabaseManager database;

  ProfileLocalDataSourceImpl({DatabaseManager? database})
    : database = database ?? DatabaseManager.instance;

  static const _table = DatabaseManager.tableTransactions;

  @override
  Future<ProfileStatsModel> getProfileStats() async {
    Database db = await database.db;

    final rows = await db.rawQuery(
      'SELECT type, COUNT(*) AS count, COALESCE(SUM(amount), 0) AS total '
      'FROM $_table GROUP BY type',
    );

    int count = 0;
    double income = 0;
    double expense = 0;
    for (final row in rows) {
      count += (row['count'] as num).toInt();
      final total = (row['total'] as num).toDouble();
      if (row['type'] == 'Income') income = total;
      if (row['type'] == 'Expense') expense = total;
    }

    return ProfileStatsModel(
      totalTransactions: count,
      totalIncome: income,
      totalExpense: expense,
    );
  }
}
