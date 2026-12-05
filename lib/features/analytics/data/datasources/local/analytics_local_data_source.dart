import '../../../../transaction/data/models/transaction_model.dart';
import '../../models/category_total_model.dart';

abstract class AnalyticsLocalDataSource {
  Future<List<CategoryTotalModel>> getCategoryTotals();

  Future<List<TransactionModel>> getTransactionsByCategory({
    required String type,
    required String category,
  });
}
