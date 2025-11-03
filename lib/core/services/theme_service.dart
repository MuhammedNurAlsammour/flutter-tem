import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tema servisi - uygulama teması yönetimi için kullanılır
class ThemeService extends ChangeNotifier {
  static const String _themeKey = 'app-themes';
  String _currentTheme = 'light';

  String get currentTheme => _currentTheme;

  ThemeService() {
    _loadTheme();
  }

  /// Kaydedilmiş temayı yükle
  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    _currentTheme = prefs.getString(_themeKey) ?? 'light';
    notifyListeners();
  }

  /// Temayı ayarla ve kaydet
  Future<void> setTheme(String theme) async {
    _currentTheme = theme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_themeKey, theme);
    notifyListeners();
  }

  /// Açık tema mı kontrol et
  bool get isLightTheme => _currentTheme == 'light';

  /// Tema mode'unu al
  ThemeMode get themeMode {
    switch (_currentTheme) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.light;
    }
  }

  /// Açık tema verilerini al
  ThemeData getLightThemeData() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF2196F3),
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF2196F3),
        secondary: Color(0xFF03A9F4),
        surface: Colors.white,
      ),
    );
  }

  /// Koyu tema verilerini al
  ThemeData getDarkThemeData() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF1976D2),
      scaffoldBackgroundColor: const Color(0xFF121212),
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF1976D2),
        secondary: Color(0xFF0288D1),
        surface: Color(0xFF1E1E1E),
      ),
    );
  }

  /// Üçüncü tema verilerini al
  ThemeData getThirdThemeData() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF9C27B0),
      scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF9C27B0),
        secondary: Color(0xFFBA68C8),
        surface: Colors.white,
      ),
    );
  }

  /// Dördüncü tema verilerini al
  ThemeData getForThemeData() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: const Color(0xFF4CAF50),
      scaffoldBackgroundColor: const Color(0xFFFAFAFA),
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF4CAF50),
        secondary: Color(0xFF8BC34A),
        surface: Colors.white,
      ),
    );
  }

  /// Mevcut tema verilerini al
  ThemeData getCurrentThemeData() {
    switch (_currentTheme) {
      case 'dark':
        return getDarkThemeData();
      case 'light':
        return getLightThemeData();
      case 'third':
        return getThirdThemeData();
      case 'For':
        return getForThemeData();
      default:
        return getLightThemeData();
    }
  }

  /// Temayı değiştir (toggle)
  Future<void> toggleTheme() async {
    final newTheme = _currentTheme == 'light' ? 'dark' : 'light';
    await setTheme(newTheme);
  }
}
