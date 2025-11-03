import 'package:flutter/material.dart';

/// Dialog pozisyon sınıfı
class DialogPosition {
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;

  const DialogPosition({
    this.top,
    this.bottom,
    this.left,
    this.right,
  });
}

/// Dialog seçenekleri sınıfı
class DialogOptions {
  final String width;
  final String? height;
  final DialogPosition? position;

  DialogOptions({
    this.width = '250px',
    this.height,
    this.position,
  });
}

/// Dialog parametreleri sınıfı
class DialogParameters {
  final Widget Function(BuildContext) componentBuilder;
  final dynamic data;
  final Function(dynamic result)? afterClosed;
  final DialogOptions? options;
  final bool disableClose;

  DialogParameters({
    required this.componentBuilder,
    this.data,
    this.afterClosed,
    this.options,
    this.disableClose = false,
  });
}

/// Dialog servisi - dialog yönetimi için kullanılır
class DialogService {
  /// Dialog aç
  Future<void> openDialog(
    BuildContext context,
    DialogParameters dialogParameters,
  ) async {
    if (dialogParameters.componentBuilder == null) return;

    final options = dialogParameters.options ?? DialogOptions();
    final width = _parseSize(options.width);

    final result = await showDialog(
      context: context,
      barrierDismissible: !dialogParameters.disableClose,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: _getInsetPadding(options.position),
          child: Container(
            width: width,
            constraints: BoxConstraints(
              maxHeight: options.height != null
                  ? _parseSize(options.height!)
                  : double.infinity,
            ),
            child: dialogParameters.componentBuilder(context),
          ),
        );
      },
    );

    if (dialogParameters.afterClosed != null) {
      dialogParameters.afterClosed!(result);
    }
  }

  /// Boyut string'ini double'a çevir (örn: "250px" -> 250.0)
  double _parseSize(String size) {
    final numericValue = size.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(numericValue) ?? 250.0;
  }

  /// Pozisyona göre inset padding hesapla
  EdgeInsets _getInsetPadding(DialogPosition? position) {
    if (position == null) {
      return const EdgeInsets.symmetric(horizontal: 40.0, vertical: 24.0);
    }

    return EdgeInsets.only(
      top: position.top ?? 24.0,
      bottom: position.bottom ?? 24.0,
      left: position.left ?? 40.0,
      right: position.right ?? 40.0,
    );
  }
}
