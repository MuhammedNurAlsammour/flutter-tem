import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Oturum zamanlayıcı servisi - oturum süresi takibi ve yenileme için kullanılır
class SessionTimerService {
  static const int _warningTimeMinutes = 55;
  static const int _inactivityTimeMinutes = 200;

  Timer? _sessionTimer;
  Timer? _inactivityTimer;
  DateTime? _lastActivityTime;
  VoidCallback? _onSessionExpired;
  Function(int remainingMinutes)? _onShowWarning;

  /// Servisi başlat
  void initialize({
    required VoidCallback onSessionExpired,
    required Function(int remainingMinutes) onShowWarning,
  }) {
    _onSessionExpired = onSessionExpired;
    _onShowWarning = onShowWarning;
  }

  /// Aktivite izlemeyi başlat
  void startActivityMonitoring() {
    stopActivityMonitoring();
    _lastActivityTime = DateTime.now();
    _startInactivityTimer();
  }

  /// Aktivite izlemeyi durdur
  void stopActivityMonitoring() {
    _inactivityTimer?.cancel();
    _inactivityTimer = null;
  }

  /// Aktiviteyi kaydet
  void recordActivity() {
    _lastActivityTime = DateTime.now();
    _resetInactivityTimer();
  }

  /// İnaktivite zamanlayıcıyı başlat
  void _startInactivityTimer() {
    _inactivityTimer?.cancel();
    _inactivityTimer = Timer(
      Duration(minutes: _inactivityTimeMinutes),
      () {
        if (_onShowWarning != null) {
          _onShowWarning!(1);
        }
      },
    );
  }

  /// İnaktivite zamanlayıcıyı sıfırla
  void _resetInactivityTimer() {
    if (_inactivityTimer?.isActive ?? false) {
      _startInactivityTimer();
    }
  }

  /// Oturum zamanlayıcıyı başlat
  Future<void> startTimer() async {
    clearTimer();

    final expiration = await _getTokenExpiration();
    if (expiration == null) {
      _endSession();
      return;
    }

    final timeUntilExpiration = expiration.difference(DateTime.now());
    if (timeUntilExpiration.isNegative) {
      _endSession();
      return;
    }

    final warningTime =
        timeUntilExpiration - Duration(minutes: _warningTimeMinutes);

    if (warningTime.isNegative) {
      // Süre çok az kaldı, hemen uyarı göster
      final remainingMinutes = timeUntilExpiration.inMinutes;
      if (_onShowWarning != null) {
        _onShowWarning!(remainingMinutes);
      }
    } else {
      // Uyarı zamanında uyarı göster
      _sessionTimer = Timer(warningTime, () {
        if (_onShowWarning != null) {
          _onShowWarning!(1);
        }
      });
    }
  }

  /// Token süresini al
  Future<DateTime?> _getTokenExpiration() async {
    final prefs = await SharedPreferences.getInstance();
    final expirationStr = prefs.getString('expiration');
    if (expirationStr == null) return null;

    return DateTime.tryParse(expirationStr);
  }

  /// Oturumu uzat
  Future<void> extendSession({
    required Future<Map<String, dynamic>> Function() refreshTokenCallback,
  }) async {
    try {
      final result = await refreshTokenCallback();

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', result['accessToken'] ?? '');
      await prefs.setString('refreshToken', result['refreshToken'] ?? '');
      await prefs.setString('expiration', result['expiration'] ?? '');

      clearTimer();
      await startTimer();
    } catch (e) {
      _endSession();
    }
  }

  /// Oturumu sonlandır
  void _endSession() {
    clearTimer();
    if (_onSessionExpired != null) {
      _onSessionExpired!();
    }
  }

  /// Zamanlayıcıyı temizle
  void clearTimer() {
    _sessionTimer?.cancel();
    _sessionTimer = null;
  }

  /// Zamanlayıcıyı durdur
  void stopTimer() {
    clearTimer();
    stopActivityMonitoring();
  }

  /// Dispose
  void dispose() {
    stopTimer();
  }
}
