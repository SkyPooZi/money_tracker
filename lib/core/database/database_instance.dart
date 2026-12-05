import 'dart:async';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseManager {
  DatabaseManager._private() : customPath = null;

  DatabaseManager.test(String path) : customPath = path;

  static const String databaseName = 'money_tracker.db';
  static const String tableTransactions = 'transactions';

  final String? customPath;

  Database? _db;
  Future<Database>? _opening;

  static DatabaseManager instance = DatabaseManager._private();

  Future<Database> get db async {
    final existing = _db;
    if (existing != null) return existing;
    return _opening ??= _initDB();
  }

  Future<Database> _initDB() async {
    try {
      final String path =
          customPath ??
          join((await getApplicationDocumentsDirectory()).path, databaseName);
      final database = await openDatabase(
        path,
        version: 1,
        onCreate: (database, version) async {
          return await database.execute('''
            CREATE TABLE $tableTransactions (
              id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
              title TEXT NOT NULL,
              type TEXT NOT NULL,
              category TEXT NOT NULL,
              amount REAL NOT NULL,
              date TEXT NOT NULL,
              note TEXT
            )
          ''');
        },
      );
      _db = database;
      return database;
    } catch (_) {
      _opening = null;
      rethrow;
    }
  }

  Future closeDB() async {
    final database = _db;
    _db = null;
    _opening = null;
    await database?.close();
  }
}
