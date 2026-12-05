import 'transaction_type.dart';

class TransactionCategories {
  static const List<String> income = [
    'Uang Saku',
    'Gaji',
    'Freelance',
    'Bonus',
    'Hadiah',
    'Lainnya',
  ];

  static const List<String> expense = [
    'Makan & Minum',
    'Belanja',
    'Transportasi',
    'Tagihan',
    'Pendidikan',
    'Hiburan',
    'Kesehatan',
    'Lainnya',
  ];

  static List<String> byType(TransactionType type) =>
      type.isIncome ? income : expense;
}
