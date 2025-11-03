import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

extension DateTimeExtensions on DateTime {
  // Formatting
  String format([String? pattern]) {
    return DateFormat(pattern ?? AppConstants.displayDateTimeFormat).format(this);
  }

  String get formatDate {
    return DateFormat(AppConstants.displayDateFormat).format(this);
  }

  String get formatTime {
    return DateFormat(AppConstants.displayTimeFormat).format(this);
  }

  String get formatDateTime {
    return DateFormat(AppConstants.displayDateTimeFormat).format(this);
  }

  String get formatDateTimeArabic {
    return DateFormat('dd/MM/yyyy - HH:mm', 'ar').format(this);
  }

  String formatWithLocale(String pattern, String locale) {
    return DateFormat(pattern, locale).format(this);
  }

  // Date Operations
  DateTime get startOfDay {
    return DateTime(year, month, day);
  }

  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59, 999);
  }

  DateTime get startOfWeek {
    final daysFromMonday = weekday - 1;
    return subtract(Duration(days: daysFromMonday)).startOfDay;
  }

  DateTime get endOfWeek {
    final daysToSunday = 7 - weekday;
    return add(Duration(days: daysToSunday)).endOfDay;
  }

  DateTime get startOfMonth {
    return DateTime(year, month, 1);
  }

  DateTime get endOfMonth {
    return DateTime(year, month + 1, 0, 23, 59, 59, 999);
  }

  DateTime get startOfYear {
    return DateTime(year, 1, 1);
  }

  DateTime get endOfYear {
    return DateTime(year, 12, 31, 23, 59, 59, 999);
  }

  // Comparisons
  bool isSameDay(DateTime other) {
    return year == other.year && month == other.month && day == other.day;
  }

  bool isSameWeek(DateTime other) {
    final thisWeekStart = startOfWeek;
    final otherWeekStart = other.startOfWeek;
    return thisWeekStart.isSameDay(otherWeekStart);
  }

  bool isSameMonth(DateTime other) {
    return year == other.year && month == other.month;
  }

  bool isSameYear(DateTime other) {
    return year == other.year;
  }

  bool get isToday {
    return isSameDay(DateTime.now());
  }

  bool get isYesterday {
    return isSameDay(DateTime.now().subtract(const Duration(days: 1)));
  }

  bool get isTomorrow {
    return isSameDay(DateTime.now().add(const Duration(days: 1)));
  }

  bool get isThisWeek {
    return isSameWeek(DateTime.now());
  }

  bool get isThisMonth {
    return isSameMonth(DateTime.now());
  }

  bool get isThisYear {
    return isSameYear(DateTime.now());
  }

  bool get isPast {
    return isBefore(DateTime.now());
  }

  bool get isFuture {
    return isAfter(DateTime.now());
  }

  bool get isWeekend {
    return weekday == DateTime.saturday || weekday == DateTime.sunday;
  }

  bool get isWeekday {
    return !isWeekend;
  }

  // Age and Duration
  int get age {
    final now = DateTime.now();
    int age = now.year - year;
    
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    
    return age;
  }

  Duration get timeAgo {
    return DateTime.now().difference(this);
  }

  Duration get timeUntil {
    return difference(DateTime.now());
  }

  // Relative Time
  String get timeAgoString {
    final duration = timeAgo;
    
    if (duration.inDays > 365) {
      final years = (duration.inDays / 365).floor();
      return years == 1 ? 'منذ سنة' : 'منذ $years سنوات';
    } else if (duration.inDays > 30) {
      final months = (duration.inDays / 30).floor();
      return months == 1 ? 'منذ شهر' : 'منذ $months أشهر';
    } else if (duration.inDays > 0) {
      return duration.inDays == 1 ? 'منذ يوم' : 'منذ ${duration.inDays} أيام';
    } else if (duration.inHours > 0) {
      return duration.inHours == 1 ? 'منذ ساعة' : 'منذ ${duration.inHours} ساعات';
    } else if (duration.inMinutes > 0) {
      return duration.inMinutes == 1 ? 'منذ دقيقة' : 'منذ ${duration.inMinutes} دقائق';
    } else {
      return 'الآن';
    }
  }

  String get timeUntilString {
    final duration = timeUntil;
    
    if (duration.inDays > 365) {
      final years = (duration.inDays / 365).floor();
      return years == 1 ? 'خلال سنة' : 'خلال $years سنوات';
    } else if (duration.inDays > 30) {
      final months = (duration.inDays / 30).floor();
      return months == 1 ? 'خلال شهر' : 'خلال $months أشهر';
    } else if (duration.inDays > 0) {
      return duration.inDays == 1 ? 'خلال يوم' : 'خلال ${duration.inDays} أيام';
    } else if (duration.inHours > 0) {
      return duration.inHours == 1 ? 'خلال ساعة' : 'خلال ${duration.inHours} ساعات';
    } else if (duration.inMinutes > 0) {
      return duration.inMinutes == 1 ? 'خلال دقيقة' : 'خلال ${duration.inMinutes} دقائق';
    } else {
      return 'الآن';
    }
  }

  // Weekday Names
  String get weekdayName {
    const weekdays = [
      'الاثنين',
      'الثلاثاء',
      'الأربعاء',
      'الخميس',
      'الجمعة',
      'السبت',
      'الأحد',
    ];
    return weekdays[weekday - 1];
  }

  String get shortWeekdayName {
    const weekdays = [
      'اثنين',
      'ثلاثاء',
      'أربعاء',
      'خميس',
      'جمعة',
      'سبت',
      'أحد',
    ];
    return weekdays[weekday - 1];
  }

  // Month Names
  String get monthName {
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return months[month - 1];
  }

  String get shortMonthName {
    const months = [
      'يناير',
      'فبراير',
      'مارس',
      'أبريل',
      'مايو',
      'يونيو',
      'يوليو',
      'أغسطس',
      'سبتمبر',
      'أكتوبر',
      'نوفمبر',
      'ديسمبر',
    ];
    return months[month - 1];
  }

  // JSON Serialization
  String toIsoString() {
    return toIso8601String();
  }

  // Utilities
  DateTime addBusinessDays(int days) {
    DateTime result = this;
    int addedDays = 0;
    
    while (addedDays < days) {
      result = result.add(const Duration(days: 1));
      if (result.isWeekday) {
        addedDays++;
      }
    }
    
    return result;
  }

  DateTime subtractBusinessDays(int days) {
    DateTime result = this;
    int subtractedDays = 0;
    
    while (subtractedDays < days) {
      result = result.subtract(const Duration(days: 1));
      if (result.isWeekday) {
        subtractedDays++;
      }
    }
    
    return result;
  }

  List<DateTime> getDatesInRange(DateTime endDate) {
    final dates = <DateTime>[];
    DateTime current = this;
    
    while (!current.isAfter(endDate)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    
    return dates;
  }
}

extension NullableDateTimeExtensions on DateTime? {
  bool get isNull => this == null;
  bool get isNotNull => this != null;
  
  String formatOrEmpty([String? pattern]) {
    return this?.format(pattern) ?? '';
  }
  
  String get formatDateOrEmpty {
    return this?.formatDate ?? '';
  }
  
  String get formatTimeOrEmpty {
    return this?.formatTime ?? '';
  }
}

extension DurationExtensions on Duration {
  String get formatted {
    final hours = inHours;
    final minutes = inMinutes.remainder(60);
    final seconds = inSeconds.remainder(60);
    
    if (hours > 0) {
      return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    } else {
      return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
  }
  
  String get humanReadable {
    if (inDays > 0) {
      return '$inDays يوم';
    } else if (inHours > 0) {
      return '$inHours ساعة';
    } else if (inMinutes > 0) {
      return '$inMinutes دقيقة';
    } else {
      return '$inSeconds ثانية';
    }
  }
} 