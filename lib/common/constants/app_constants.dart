class AppConstants {
  // App Info
  static const String appName = 'Store Platform';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String languageKey = 'language';
  static const String themeKey = 'theme';
  static const String firstTimeKey = 'first_time';

  // Network
  static const int connectTimeoutMs = 30000;
  static const int receiveTimeoutMs = 30000;
  static const int sendTimeoutMs = 30000;

  // Animation Durations
  static const int splashDurationMs = 3000;
  static const int animationDurationMs = 300;
  static const int transitionDurationMs = 250;

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 50;
  static const int minUsernameLength = 3;
  static const int maxUsernameLength = 30;

  // Cache Duration (in seconds)
  static const int shortCacheDuration = 300; // 5 minutes
  static const int mediumCacheDuration = 1800; // 30 minutes
  static const int longCacheDuration = 3600; // 1 hour

  // Feature Flags
  static const bool enableBiometric = true;
  static const bool enableDarkMode = true;
  static const bool enableNotifications = true;
  static const bool enableCrashlytics = false;
  static const bool enableAnalytics = false;

  // Date Formats
  static const String dateFormat = 'yyyy-MM-dd';
  static const String timeFormat = 'HH:mm:ss';
  static const String dateTimeFormat = 'yyyy-MM-dd HH:mm:ss';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayTimeFormat = 'HH:mm';
  static const String displayDateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Regular Expressions
  static const String emailRegex = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const String phoneRegex = r'^[0-9]{10,15}$';
  static const String passwordRegex = r'^(?=.*[A-Za-z])(?=.*\d)[A-Za-z\d@$!%*#?&]{6,}$';

  // File Types
  static const List<String> allowedImageTypes = [
    'jpg', 'jpeg', 'png', 'gif', 'bmp', 'webp'
  ];
  static const List<String> allowedDocumentTypes = [
    'pdf', 'doc', 'docx', 'xls', 'xlsx', 'ppt', 'pptx', 'txt'
  ];

  // File Sizes (in bytes)
  static const int maxImageSize = 5 * 1024 * 1024; // 5MB
  static const int maxDocumentSize = 10 * 1024 * 1024; // 10MB

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double defaultBorderRadius = 8.0;
  static const double cardElevation = 2.0;
  static const double buttonHeight = 48.0;
  static const double inputHeight = 56.0;

  // Breakpoints
  static const double mobileBreakpoint = 600;
  static const double tabletBreakpoint = 1024;
  static const double desktopBreakpoint = 1440;
}

class ApiEndpoints {
  // Auth Endpoints
  static const String login = '/auth/login';
  static const String logout = '/auth/logout';
  static const String refreshToken = '/auth/refresh';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String changePassword = '/auth/change-password';
  static const String profile = '/auth/profile';

  // User Endpoints
  static const String users = '/users';
  static const String userPermissions = '/users/permissions';
  static const String userRoles = '/users/roles';

  // Product Endpoints
  static const String products = '/products';
  static const String categories = '/categories';
  static const String brands = '/brands';

  // Order Endpoints
  static const String orders = '/orders';
  static const String orderItems = '/order-items';

  // Customer Endpoints
  static const String customers = '/customers';

  // Reports Endpoints
  static const String reports = '/reports';
  static const String analytics = '/analytics';

  // File Upload
  static const String upload = '/files/upload';
  static const String download = '/files/download';
}

class ErrorMessages {
  static const String networkError = 'خطأ في الاتصال. تحقق من الإنترنت';
  static const String serverError = 'خطأ في الخادم. حاول مرة أخرى';
  static const String unauthorizedError = 'غير مخول. سجل دخولك مرة أخرى';
  static const String forbiddenError = 'ليس لديك صلاحية للوصول';
  static const String notFoundError = 'البيانات غير موجودة';
  static const String validationError = 'خطأ في البيانات المدخلة';
  static const String timeoutError = 'انتهت مهلة الاتصال';
  static const String cancelledError = 'تم إلغاء الطلب';
  static const String unknownError = 'حدث خطأ غير متوقع';
}

class SuccessMessages {
  static const String loginSuccess = 'تم تسجيل الدخول بنجاح';
  static const String logoutSuccess = 'تم تسجيل الخروج بنجاح';
  static const String saveSuccess = 'تم الحفظ بنجاح';
  static const String updateSuccess = 'تم التحديث بنجاح';
  static const String deleteSuccess = 'تم الحذف بنجاح';
  static const String uploadSuccess = 'تم الرفع بنجاح';
  static const String passwordChangeSuccess = 'تم تغيير كلمة المرور بنجاح';
} 