import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/database_instance.dart';
import '../../../../transaction/data/models/transaction_model.dart';
import '../../models/home_summary_model.dart';
import 'home_local_data_source.dart';

class HomeLocalDataSourceImpl extends HomeLocalDataSource {
  final DatabaseManager database;

  HomeLocalDataSourceImpl({DatabaseManager? database})
    : database = database ?? DatabaseManager.instance;

  static const _table = DatabaseManager.tableTransactions;

  @override
  Future<HomeSummaryModel> getHomeSummary({required int recentLimit}) async {
    Database db = await database.db;

    final totals = await db.rawQuery(
      'SELECT type, COALESCE(SUM(amount), 0) AS total '
      'FROM $_table GROUP BY type',
    );

    double income = 0;
    double expense = 0;
    for (final row in totals) {
      final total = (row['total'] as num).toDouble();
      if (row['type'] == 'Income') income = total;
      if (row['type'] == 'Expense') expense = total;
    }

    final recent = await db.query(
      _table,
      orderBy: 'date DESC, id DESC',
      limit: recentLimit,
    );

    return HomeSummaryModel(
      totalIncome: income,
      totalExpense: expense,
      recentTransactions: TransactionModel.fromJsonList(recent),
    );
  }
}
