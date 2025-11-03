import 'package:flutter/material.dart';

import 'theme_service.dart';

/// ThemeHelper - Helper class for easy theme access
/// فئة مساعدة للوصول السهل للثيم
class ThemeHelper {
  static final ThemeHelper _instance = ThemeHelper._internal();
  factory ThemeHelper() => _instance;
  ThemeHelper._internal();

  final ThemeService _themeService = ThemeService();

  /// Get current theme
  AppTheme get currentTheme => _themeService.currentTheme.value;

  /// Get theme colors
  ThemeColors get colors =>
      _themeService.getThemeData(currentTheme).extension<ThemeColors>() ??
      ThemeColors.light();

  /// Get theme data
  ThemeData get themeData => _themeService.getThemeData(currentTheme);

  /// Toggle theme
  void toggleTheme() {
    _themeService.toggleTheme();
  }

  /// Set specific theme
  void setTheme(AppTheme theme) {
    _themeService.setTheme(theme);
  }

  /// Check if theme is light
  bool get isLight => currentTheme == AppTheme.light;

  /// Check if theme is dark
  bool get isDark => currentTheme == AppTheme.dark;

  /// Get primary color
  Color get primaryColor => colors.primary;

  /// Get accent color
  Color get accentColor => colors.accent;

  /// Get background color
  Color get backgroundColor => colors.background;

  /// Get surface color
  Color get surfaceColor => colors.surface;

  /// Get onSurface color
  Color get onSurfaceColor => colors.onSurface;

  /// Get onBackground color
  Color get onBackgroundColor => colors.onBackground;
}

/// Global theme helper instance
final themeHelper = ThemeHelper();

/// Extension for easy access to theme in any widget
extension ThemeHelperExtension on BuildContext {
  /// Get current theme
  AppTheme get currentTheme => themeHelper.currentTheme;

  /// Get theme colors
  ThemeColors get colors => themeHelper.colors;

  /// Get theme data
  ThemeData get themeData => themeHelper.themeData;

  /// Get primary color
  Color get primaryColor => colors.primary;

  /// Get accent color
  Color get accentColor => colors.accent;

  /// Get background color
  Color get backgroundColor => colors.background;

  /// Get surface color
  Color get surfaceColor => colors.surface;

  /// Get onSurface color
  Color get onSurfaceColor => colors.onSurface;

  /// Get onBackground color
  Color get onBackgroundColor => colors.onBackground;

  /// Check if theme is light
  bool get isLight => currentTheme == AppTheme.light;

  /// Check if theme is dark
  bool get isDark => currentTheme == AppTheme.dark;
}

/// Theme builder widget
class ThemeBuilder extends StatelessWidget {
  final Widget Function(
      BuildContext context, AppTheme theme, ThemeColors colors) builder;

  const ThemeBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, child) {
        final colors =
            ThemeService().getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();
        return builder(context, theme, colors);
      },
    );
  }
}

/// Simple theme consumer
class ThemeConsumer extends StatelessWidget {
  final Widget Function(BuildContext context, ThemeColors colors) builder;

  const ThemeConsumer({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      builder: (context, theme, colors) => builder(context, colors),
    );
  }
}
