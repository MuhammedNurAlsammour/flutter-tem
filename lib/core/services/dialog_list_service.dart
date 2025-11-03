import 'package:flutter/material.dart';

/// Dialog listesi servisi - ID bazlı dialog yönetimi için kullanılır
class DialogListService {
  final Set<String> _openedDialogs = {};

  /// Dialog aç (ID kontrolü ile)
  Future<T?> openDialog<T>({
    required BuildContext context,
    required Widget Function(BuildContext) componentBuilder,
    String? id,
    Widget Function(BuildContext)? componentListById,
    Map<String, dynamic>? options,
    bool disableClose = false,
    dynamic data,
    Function(dynamic result)? afterClosed,
  }) async {
    final dialogId = id ?? '';

    // Aynı ID'li dialog zaten açıksa, yeni dialog açma
    if (_openedDialogs.contains(dialogId)) {
      return null;
    }

    // Dialog ID'sini işaretle
    _openedDialogs.add(dialogId);

    final width = options?['width'] != null
        ? _parseSize(options!['width'] as String)
        : 500.0;

    try {
      final result = await showDialog<T>(
        context: context,
        barrierDismissible: !disableClose,
        builder: (BuildContext dialogContext) {
          return Dialog(
            child: Container(
              width: width,
              child: componentBuilder(dialogContext),
            ),
          );
        },
      );

      // Dialog kapandığında callback çağır
      if (afterClosed != null) {
        afterClosed(result);
      }

      return result;
    } finally {
      // Dialog kapandığında ID'yi kaldır
      _openedDialogs.remove(dialogId);
    }
  }

  /// Boyut string'ini double'a çevir
  double _parseSize(String size) {
    final numericValue = size.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(numericValue) ?? 500.0;
  }

  /// Belirli bir dialog açık mı kontrol et
  bool isDialogOpen(String id) {
    return _openedDialogs.contains(id);
  }

  /// Tüm açık dialog'ları temizle
  void clearAll() {
    _openedDialogs.clear();
  }
}
