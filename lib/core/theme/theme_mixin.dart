import 'package:flutter/material.dart';

import 'theme_service.dart';

/// ThemeMixin - Mixin for easy theme access in StatefulWidget
/// يوفر وصول سهل للثيم في StatefulWidget
mixin ThemeMixin<T extends StatefulWidget> on State<T> {
  late AppTheme _currentTheme;
  late ThemeColors _colors;
  late ThemeData _themeData;

  /// Get current theme
  AppTheme get currentTheme => _currentTheme;

  /// Get theme colors
  ThemeColors get colors => _colors;

  /// Get theme data
  ThemeData get themeData => _themeData;

  @override
  void initState() {
    super.initState();
    _initializeTheme();
    _addThemeListener();
  }

  @override
  void dispose() {
    _removeThemeListener();
    super.dispose();
  }

  /// Initialize theme
  void _initializeTheme() {
    _currentTheme = ThemeService().currentTheme.value;
    _themeData = ThemeService().getThemeData(_currentTheme);
    _colors = _themeData.extension<ThemeColors>() ?? ThemeColors.light();
  }

  /// Add theme listener
  void _addThemeListener() {
    ThemeService().currentTheme.addListener(_onThemeChanged);
  }

  /// Remove theme listener
  void _removeThemeListener() {
    ThemeService().currentTheme.removeListener(_onThemeChanged);
  }

  /// Theme changed callback
  void _onThemeChanged() {
    if (mounted) {
      setState(() {
        _currentTheme = ThemeService().currentTheme.value;
        _themeData = ThemeService().getThemeData(_currentTheme);
        _colors = _themeData.extension<ThemeColors>() ?? ThemeColors.light();
      });
    }
  }

  /// Toggle theme
  void toggleTheme() {
    ThemeService().toggleTheme();
  }

  /// Set specific theme
  void setTheme(AppTheme theme) {
    ThemeService().setTheme(theme);
  }
}

/// ThemeMixin for StatelessWidget
/// يوفر وصول سهل للثيم في StatelessWidget
mixin ThemeMixinStateless on StatelessWidget {
  /// Get current theme
  AppTheme get currentTheme => ThemeService().currentTheme.value;

  /// Get theme colors
  ThemeColors get colors =>
      ThemeService().getThemeData(currentTheme).extension<ThemeColors>() ??
      ThemeColors.light();

  /// Get theme data
  ThemeData get themeData => ThemeService().getThemeData(currentTheme);
}

/// ThemeMixin for StatefulWidget with automatic theme updates
/// يوفر تحديث تلقائي للثيم في StatefulWidget
mixin AutoThemeMixin<T extends StatefulWidget> on State<T> {
  late AppTheme _currentTheme;
  late ThemeColors _colors;
  late ThemeData _themeData;

  /// Get current theme
  AppTheme get currentTheme => _currentTheme;

  /// Get theme colors
  ThemeColors get colors => _colors;

  /// Get theme data
  ThemeData get themeData => _themeData;

  @override
  void initState() {
    super.initState();
    _initializeTheme();
    _addThemeListener();
  }

  @override
  void dispose() {
    _removeThemeListener();
    super.dispose();
  }

  /// Initialize theme
  void _initializeTheme() {
    _currentTheme = ThemeService().currentTheme.value;
    _themeData = ThemeService().getThemeData(_currentTheme);
    _colors = _themeData.extension<ThemeColors>() ?? ThemeColors.light();
  }

  /// Add theme listener
  void _addThemeListener() {
    ThemeService().currentTheme.addListener(_onThemeChanged);
  }

  /// Remove theme listener
  void _removeThemeListener() {
    ThemeService().currentTheme.removeListener(_onThemeChanged);
  }

  /// Theme changed callback
  void _onThemeChanged() {
    if (mounted) {
      setState(() {
        _currentTheme = ThemeService().currentTheme.value;
        _themeData = ThemeService().getThemeData(_currentTheme);
        _colors = _themeData.extension<ThemeColors>() ?? ThemeColors.light();
      });
    }
  }

  /// Toggle theme
  void toggleTheme() {
    ThemeService().toggleTheme();
  }

  /// Set specific theme
  void setTheme(AppTheme theme) {
    ThemeService().setTheme(theme);
  }
}
