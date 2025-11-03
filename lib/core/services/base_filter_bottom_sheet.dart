import 'package:flutter/material.dart';

/// Bottom sheet yapılandırma sınıfı
class BottomSheetConfig {
  final String? title;
  final double? height;
  final bool isDismissible;
  final bool enableDrag;
  final Color? backgroundColor;
  final ShapeBorder? shape;
  final bool isScrollControlled;
  final EdgeInsets? padding;

  const BottomSheetConfig({
    this.title,
    this.height,
    this.isDismissible = true,
    this.enableDrag = true,
    this.backgroundColor,
    this.shape,
    this.isScrollControlled = true,
    this.padding,
  });

  BottomSheetConfig copyWith({
    String? title,
    double? height,
    bool? isDismissible,
    bool? enableDrag,
    Color? backgroundColor,
    ShapeBorder? shape,
    bool? isScrollControlled,
    EdgeInsets? padding,
  }) {
    return BottomSheetConfig(
      title: title ?? this.title,
      height: height ?? this.height,
      isDismissible: isDismissible ?? this.isDismissible,
      enableDrag: enableDrag ?? this.enableDrag,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      shape: shape ?? this.shape,
      isScrollControlled: isScrollControlled ?? this.isScrollControlled,
      padding: padding ?? this.padding,
    );
  }
}

/// Filtreleme sonuç sınıfı
class FilterResult<T> {
  final T? data;
  final bool isApplied;
  final bool isCancelled;

  const FilterResult({
    this.data,
    this.isApplied = false,
    this.isCancelled = false,
  });

  FilterResult<T> copyWith({
    T? data,
    bool? isApplied,
    bool? isCancelled,
  }) {
    return FilterResult<T>(
      data: data ?? this.data,
      isApplied: isApplied ?? this.isApplied,
      isCancelled: isCancelled ?? this.isCancelled,
    );
  }
}

/// Base Filter Bottom Sheet Service
class BaseFilterBottomSheetService {
  /// Temel bottom sheet açma metodu
  Future<T?> showBottomSheet<T>({
    required BuildContext context,
    required Widget Function(BuildContext) builder,
    BottomSheetConfig? config,
  }) async {
    final defaultConfig = config ??
        const BottomSheetConfig(
          isScrollControlled: true,
          isDismissible: true,
          enableDrag: true,
        );

    return await showModalBottomSheet<T>(
      context: context,
      isScrollControlled: defaultConfig.isScrollControlled,
      isDismissible: defaultConfig.isDismissible,
      enableDrag: defaultConfig.enableDrag,
      backgroundColor: defaultConfig.backgroundColor ?? Colors.transparent,
      shape: defaultConfig.shape ??
          const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
      builder: (context) {
        return _buildBottomSheetWrapper(
          context: context,
          config: defaultConfig,
          child: builder(context),
        );
      },
    );
  }

  /// Bottom sheet wrapper
  Widget _buildBottomSheetWrapper({
    required BuildContext context,
    required BottomSheetConfig config,
    required Widget child,
  }) {
    Widget content = child;

    // Padding ekle
    if (config.padding != null) {
      content = Padding(
        padding: config.padding!,
        child: content,
      );
    }

    // Height kontrolü
    if (config.height != null) {
      content = SizedBox(
        height: config.height,
        child: content,
      );
    }

    // Container ile sar
    return Container(
      decoration: BoxDecoration(
        color: config.backgroundColor ?? Theme.of(context).cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          if (config.enableDrag) _buildDragHandle(context),

          // Title
          if (config.title != null) _buildTitle(context, config.title!),

          // Content
          Flexible(child: content),
        ],
      ),
    );
  }

  /// Drag handle widget'ı
  Widget _buildDragHandle(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 8),
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  /// Title widget'ı
  Widget _buildTitle(BuildContext context, String title) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }

  /// Onay/İptal butonları ile bottom sheet
  Future<bool?> showConfirmBottomSheet({
    required BuildContext context,
    required Widget content,
    String title = 'Filtrele',
    String confirmText = 'Uygula',
    String cancelText = 'İptal',
    BottomSheetConfig? config,
  }) async {
    return await showBottomSheet<bool>(
      context: context,
      config: config?.copyWith(title: title) ?? BottomSheetConfig(title: title),
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(child: content),
            _buildActionButtons(
              context: context,
              confirmText: confirmText,
              cancelText: cancelText,
            ),
          ],
        );
      },
    );
  }

  /// Aksiyon butonları
  Widget _buildActionButtons({
    required BuildContext context,
    required String confirmText,
    required String cancelText,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Colors.grey[300]!,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(cancelText),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(confirmText),
            ),
          ),
        ],
      ),
    );
  }
}
