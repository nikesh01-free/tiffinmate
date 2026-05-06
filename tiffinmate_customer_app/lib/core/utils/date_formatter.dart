import 'package:intl/intl.dart';

class AppDateFormatter {
  AppDateFormatter._();

  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  static String formatOrderDate(DateTime date) {
    return DateFormat('EEE, dd MMM hh:mm a').format(date);
  }
}
