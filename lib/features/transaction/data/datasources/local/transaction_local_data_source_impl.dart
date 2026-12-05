import 'package:sqflite/sqflite.dart';

import '../../../../../core/database/database_instance.dart';
import '../../../../../core/exception/app_exception.dart';
import '../../models/transaction_model.dart';
import 'transaction_local_data_source.dart';

class TransactionLocalDataSourceImpl extends TransactionLocalDataSource {
  final DatabaseManager database;

  TransactionLocalDataSourceImpl({DatabaseManager? database})
    : database = database ?? DatabaseManager.instance;

  static const _table = DatabaseManager.tableTransactions;

  @override
  Future<List<TransactionModel>> getAllTransaction() async {
    Database db = await database.db;

    List<Map<String, dynamic>> rows = await db.query(
      _table,
      orderBy: 'date DESC, id DESC',
    );

    return TransactionModel.fromJsonList(rows);
  }

  @override
  Future<TransactionModel> getDetailTransaction({required int id}) async {
    Database db = await database.db;

    List<Map<String, dynamic>> rows = await db.query(
      _table,
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (rows.isEmpty) {
      throw const AppException(message: 'Transaksi tidak ditemukan');
    }
    return TransactionModel.fromJson(Map<String, dynamic>.from(rows.first));
  }

  @override
  Future<TransactionModel> addTransaction({
    required TransactionModel transaction,
  }) async {
    Database db = await database.db;

    final id = await db.insert(_table, transaction.toJson());
    return transaction.copyWith(id: id);
  }

  @override
  Future<void> updateTransaction({
    required TransactionModel transaction,
  }) async {
    Database db = await database.db;

    final count = await db.update(
      _table,
      transaction.toJson(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
    if (count == 0) {
      throw const AppException(message: 'Transaksi tidak ditemukan');
    }
  }

  @override
  Future<void> deleteTransaction({required int id}) async {
    Database db = await database.db;

    final count = await db.delete(_table, where: 'id = ?', whereArgs: [id]);
    if (count == 0) {
      throw const AppException(message: 'Transaksi tidak ditemukan');
    }
  }
}
