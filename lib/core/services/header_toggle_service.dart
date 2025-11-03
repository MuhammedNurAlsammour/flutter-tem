import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Header görünürlük servisi - header toggle durumu yönetimi için kullanılır
class HeaderToggleService extends ChangeNotifier {
  static const String _headerVisibilityKey = 'headerVisibilityState';
  bool _isHeaderVisible = true;

  bool get isHeaderVisible => _isHeaderVisible;

  HeaderToggleService() {
    _initializeFromLocalStorage();
  }

  /// SharedPreferences'tan header durumunu yükle
  Future<void> _initializeFromLocalStorage() async {
    final prefs = await SharedPreferences.getInstance();
    _isHeaderVisible = prefs.getBool(_headerVisibilityKey) ?? true;
    notifyListeners();
  }

  /// Header durumunu değiştir (toggle)
  Future<void> toggleHeader() async {
    _isHeaderVisible = !_isHeaderVisible;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_headerVisibilityKey, _isHeaderVisible);
    notifyListeners();
  }

  /// Header görünürlüğünü belirli bir değere ayarla
  Future<void> setHeaderVisibility(bool visible) async {
    _isHeaderVisible = visible;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_headerVisibilityKey, _isHeaderVisible);
    notifyListeners();
  }
}
