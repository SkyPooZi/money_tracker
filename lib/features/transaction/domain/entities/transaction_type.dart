enum TransactionType {
  income('Income', 'Pemasukan'),
  expense('Expense', 'Pengeluaran');

  const TransactionType(this.dbValue, this.label);

  final String dbValue;
  final String label;

  bool get isIncome => this == TransactionType.income;

  static TransactionType fromDb(String value) {
    return TransactionType.values.firstWhere(
      (t) => t.dbValue == value,
      orElse: () => throw ArgumentError('Jenis transaksi tidak dikenal: $value'),
    );
  }
}
