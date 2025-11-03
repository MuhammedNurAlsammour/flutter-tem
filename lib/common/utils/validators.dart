import '../constants/app_constants.dart';
import '../extensions/string_extensions.dart';

class Validators {
  // Email validation
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    if (!value.isValidEmail) {
      return 'أدخل بريد إلكتروني صحيح';
    }
    return null;
  }

  // Password validation
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    if (value.length < AppConstants.minPasswordLength) {
      return 'كلمة المرور يجب أن تكون ${AppConstants.minPasswordLength} أحرف على الأقل';
    }
    if (value.length > AppConstants.maxPasswordLength) {
      return 'كلمة المرور يجب أن تكون أقل من ${AppConstants.maxPasswordLength} حرف';
    }
    return null;
  }

  // Strong password validation
  static String? strongPassword(String? value) {
    final basicValidation = password(value);
    if (basicValidation != null) return basicValidation;
    
    if (!value!.isStrongPassword) {
      return 'كلمة المرور يجب أن تحتوي على أحرف وأرقام';
    }
    return null;
  }

  // Username validation
  static String? username(String? value) {
    if (value == null || value.isEmpty) {
      return 'اسم المستخدم مطلوب';
    }
    if (value.length < AppConstants.minUsernameLength) {
      return 'اسم المستخدم يجب أن يكون ${AppConstants.minUsernameLength} أحرف على الأقل';
    }
    if (value.length > AppConstants.maxUsernameLength) {
      return 'اسم المستخدم يجب أن يكون أقل من ${AppConstants.maxUsernameLength} حرف';
    }
    return null;
  }

  // Phone validation
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return 'رقم الهاتف مطلوب';
    }
    if (!value.isValidPhone) {
      return 'أدخل رقم هاتف صحيح';
    }
    return null;
  }

  // Required field validation
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    return null;
  }

  // Min length validation
  static String? minLength(String? value, int minLength, {String? fieldName}) {
    if (value == null || value.length < minLength) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون $minLength أحرف على الأقل';
    }
    return null;
  }

  // Max length validation
  static String? maxLength(String? value, int maxLength, {String? fieldName}) {
    if (value != null && value.length > maxLength) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون أقل من $maxLength حرف';
    }
    return null;
  }

  // Numeric validation
  static String? numeric(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    if (value.toInt == null) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون رقم';
    }
    return null;
  }

  // Decimal validation
  static String? decimal(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    if (value.toDouble == null) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون رقم عشري';
    }
    return null;
  }

  // Range validation (numeric)
  static String? range(String? value, num min, num max, {String? fieldName}) {
    final numericValidation = numeric(value, fieldName: fieldName);
    if (numericValidation != null) return numericValidation;
    
    final numValue = value!.toDouble!;
    if (numValue < min || numValue > max) {
      return '${fieldName ?? 'هذا الحقل'} يجب أن يكون بين $min و $max';
    }
    return null;
  }

  // Match validation (for password confirmation)
  static String? match(String? value, String? otherValue, {String? fieldName}) {
    if (value != otherValue) {
      return '${fieldName ?? 'هذا الحقل'} غير متطابق';
    }
    return null;
  }

  // URL validation
  static String? url(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    if (!value.isValidUrl) {
      return 'أدخل رابط صحيح';
    }
    return null;
  }

  // Date validation
  static String? date(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'هذا الحقل'} مطلوب';
    }
    if (value.toDateTime == null) {
      return 'أدخل تاريخ صحيح';
    }
    return null;
  }

  // Future date validation
  static String? futureDate(String? value, {String? fieldName}) {
    final dateValidation = date(value, fieldName: fieldName);
    if (dateValidation != null) return dateValidation;
    
    final dateValue = value!.toDateTime!;
    if (dateValue.isBefore(DateTime.now())) {
      return 'التاريخ يجب أن يكون في المستقبل';
    }
    return null;
  }

  // Past date validation
  static String? pastDate(String? value, {String? fieldName}) {
    final dateValidation = date(value, fieldName: fieldName);
    if (dateValidation != null) return dateValidation;
    
    final dateValue = value!.toDateTime!;
    if (dateValue.isAfter(DateTime.now())) {
      return 'التاريخ يجب أن يكون في الماضي';
    }
    return null;
  }

  // Combine multiple validators
  static String? combine(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) return result;
    }
    return null;
  }

  // Custom validator with condition
  static String? Function(String?) when(
    bool condition,
    String? Function(String?) validator,
  ) {
    return (value) => condition ? validator(value) : null;
  }
} 