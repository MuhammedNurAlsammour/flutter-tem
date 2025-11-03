import 'package:intl/intl.dart';
import '../extensions/date_extensions.dart';

class DateHelper {
  static const String _defaultDateFormat = 'dd/MM/yyyy';
  static const String _defaultTimeFormat = 'HH:mm';
  static const String _defaultDateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Format current date/time
  static String get today => DateTime.now().formatDate;
  static String get now => DateTime.now().formatDateTime;
  static String get currentTime => DateTime.now().formatTime;

  // Parse date from string
  static DateTime? parseDate(String? dateString, [String? format]) {
    if (dateString == null || dateString.isEmpty) return null;
    
    try {
      if (format != null) {
        return DateFormat(format).parse(dateString);
      }
      return DateTime.parse(dateString);
    } catch (e) {
      return null;
    }
  }

  // Format date to string
  static String formatDate(DateTime? date, [String? format]) {
    if (date == null) return '';
    return DateFormat(format ?? _defaultDateFormat).format(date);
  }

  // Format time to string
  static String formatTime(DateTime? time, [String? format]) {
    if (time == null) return '';
    return DateFormat(format ?? _defaultTimeFormat).format(time);
  }

  // Format datetime to string
  static String formatDateTime(DateTime? dateTime, [String? format]) {
    if (dateTime == null) return '';
    return DateFormat(format ?? _defaultDateTimeFormat).format(dateTime);
  }

  // Get relative time (time ago)
  static String getRelativeTime(DateTime dateTime) {
    return dateTime.timeAgoString;
  }

  // Check if date is today
  static bool isToday(DateTime date) {
    return date.isToday;
  }

  // Check if date is yesterday
  static bool isYesterday(DateTime date) {
    return date.isYesterday;
  }

  // Check if date is this week
  static bool isThisWeek(DateTime date) {
    return date.isThisWeek;
  }

  // Get date range
  static List<DateTime> getDateRange(DateTime start, DateTime end) {
    return start.getDatesInRange(end);
  }

  // Get business days between dates
  static int getBusinessDaysBetween(DateTime start, DateTime end) {
    int count = 0;
    DateTime current = start;
    
    while (!current.isAfter(end)) {
      if (current.isWeekday) {
        count++;
      }
      current = current.add(const Duration(days: 1));
    }
    
    return count;
  }

  // Add business days
  static DateTime addBusinessDays(DateTime date, int days) {
    return date.addBusinessDays(days);
  }

  // Get start of week
  static DateTime getStartOfWeek(DateTime date) {
    return date.startOfWeek;
  }

  // Get end of week
  static DateTime getEndOfWeek(DateTime date) {
    return date.endOfWeek;
  }

  // Get start of month
  static DateTime getStartOfMonth(DateTime date) {
    return date.startOfMonth;
  }

  // Get end of month
  static DateTime getEndOfMonth(DateTime date) {
    return date.endOfMonth;
  }

  // Calculate age
  static int calculateAge(DateTime birthDate) {
    return birthDate.age;
  }

  // Get hijri date (placeholder - would need hijri package)
  static String getHijriDate(DateTime date) {
    // This would require a hijri calendar package
    // For now, return gregorian date
    return formatDate(date);
  }

  // Common date presets
  static DateTime get yesterday => DateTime.now().subtract(const Duration(days: 1));
  static DateTime get tomorrow => DateTime.now().add(const Duration(days: 1));
  static DateTime get startOfToday => DateTime.now().startOfDay;
  static DateTime get endOfToday => DateTime.now().endOfDay;
  static DateTime get startOfWeek => DateTime.now().startOfWeek;
  static DateTime get endOfWeek => DateTime.now().endOfWeek;
  static DateTime get startOfMonth => DateTime.now().startOfMonth;
  static DateTime get endOfMonth => DateTime.now().endOfMonth;
  static DateTime get startOfYear => DateTime.now().startOfYear;
  static DateTime get endOfYear => DateTime.now().endOfYear;

  // Time zone helpers
  static DateTime toLocal(DateTime dateTime) {
    return dateTime.toLocal();
  }

  static DateTime toUtc(DateTime dateTime) {
    return dateTime.toUtc();
  }

  // Duration helpers
  static String formatDuration(Duration duration) {
    return duration.formatted;
  }

  static String humanReadableDuration(Duration duration) {
    return duration.humanReadable;
  }
} 