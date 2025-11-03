import 'package:flutter/material.dart';

/// Bottom sheet seçenekleri sınıfı
class BottomSheetOptions {
  final String? panelClass;
  final String? backdropClass;
  final TextDirection? direction;

  BottomSheetOptions({
    this.panelClass,
    this.backdropClass,
    this.direction,
  });
}

/// Bottom sheet parametreleri sınıfı
class BottomSheetParameters {
  final Widget Function(BuildContext)? componentBuilder;
  final dynamic data;
  final Function(dynamic result)? afterDismissed;
  final BottomSheetOptions? options;
  final bool disableClose;

  BottomSheetParameters({
    this.componentBuilder,
    this.data,
    this.afterDismissed,
    this.options,
    this.disableClose = false,
  });
}

/// Bottom sheet servisi - alt panel yönetimi için kullanılır
class BottomSheetService {
  /// Bottom sheet aç
  Future<void> openBottomSheet(
    BuildContext context,
    BottomSheetParameters parameters,
  ) async {
    if (parameters.componentBuilder == null) return;

    final result = await showModalBottomSheet(
      context: context,
      isDismissible: !parameters.disableClose,
      enableDrag: !parameters.disableClose,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        Widget content = parameters.componentBuilder!(context);

        // Direction kontrolü
        if (parameters.options?.direction != null) {
          content = Directionality(
            textDirection: parameters.options!.direction!,
            child: content,
          );
        }

        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: content,
        );
      },
    );

    if (parameters.afterDismissed != null) {
      parameters.afterDismissed!(result);
    }
  }
}
