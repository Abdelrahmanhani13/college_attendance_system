import 'package:intl/intl.dart';

/// Professional date formatting utility.
class DateFormatter {
  DateFormatter._();

  /// Formats a date string (ISO 8601) to a readable format: "Thursday, April 30, 2026"
  static String formatReadableDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'No Date';
    try {
      final dateTime = DateTime.parse(dateStr);
      return DateFormat('EEEE, MMM d, y').format(dateTime);
    } catch (_) {
      return dateStr;
    }
  }

  /// Formats a date string to a shorter version: "Apr 30, 2026 • 10:30 AM"
  static String formatDateTime(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return 'N/A';
    try {
      final dateTime = DateTime.parse(dateStr);
      return DateFormat('MMM d, y • h:mm a').format(dateTime);
    } catch (_) {
      return dateStr;
    }
  }

  /// Returns only the day name: "Thursday"
  static String getDayName(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      final dateTime = DateTime.parse(dateStr);
      return DateFormat('EEEE').format(dateTime);
    } catch (_) {
      return '';
    }
  }
}
