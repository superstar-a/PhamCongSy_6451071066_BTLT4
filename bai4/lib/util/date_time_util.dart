import 'package:intl/intl.dart';

class DateTimeUtil {
  static String formatDate(DateTime date) =>
      DateFormat('dd/MM/yyyy').format(date);

  static String formatTime(DateTime time) =>
      DateFormat('HH:mm').format(time);

  static bool isPastDate(DateTime date) {
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final dateOnly = DateTime(date.year, date.month, date.day);
    return dateOnly.isBefore(todayOnly);
  }
}
