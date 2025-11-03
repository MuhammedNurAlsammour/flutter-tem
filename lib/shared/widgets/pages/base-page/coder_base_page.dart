import 'package:flutter/material.dart';

import '../../../../../core/theme/theme_service.dart';

/// Base Page Widget - Tüm sayfalar için temel yapı
/// Tüm sayfalar için ortak yapıyı sağlar
class CoderBasePage extends StatelessWidget {
  /// Sayfa başlığı
  final String? title;

  /// Sayfa içeriği
  final Widget child;

  /// Header widget'ı (üst kısım)
  final Widget? header;

  /// Liste widget'ı (alt kısım)
  final Widget? list;

  /// Breadcrumbs gösterilsin mi?
  final bool showBreadcrumbs;

  /// Breadcrumbs widget'ı
  final Widget? breadcrumbs;

  const CoderBasePage({
    super.key,
    this.title,
    required this.child,
    this.header,
    this.list,
    this.showBreadcrumbs = false,
    this.breadcrumbs,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, _) {
        final themeService = ThemeService();
        final colors =
            themeService.getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();

        return Container(
          color: colors.background,
          child: Column(
            children: [
              // Breadcrumbs
              if (showBreadcrumbs && breadcrumbs != null) breadcrumbs!,

              // Header
              if (header != null) header!,

              // Content (List)
              Expanded(
                child: child,
              ),

              // List widget
              if (list != null) list!,
            ],
          ),
        );
      },
    );
  }
}
