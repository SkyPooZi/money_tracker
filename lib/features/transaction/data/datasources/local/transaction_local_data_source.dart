import '../../models/transaction_model.dart';

abstract class TransactionLocalDataSource {
  Future<List<TransactionModel>> getAllTransaction();

  Future<TransactionModel> getDetailTransaction({required int id});

  Future<TransactionModel> addTransaction({required TransactionModel transaction});

  Future<void> updateTransaction({required TransactionModel transaction});

  Future<void> deleteTransaction({required int id});
}
