import 'package:flutter/material.dart';

import 'theme_service.dart';

/// ThemeProvider - Global theme provider for the entire app
/// يوفر الثيم للكامل التطبيق بطريقة موحدة
class ThemeProvider extends ChangeNotifier {
  static final ThemeProvider _instance = ThemeProvider._internal();
  factory ThemeProvider() => _instance;
  ThemeProvider._internal();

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
    notifyListeners();
  }

  /// Set specific theme
  void setTheme(AppTheme theme) {
    _themeService.setTheme(theme);
    notifyListeners();
  }

  /// Listen to theme changes
  void addThemeListener(VoidCallback listener) {
    _themeService.currentTheme.addListener(listener);
  }

  /// Remove theme listener
  void removeThemeListener(VoidCallback listener) {
    _themeService.currentTheme.removeListener(listener);
  }
}

/// Global theme provider instance
final themeProvider = ThemeProvider();

/// Extension for easy access to theme in any widget
extension ThemeExtension on BuildContext {
  /// Get current theme
  AppTheme get currentTheme => themeProvider.currentTheme;

  /// Get theme colors
  ThemeColors get colors => themeProvider.colors;

  /// Get theme data
  ThemeData get themeData => themeProvider.themeData;
}

/// Global theme builder widget
class GlobalThemeBuilder extends StatelessWidget {
  final Widget Function(
      BuildContext context, AppTheme theme, ThemeColors colors) builder;

  const GlobalThemeBuilder({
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

/// Global theme consumer widget
class ThemeConsumer extends StatelessWidget {
  final Widget Function(
      BuildContext context, AppTheme theme, ThemeColors colors) builder;

  const ThemeConsumer({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return GlobalThemeBuilder(
      builder: builder,
    );
  }
}
