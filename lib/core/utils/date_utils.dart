import 'package:intl/intl.dart';

class AppDateUtils {
  static const String _timezone = 'Asia/Qatar';
  
  /// Convert UTC DateTime to Qatar timezone
  static DateTime toQatarTime(DateTime utcDateTime) {
    return utcDateTime.toLocal();
  }

  /// Format DateTime for display in Qatar timezone
  static String formatDateTime(DateTime dateTime, {String pattern = 'dd/MM/yyyy HH:mm'}) {
    final qatarTime = toQatarTime(dateTime);
    return DateFormat(pattern).format(qatarTime);
  }

  /// Format time only
  static String formatTime(DateTime dateTime) {
    return formatDateTime(dateTime, pattern: 'HH:mm');
  }

  /// Format date only
  static String formatDate(DateTime dateTime) {
    return formatDateTime(dateTime, pattern: 'dd/MM/yyyy');
  }

  /// Format date with day name
  static String formatDateWithDay(DateTime dateTime) {
    return formatDateTime(dateTime, pattern: 'EEEE, dd/MM/yyyy');
  }

  /// Get current Qatar time
  static DateTime now() {
    return DateTime.now().toLocal();
  }

  /// Check if a date is today
  static bool isToday(DateTime date) {
    final today = now();
    return date.year == today.year &&
           date.month == today.month &&
           date.day == today.day;
  }

  /// Check if a date is tomorrow
  static bool isTomorrow(DateTime date) {
    final tomorrow = now().add(const Duration(days: 1));
    return date.year == tomorrow.year &&
           date.month == tomorrow.month &&
           date.day == tomorrow.day;
  }

  /// Get relative time string (Today, Tomorrow, or formatted date)
  static String getRelativeDateString(DateTime date) {
    if (isToday(date)) {
      return 'Today';
    } else if (isTomorrow(date)) {
      return 'Tomorrow';
    } else {
      return formatDateWithDay(date);
    }
  }

  /// Calculate duration between two dates
  static Duration calculateDuration(DateTime start, DateTime end) {
    return end.difference(start);
  }

  /// Format duration as hours and minutes
  static String formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    
    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
}
