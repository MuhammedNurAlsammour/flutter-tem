import 'package:intl/intl.dart';
import '../constants/app_constants.dart';

extension StringExtensions on String {
  // Validation
  bool get isValidEmail {
    return RegExp(AppConstants.emailRegex).hasMatch(this);
  }

  bool get isValidPhone {
    return RegExp(AppConstants.phoneRegex).hasMatch(this);
  }

  bool get isValidPassword {
    return length >= AppConstants.minPasswordLength &&
           length <= AppConstants.maxPasswordLength;
  }

  bool get isStrongPassword {
    return RegExp(AppConstants.passwordRegex).hasMatch(this);
  }

  // Formatting
  String get capitalize {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1).toLowerCase()}';
  }

  String get capitalizeWords {
    if (isEmpty) return this;
    return split(' ')
        .map((word) => word.capitalize)
        .join(' ');
  }

  String get removeExtraSpaces {
    return replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  String get toArabicNumbers {
    const englishNumbers = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const arabicNumbers = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    
    String result = this;
    for (int i = 0; i < englishNumbers.length; i++) {
      result = result.replaceAll(englishNumbers[i], arabicNumbers[i]);
    }
    return result;
  }

  String get toEnglishNumbers {
    const arabicNumbers = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    const englishNumbers = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    
    String result = this;
    for (int i = 0; i < arabicNumbers.length; i++) {
      result = result.replaceAll(arabicNumbers[i], englishNumbers[i]);
    }
    return result;
  }

  // Date Parsing
  DateTime? get toDateTime {
    try {
      return DateTime.parse(this);
    } catch (e) {
      return null;
    }
  }

  DateTime? toDateTimeWithFormat(String format) {
    try {
      return DateFormat(format).parse(this);
    } catch (e) {
      return null;
    }
  }

  // Numeric
  int? get toInt {
    try {
      return int.parse(toEnglishNumbers);
    } catch (e) {
      return null;
    }
  }

  double? get toDouble {
    try {
      return double.parse(toEnglishNumbers);
    } catch (e) {
      return null;
    }
  }

  // File Operations
  String get fileExtension {
    return split('.').last.toLowerCase();
  }

  String get fileName {
    return split('/').last;
  }

  bool get isImageFile {
    return AppConstants.allowedImageTypes.contains(fileExtension);
  }

  bool get isDocumentFile {
    return AppConstants.allowedDocumentTypes.contains(fileExtension);
  }

  // URL Operations
  bool get isValidUrl {
    try {
      final uri = Uri.parse(this);
      return uri.hasScheme && (uri.hasAuthority || uri.hasAbsolutePath);
    } catch (e) {
      return false;
    }
  }

  String addQueryParameter(String key, String value) {
    final uri = Uri.parse(this);
    final queryParams = Map<String, String>.from(uri.queryParameters);
    queryParams[key] = value;
    
    return uri.replace(queryParameters: queryParams).toString();
  }

  // Text Manipulation
  String truncate(int maxLength, {String suffix = '...'}) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength - suffix.length)}$suffix';
  }

  String get initials {
    if (isEmpty) return '';
    final words = trim().split(RegExp(r'\s+'));
    if (words.length == 1) {
      return words[0].substring(0, 1).toUpperCase();
    }
    return words.take(2).map((word) => word.substring(0, 1).toUpperCase()).join();
  }

  // Security
  String get masked {
    if (length <= 4) return this;
    final start = substring(0, 2);
    final end = substring(length - 2);
    final middle = '*' * (length - 4);
    return '$start$middle$end';
  }

  String maskEmail() {
    if (!isValidEmail) return this;
    final parts = split('@');
    final username = parts[0];
    final domain = parts[1];
    
    if (username.length <= 2) return this;
    
    final maskedUsername = '${username.substring(0, 2)}${'*' * (username.length - 2)}';
    return '$maskedUsername@$domain';
  }

  // JSON
  bool get isValidJson {
    try {
      return true;
    } catch (e) {
      return false;
    }
  }
}

extension NullableStringExtensions on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
  bool get isNotNullOrEmpty => !isNullOrEmpty;
  
  String get orEmpty => this ?? '';
  
  String? get nullIfEmpty => isNullOrEmpty ? null : this;
} 