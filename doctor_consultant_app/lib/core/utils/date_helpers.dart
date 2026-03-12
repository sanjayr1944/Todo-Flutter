import 'package:intl/intl.dart';

class DateHelpers {
  static String formatTime(DateTime time) {
    return DateFormat.jm().format(time); // e.g., 5:08 PM
  }

  static String formatDate(DateTime date) {
    return DateFormat.yMMMd().format(date); // e.g., Oct 24, 2023
  }

  static String formatDateTime(DateTime dateTime) {
    return '${formatDate(dateTime)} at ${formatTime(dateTime)}';
  }

  static bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}
