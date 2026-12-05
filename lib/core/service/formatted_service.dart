import 'package:intl/intl.dart';

class FormatService {
  final currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );
  final formattedDate = DateFormat("d MMM yyyy", 'id_ID');
  final fullDate = DateFormat("EEEE, d MMMM yyyy", 'id_ID');
  final sendDateFormat = DateFormat('yyyy-MM-dd');

  DateTime dateTimeParsed(String input) {
    return DateTime.parse(input).toLocal();
  }

  String toCurrency(double value) => currencyFormat.format(value);

  String toSignedCurrency(double value, {required bool isIncome}) {
    return '${isIncome ? '+' : '-'} ${toCurrency(value)}';
  }

  String toRelativeDate(DateTime date, {DateTime? now}) {
    final today = _dateOnly(now ?? DateTime.now());
    final diff = today.difference(_dateOnly(date)).inDays;
    if (diff == 0) return 'Hari ini';
    if (diff == 1) return 'Kemarin';
    return formattedDate.format(date);
  }

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
}
