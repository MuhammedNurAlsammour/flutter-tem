import 'package:flutter/material.dart';

import '../../../../../shared/widgets/pages/base-page/index.dart';

/// İş İlanları Create Header Widget
/// İş ilanı ekleme ve arama için header widget'ı
class JobOpportunitiesCreateHeader extends StatelessWidget {
  /// Arama callback'i
  final Function(String)? onSearch;

  /// Ekleme callback'i
  final VoidCallback? onAdd;

  /// Export callback'i
  final Function(String)? onExport;

  /// Ekleme izni var mı?
  final bool hasAddPermission;

  /// Filtre izni var mı?
  final bool hasFilterPermission;

  /// Loading durumu
  final bool isLoading;

  /// Arama değeri
  final String? searchValue;

  const JobOpportunitiesCreateHeader({
    super.key,
    this.onSearch,
    this.onAdd,
    this.onExport,
    this.hasAddPermission = true,
    this.hasFilterPermission = true,
    this.isLoading = false,
    this.searchValue,
  });

  @override
  Widget build(BuildContext context) {
    return CoderPageHeader(
      showSearch: true,
      showAddButton: true,
      showExportMenu: false,
      showFilterMenu: false,
      addButtonText: 'نشر وظيفة',
      searchPlaceholder: 'ابحث عن الوظائف...',
      hasAddPermission: hasAddPermission,
      hasFilterPermission: hasFilterPermission,
      isLoading: isLoading,
      onAdd: hasAddPermission ? onAdd : null,
      onSearch: onSearch,
      onExport: onExport,
      exportOptions: const [
        ExportOption(
          type: 'excel',
          title: 'Excel Dışa Aktar',
          description: 'Düzenli Tablolar',
          icon: Icons.table_chart_rounded,
        ),
        ExportOption(
          type: 'csv',
          title: 'CSV Dışa Aktar',
          description: 'Virgülle Ayrılmış Veriler',
          icon: Icons.text_snippet_rounded,
        ),
        ExportOption(
          type: 'txt',
          title: 'TXT Dışa Aktar',
          description: 'Metin Dosyası',
          icon: Icons.description_rounded,
        ),
        ExportOption(
          type: 'json',
          title: 'JSON Dışa Aktar',
          description: 'JSON Formatı',
          icon: Icons.code_rounded,
        ),
        ExportOption(
          type: 'html',
          title: 'HTML Dışa Aktar',
          description: 'Web Sayfası',
          icon: Icons.language_rounded,
        ),
      ],
    );
  }
}
