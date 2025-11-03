import 'package:flutter/material.dart';

import '../../../../../core/theme/theme_service.dart';
import '../../../karmed_input_search_toggle.dart';

/// Page Header Widget - Sayfa başlığı ve arama/ekleme işlemleri için
/// Base header widget'ı - tüm sayfalar için ortak header yapısı
class CoderPageHeader extends StatelessWidget {
  /// Arama yapılabilir mi?
  final bool showSearch;

  /// Ekleme butonu gösterilsin mi?
  final bool showAddButton;

  /// Ekleme butonu metni
  final String? addButtonText;

  /// Export menüsü gösterilsin mi?
  final bool showExportMenu;

  /// Filter menüsü gösterilsin mi?
  final bool showFilterMenu;

  /// Arama placeholder metni
  final String? searchPlaceholder;

  /// Ekleme butonuna tıklama callback'i
  final VoidCallback? onAdd;

  /// Arama callback'i
  final Function(String)? onSearch;

  /// Export callback'i
  final Function(String)? onExport;

  /// İzin kontrolü - Ekleme için
  final bool hasAddPermission;

  /// İzin kontrolü - Filter için
  final bool hasFilterPermission;

  /// Export seçenekleri
  final List<ExportOption>? exportOptions;

  /// Başlık widget'ı
  final Widget? titleWidget;

  /// Custom actions
  final List<Widget>? customActions;

  /// Loading durumu
  final bool isLoading;

  const CoderPageHeader({
    super.key,
    this.showSearch = false,
    this.showAddButton = false,
    this.addButtonText,
    this.showExportMenu = false,
    this.showFilterMenu = false,
    this.searchPlaceholder,
    this.onAdd,
    this.onSearch,
    this.onExport,
    this.hasAddPermission = true,
    this.hasFilterPermission = true,
    this.exportOptions,
    this.titleWidget,
    this.customActions,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, child) {
        final themeService = ThemeService();
        final colors =
            themeService.getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();

        // Check if we have only search and add (simple layout)
        final bool simpleLayout = showSearch &&
            showAddButton &&
            hasAddPermission &&
            !showFilterMenu &&
            !showExportMenu &&
            titleWidget == null &&
            (customActions == null || customActions!.isEmpty);

        return Card(
          elevation: 2,
          margin: const EdgeInsets.all(16),
          child: Container(
            padding: const EdgeInsets.all(16),
            child: simpleLayout
                ? _buildSimpleLayout(context, colors)
                : _buildComplexLayout(context, colors),
          ),
        );
      },
    );
  }

  /// Simple layout - Search and Add in one row
  Widget _buildSimpleLayout(BuildContext context, ThemeColors colors) {
    return Row(
      children: [
        // Arama
        Expanded(
          child: _buildSearchField(context),
        ),

        // Add Button - Outline Style
        if (showAddButton && hasAddPermission) ...[
          const SizedBox(width: 8),
          _buildOutlineButton(
            context: context,
            colors: colors,
            icon: Icons.add_rounded,
            text: addButtonText ?? 'Yeni Kayıt',
            onPressed: isLoading ? null : onAdd,
          ),
        ],
      ],
    );
  }

  /// Complex layout - Multiple rows
  Widget _buildComplexLayout(BuildContext context, ThemeColors colors) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Başlık ve Action Buttons
        Row(
          children: [
            // Başlık
            if (titleWidget != null)
              Expanded(
                child: titleWidget!,
              )
            else
              const SizedBox(),

            // Action Buttons - Outline Style
            if (showAddButton && hasAddPermission)
              _buildOutlineButton(
                context: context,
                colors: colors,
                icon: Icons.add_rounded,
                text: addButtonText ?? 'Yeni Kayıt',
                onPressed: isLoading ? null : onAdd,
              ),

            // Custom Actions
            if (customActions != null) ...customActions!,
          ],
        ),

        // Arama ve Filtreler
        if (showSearch || showFilterMenu || showExportMenu) ...[
          const SizedBox(height: 16),
          Row(
            children: [
              // Arama
              if (showSearch)
                Expanded(
                  child: _buildSearchField(context),
                ),

              // Export Menu
              if (showExportMenu && exportOptions != null) ...[
                const SizedBox(width: 8),
                _buildExportMenu(context),
              ],

              // Filter Menu - Outline Style
              if (showFilterMenu && hasFilterPermission) ...[
                const SizedBox(width: 8),
                _buildOutlineButton(
                  context: context,
                  colors: colors,
                  icon: Icons.filter_list_rounded,
                  text: 'Filtrele',
                  onPressed: () {
                    // TODO: Filter dialog açılacak
                  },
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return KarmedInputSearchToggle(
      placeholder: searchPlaceholder ?? 'Arama...',
      searchMode: SearchMode.enter,
      debounceTime: 500,
      onSearchChange: onSearch,
    );
  }

  Widget _buildExportMenu(BuildContext context) {
    final themeService = ThemeService();
    final currentTheme = ThemeService().currentTheme.value;
    final colors =
        themeService.getThemeData(currentTheme).extension<ThemeColors>() ??
            ThemeColors.light();
    final primaryColor = colors.primary;

    return PopupMenuButton<String>(
      offset: const Offset(0, 48),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              primaryColor.withOpacity(0.8),
              primaryColor,
            ],
          ),
          borderRadius: BorderRadius.circular(9999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_download_rounded,
              size: 20,
              color: Colors.white,
            ),
            const SizedBox(width: 8),
            const Text(
              'İndir',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 14,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      tooltip: 'Dışa Aktar',
      onSelected: (value) {
        onExport?.call(value);
      },
      itemBuilder: (context) {
        return [
          const PopupMenuItem(
            enabled: false,
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'İndirme Formatını Seçin',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          ...exportOptions!.map((option) => PopupMenuItem(
                value: option.type,
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    children: [
                      Icon(
                        option.icon,
                        color: _getExportIconColor(option.type),
                        size: 24,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              option.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              option.description,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 16,
                        color: Colors.grey.shade400,
                      ),
                    ],
                  ),
                ),
              )),
        ];
      },
    );
  }

  /// Outline Button Builder - For Add and Filter buttons
  Widget _buildOutlineButton({
    required BuildContext context,
    required ThemeColors colors,
    required IconData icon,
    required String text,
    VoidCallback? onPressed,
  }) {
    final primaryColor = colors.primary;

    return StatefulBuilder(
      builder: (context, setState) {
        bool isHovered = false;

        return MouseRegion(
          onEnter: (_) => setState(() => isHovered = true),
          onExit: (_) => setState(() => isHovered = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            height: 44,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              border: Border.all(
                color: primaryColor,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(9999),
              boxShadow: isHovered
                  ? [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ]
                  : null,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(9999),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedRotation(
                        duration: const Duration(milliseconds: 300),
                        turns:
                            isHovered && icon == Icons.add_rounded ? 0.25 : 0.0,
                        child: Icon(
                          icon,
                          size: 20,
                          color: primaryColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        text,
                        style: TextStyle(
                          color: primaryColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  /// Get export icon color based on type
  Color _getExportIconColor(String type) {
    switch (type) {
      case 'excel':
        return const Color(0xFF059669);
      case 'csv':
        return const Color(0xFF6366F1);
      case 'txt':
        return const Color(0xFF7C3AED);
      case 'json':
        return const Color(0xFFD97706);
      case 'html':
        return const Color(0xFFDC2626);
      default:
        return Colors.grey;
    }
  }
}

/// Export Seçeneği Modeli
class ExportOption {
  final String type;
  final String title;
  final String description;
  final IconData icon;
  final String? className;

  const ExportOption({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    this.className,
  });
}
