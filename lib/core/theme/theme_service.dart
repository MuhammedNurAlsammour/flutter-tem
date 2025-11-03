import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../injection/injection.dart';
import '../storage/storage_service.dart';

class ThemeService {
  static final ThemeService _instance = ThemeService._internal();
  factory ThemeService() => _instance;
  ThemeService._internal();

  final ValueNotifier<AppTheme> _currentTheme = ValueNotifier(AppTheme.light);
  ValueNotifier<AppTheme> get currentTheme => _currentTheme;
  // Uygulama genelinde yazı ölçeği için değer
  final ValueNotifier<double> _currentTextScale = ValueNotifier(1.0);
  ValueNotifier<double> get currentTextScale => _currentTextScale;

  static const String _themeKey = 'app_theme';
  static const String _textScaleKey = 'app_text_scale';

  // تهيئة الخدمة
  Future<void> initialize() async {
    final storageService = locate<StorageService>();
    final savedTheme = await storageService.getString(_themeKey);
    final savedScaleString = await storageService.getString(_textScaleKey);

    if (savedTheme != null) {
      final theme = AppTheme.values.firstWhere(
        (t) => t.name == savedTheme,
        orElse: () => AppTheme.light,
      );
      await setTheme(theme);
    }

    // Kayıtlı yazı ölçeğini yükle
    if (savedScaleString != null) {
      final parsed = double.tryParse(savedScaleString);
      if (parsed != null) {
        _currentTextScale.value = _clampTextScale(parsed);
      }
    }
  }

  // تغيير الثيم
  Future<void> setTheme(AppTheme theme) async {
    _currentTheme.value = theme;
    final storageService = locate<StorageService>();
    await storageService.setString(_themeKey, theme.name);

    // تطبيق ألوان شريط الحالة
    _updateSystemUI(theme);
  }

  // تبديل الثيم
  Future<void> toggleTheme() async {
    final newTheme =
        _currentTheme.value == AppTheme.light ? AppTheme.dark : AppTheme.light;
    await setTheme(newTheme);
  }

  // Yazı ölçeğini ayarla ve kalıcı hale getir
  Future<void> setTextScale(double scale) async {
    final clamped = _clampTextScale(scale);
    _currentTextScale.value = clamped;
    final storageService = locate<StorageService>();
    await storageService.setString(_textScaleKey, clamped.toString());
  }

  // Yazı ölçeğini arttır (adım: 0.1)
  Future<void> increaseTextScale() =>
      setTextScale(_currentTextScale.value + 0.1);

  // Yazı ölçeğini azalt (adım: 0.1)
  Future<void> decreaseTextScale() =>
      setTextScale(_currentTextScale.value - 0.1);

  // Varsayılana sıfırla
  Future<void> resetTextScale() => setTextScale(1.0);

  // Geçerli aralığa sıkıştırma
  double _clampTextScale(double value) {
    // Minimum 0.6, maksimum 1.6 aralığı
    if (value < 0.6) return 0.6;
    if (value > 1.6) return 1.6;
    return double.parse(value.toStringAsFixed(2));
  }

  // تحديث واجهة النظام
  void _updateSystemUI(AppTheme theme) {
    final colors = _getThemeColors(theme);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: colors.primary,
        statusBarIconBrightness:
            theme == AppTheme.dark ? Brightness.light : Brightness.dark,
        systemNavigationBarColor: colors.surface,
        systemNavigationBarIconBrightness:
            theme == AppTheme.dark ? Brightness.light : Brightness.dark,
      ),
    );
  }

  // الحصول على ألوان الثيم
  ThemeColors _getThemeColors(AppTheme theme) {
    switch (theme) {
      case AppTheme.light:
        return ThemeColors.light();
      case AppTheme.dark:
        return ThemeColors.dark();
      case AppTheme.blue:
        return ThemeColors.blue();
      case AppTheme.purple:
        return ThemeColors.purple();
    }
  }

  // إنشاء ThemeData
  ThemeData getThemeData(AppTheme theme) {
    final colors = _getThemeColors(theme);
    final isDark = theme == AppTheme.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: isDark ? Brightness.dark : Brightness.light,
      primaryColor: colors.primary,
      scaffoldBackgroundColor: colors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: colors.primary,
        brightness: isDark ? Brightness.dark : Brightness.light,
        surface: colors.surface,
        onSurface: colors.onSurface,
        secondary: colors.accent,
        onSecondary: colors.onAccent,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: colors.primary,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      cardTheme: CardTheme(
        color: colors.surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      listTileTheme: ListTileThemeData(
        selectedTileColor: colors.primary.withOpacity(0.1),
        selectedColor: colors.primary,
        iconColor: colors.onSurface.withOpacity(0.7),
        textColor: colors.onSurface,
      ),
      extensions: <ThemeExtension<dynamic>>[
        colors,
      ],
    );
  }
}

// تعداد الثيمات المتاحة
enum AppTheme {
  light,
  dark,
  blue,
  purple,
}

// فئة ألوان الثيم
class ThemeColors extends ThemeExtension<ThemeColors> {
  final Color primary;
  final Color onPrimary;
  final Color accent;
  final Color onAccent;
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color sidebarBackground;
  final Color sidebarText;
  final Color sidebarIcon;
  final Color error;
  final Color onError;
  final Color success;
  final Color warning;
  final Color info;

  const ThemeColors({
    required this.primary,
    required this.onPrimary,
    required this.accent,
    required this.onAccent,
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.sidebarBackground,
    required this.sidebarText,
    required this.sidebarIcon,
    required this.error,
    required this.onError,
    required this.success,
    required this.warning,
    required this.info,
  });

  // ثيم فاتح
  factory ThemeColors.light() => const ThemeColors(
        primary: Color(0xFF0C4B3C), // Deep forest green (primary)
        onPrimary: Color(0xFFFFFFFF), // White text on primary
        accent: Color(0xFF4F9A8A), // Balanced teal (secondary)
        onAccent: Color(0xFFFFFFFF), // White text on accent
        background: Color(0xFFF7F1E3), // Soft cream (background)
        onBackground: Color(0xFF0C4B3C), // Dark green text
        surface: Color(0xFFFFFFFF), // White surface
        onSurface: Color(0xFF0C4B3C), // Dark green text
        sidebarBackground: Color(0xFF0C4B3C), // Deep forest green sidebar
        sidebarText: Color(0xFFFFFFFF), // White text for better visibility
        sidebarIcon: Color(0xFFFFFFFF), // White icons for better visibility
        error: Color(0xFFE53E3E), // Red error
        onError: Color(0xFFFFFFFF), // White text on error
        success: Color(0xFF38A169), // Green success
        warning: Color(0xFFD69E2E), // Yellow warning
        info: Color(0xFF4F9A8A), // Teal info (matches accent)
      );

// ثيم داكن محسّن - ألوان أعمق وأقل إرهاقاً للعين
  factory ThemeColors.dark() => const ThemeColors(
        primary: Color(0xFF1E293B), // أزرق رمادي غامق
        onPrimary: Color(0xFFE2E8F0), // نص فاتح
        accent: Color(0xFF64748B), // أزرق رمادي متوسط
        onAccent: Color(0xFFFFFFFF), // أبيض
        background: Color(0xFF0F172A), // أسود مع زرقة
        onBackground: Color(0xFFE2E8F0), // نص فاتح
        surface: Color(0xFF1E293B), // أزرق رمادي غامق
        onSurface: Color(0xFFE2E8F0), // نص فاتح
        sidebarBackground: Color(0xFF0F172A), // أسود مع زرقة
        sidebarText: Color(0xFFE2E8F0), // نص فاتح
        sidebarIcon: Color(0xFF94A3B8), // أيقونات متوسطة الفتح
        error: Color(0xFFEF4444), // أحمر محسّن
        onError: Color(0xFFFFFFFF), // أبيض
        success: Color(0xFF22C55E), // أخضر فاتح
        warning: Color(0xFFEAB308), // أصفر فاتح
        info: Color(0xFF06B6D4), // أزرق فاتح
      );

// ثيم أزرق محسّن - ألوان أزرق ناعمة وفاتحة
  factory ThemeColors.blue() => const ThemeColors(
        primary: Color(0xFF0EA5E9), // أزرق سماوي
        onPrimary: Color(0xFFFFFFFF), // أبيض
        accent: Color(0xFF06B6D4), // تيال فاتح
        onAccent: Color(0xFFFFFFFF), // أبيض
        background: Color(0xFFF0F9FF), // أزرق فاتح جداً
        onBackground: Color(0xFF0C4A6E), // أزرق غامق
        surface: Color(0xFFFFFFFF), // أبيض
        onSurface: Color(0xFF0C4A6E), // أزرق غامق
        sidebarBackground: Color(0xFF0369A1), // أزرق متوسط
        sidebarText: Color(0xFFFFFFFF), // أبيض
        sidebarIcon: Color(0xFFBAE6FD), // أيقونات فاتحة
        error: Color(0xFFDC3545), // أحمر
        onError: Color(0xFFFFFFFF), // أبيض
        success: Color(0xFF28A745), // أخضر
        warning: Color(0xFFFFC107), // أصفر
        info: Color(0xFF0EA5E9), // أزرق (يطابق الأساسي)
      );

// ثيم بنفسجي محسّن - بنفسجي راقي وناعم
  factory ThemeColors.purple() => const ThemeColors(
        primary: Color(0xFF8B5CF6), // بنفسجي فاتح
        onPrimary: Color(0xFFFFFFFF), // أبيض
        accent: Color(0xFFA78BFA), // بنفسجي أفتح
        onAccent: Color(0xFFFFFFFF), // أبيض
        background: Color(0xFFFAF5FF), // بنفسجي فاتح جداً
        onBackground: Color(0xFF4C1D95), // بنفسجي غامق
        surface: Color(0xFFFFFFFF), // أبيض
        onSurface: Color(0xFF4C1D95), // بنفسجي غامق
        sidebarBackground: Color(0xFF7C3AED), // بنفسجي متوسط
        sidebarText: Color(0xFFFFFFFF), // أبيض
        sidebarIcon: Color(0xFFE9D5FF), // أيقونات فاتحة جداً
        error: Color(0xFFDC3545), // أحمر
        onError: Color(0xFFFFFFFF), // أبيض
        success: Color(0xFF28A745), // أخضر
        warning: Color(0xFFFFC107), // أصفر
        info: Color(0xFF8B5CF6), // بنفسجي (يطابق الأساسي)
      );
  @override
  ThemeColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? accent,
    Color? onAccent,
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? onSurface,
    Color? sidebarBackground,
    Color? sidebarText,
    Color? sidebarIcon,
    Color? error,
    Color? onError,
    Color? success,
    Color? warning,
    Color? info,
  }) {
    return ThemeColors(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      sidebarBackground: sidebarBackground ?? this.sidebarBackground,
      sidebarText: sidebarText ?? this.sidebarText,
      sidebarIcon: sidebarIcon ?? this.sidebarIcon,
      error: error ?? this.error,
      onError: onError ?? this.onError,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
    );
  }

  @override
  ThemeColors lerp(ThemeExtension<ThemeColors>? other, double t) {
    if (other is! ThemeColors) {
      return this;
    }
    return ThemeColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      onSurface: Color.lerp(onSurface, other.onSurface, t)!,
      sidebarBackground:
          Color.lerp(sidebarBackground, other.sidebarBackground, t)!,
      sidebarText: Color.lerp(sidebarText, other.sidebarText, t)!,
      sidebarIcon: Color.lerp(sidebarIcon, other.sidebarIcon, t)!,
      error: Color.lerp(error, other.error, t)!,
      onError: Color.lerp(onError, other.onError, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
    );
  }
}
