import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:injectable/injectable.dart';

import '../theme/theme_service.dart';

/// Alert servisi için pozisyon enum'u
enum AlertPosition {
  top,
  right,
  bottom,
  left,
  center,
}

/// Alert yapılandırma sınıfı
class AlertConfig {
  final int duration;
  final AlertPosition positionY;
  final AlertPosition positionX;

  AlertConfig({
    this.duration = 2500,
    this.positionY = AlertPosition.bottom,
    this.positionX = AlertPosition.right,
  });
}

/// Alert servisi - bildirim mesajları göstermek için kullanılır
@singleton
class AlertService {
  AlertConfig _config;
  FToast? _fToast;

  AlertService() : _config = AlertConfig();

  /// Servisi başlat ve context'i ayarla
  void initialize(BuildContext context) {
    _fToast = FToast();
    _fToast!.init(context);
  }

  /// Başarı mesajı göster
  void success(
    String message, {
    VoidCallback? callback,
    int? duration,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.green,
      icon: Icons.check_circle,
      callback: callback,
      duration: duration ?? _config.duration,
    );
  }

  /// Hata mesajı göster
  void error(
    String message, {
    VoidCallback? callback,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.red,
      icon: Icons.error,
      callback: callback,
      gravity: ToastGravity.TOP,
    );
  }

  /// Uyarı mesajı göster
  void warning(
    String message, {
    VoidCallback? callback,
  }) {
    _showToast(
      message: message,
      backgroundColor: Colors.orange,
      icon: Icons.warning,
      callback: callback,
    );
  }

  /// Bilgi mesajı göster
  void info(
    String message, {
    VoidCallback? callback,
    int? duration,
  }) {
    _showToast(
      message: message,
      backgroundColor: const Color(0xFF2E9AFE),
      icon: Icons.info,
      callback: callback,
      duration: duration ?? _config.duration,
    );
  }

  /// Tüm bildirimleri kapat
  void dismissAll() {
    _fToast?.removeCustomToast();
  }

  /// Yapılandırmayı güncelle
  void setConfig(AlertConfig config) {
    _config = config;
  }

  /// Yapılandırmayı varsayılana sıfırla
  void resetConfig() {
    _config = AlertConfig();
  }

  /// Toast mesajını göster (internal method)
  void _showToast({
    required String message,
    required Color backgroundColor,
    required IconData icon,
    VoidCallback? callback,
    int? duration,
    ToastGravity? gravity,
  }) {
    if (_fToast == null) {
      // Fallback to simple toast if not initialized
      Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: gravity ?? _getGravity(),
        backgroundColor: backgroundColor,
        textColor: Colors.white,
      );
      return;
    }

    Widget toast = Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.0),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 12.0),
          Flexible(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    _fToast!.showToast(
      child: GestureDetector(
        onTap: callback,
        child: toast,
      ),
      gravity: gravity ?? _getGravity(),
      toastDuration: Duration(milliseconds: duration ?? _config.duration),
    );
  }

  /// Pozisyondan Toast gravity'sini al
  ToastGravity _getGravity() {
    if (_config.positionY == AlertPosition.top) {
      return ToastGravity.TOP;
    } else if (_config.positionY == AlertPosition.bottom) {
      return ToastGravity.BOTTOM;
    }
    return ToastGravity.CENTER;
  }

  /// Frosted Glass Alert Banner göster (الأسفل)
  /// @param context BuildContext
  /// @param title النص الأول (العنوان)
  /// @param message النص الثاني (الرسالة)
  /// @param duration المدة بالثواني - varsayılan null (لا يختفي تلقائياً)
  void showFrostedGlassAlert(
    BuildContext context, {
    required String title,
    required String message,
    int? duration,
  }) {
    final overlay = Overlay.of(context);
    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => ValueListenableBuilder<AppTheme>(
        valueListenable: ThemeService().currentTheme,
        builder: (context, theme, child) {
          final colors =
              ThemeService().getThemeData(theme).extension<ThemeColors>() ??
                  ThemeColors.light();

          return Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Material(
              color: Colors.transparent,
              child: GestureDetector(
                onTap: () {
                  overlayEntry.remove();
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.9),
                            Colors.grey.shade100.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 4),
                            spreadRadius: 0,
                          ),
                          BoxShadow(
                            color: Colors.white.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, -2),
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // النص الأول
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: colors.onSurface,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // النص الثاني
                          Text(
                            message,
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                            style: TextStyle(
                              color: colors.onSurface.withOpacity(0.8),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.2,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );

    overlay.insert(overlayEntry);

    // إذا كانت هناك مدة محددة، أزل Banner بعد انتهاء المدة
    if (duration != null && duration > 0) {
      Future.delayed(Duration(seconds: duration), () {
        if (overlayEntry.mounted) {
          overlayEntry.remove();
        }
      });
    }
  }
}
