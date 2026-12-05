import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/database_instance.dart';
import '../../../../transaction/data/models/transaction_model.dart';
import '../../models/category_total_model.dart';
import 'analytics_local_data_source.dart';

class AnalyticsLocalDataSourceImpl extends AnalyticsLocalDataSource {
  final DatabaseManager database;

  AnalyticsLocalDataSourceImpl({DatabaseManager? database})
    : database = database ?? DatabaseManager.instance;

  static const _table = DatabaseManager.tableTransactions;

  @override
  Future<List<CategoryTotalModel>> getCategoryTotals() async {
    Database db = await database.db;

    List<Map<String, dynamic>> rows = await db.rawQuery(
      'SELECT type, category, SUM(amount) AS total, COUNT(*) AS count '
      'FROM $_table GROUP BY type, category ORDER BY total DESC',
    );

    return CategoryTotalModel.fromJsonList(rows);
  }

  @override
  Future<List<TransactionModel>> getTransactionsByCategory({
    required String type,
    required String category,
  }) async {
    Database db = await database.db;

    List<Map<String, dynamic>> rows = await db.query(
      _table,
      where: 'type = ? AND category = ?',
      whereArgs: [type, category],
      orderBy: 'date DESC, id DESC',
    );

    return TransactionModel.fromJsonList(rows);
  }
}
