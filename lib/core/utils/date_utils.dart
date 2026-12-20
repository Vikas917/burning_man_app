import 'package:intl/intl.dart';

class AppDateUtils {
  const AppDateUtils._();

  static String formatDate(DateTime date, {String pattern = 'MMM d, yyyy'}) =>
      DateFormat(pattern).format(date);

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);
}

