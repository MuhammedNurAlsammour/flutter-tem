import 'package:flutter/material.dart';

import '../../../../../shared/widgets/pages/base-page/liste/coder_page_list.dart';
import '../../../contracts/models/job_opportunity_model.dart';

/// İş İlanları List Widget
/// İş ilanları listesini gösteren widget
class JobOpportunitiesList extends StatelessWidget {
  /// Liste verileri
  final List<JobOpportunityModel> data;

  /// Loading durumu
  final bool isLoading;

  /// Hata mesajı
  final String? errorMessage;

  /// Toplam satır sayısı
  final int totalRows;

  /// Filtre değeri
  final String? filterValue;

  /// Current page (1-based)
  final int? currentPage;

  /// Page size
  final int? pageSize;

  /// Satıra tıklama callback'i
  final Function(JobOpportunityModel)? onRowClick;

  /// Sıralama değişikliği callback'i
  final Function(SortEvent)? onSortChange;

  /// Sayfa değişikliği callback'i
  final Function(PaginationState)? onPageChange;

  /// Güncelleme callback'i
  final Function(JobOpportunityModel)? onUpdate;

  /// Silme callback'i
  final Function(JobOpportunityModel)? onDelete;

  /// Güncelleme izni var mı?
  final bool hasUpdatePermission;

  /// Silme izni var mı?
  final bool hasDeletePermission;

  const JobOpportunitiesList({
    super.key,
    required this.data,
    this.isLoading = false,
    this.errorMessage,
    this.totalRows = 0,
    this.filterValue,
    this.currentPage,
    this.pageSize,
    this.onRowClick,
    this.onSortChange,
    this.onPageChange,
    this.onUpdate,
    this.onDelete,
    this.hasUpdatePermission = true,
    this.hasDeletePermission = true,
  });

  @override
  Widget build(BuildContext context) {
    return CoderPageList<JobOpportunityModel>(
      data: data,
      columns: const [
        ColumnDefinition(
          name: 'title',
          label: 'العنوان',
          visible: true,
          sortable: true,
          type: 'string',
          showTooltip: true,
        ),
        ColumnDefinition(
          name: 'description',
          label: 'الوصف',
          visible: true,
          sortable: true,
          type: 'string',
          showTooltip: true,
        ),
        ColumnDefinition(
          name: 'cityName',
          label: 'المدينة',
          visible: true,
          sortable: true,
          type: 'string',
          showTooltip: true,
        ),
        ColumnDefinition(
          name: 'phoneNumber',
          label: 'رقم الهاتف',
          visible: true,
          sortable: false,
          type: 'string',
          showTooltip: true,
        ),
        ColumnDefinition(
          name: 'status',
          label: 'الحالة',
          visible: true,
          sortable: true,
          type: 'string',
          showTooltip: true,
        ),
      ],
      isLoading: isLoading,
      errorMessage: errorMessage,
      totalRows: totalRows,
      filterValue: filterValue,
      onRowClick: onRowClick,
      onSortChange: onSortChange,
      onPageChange: onPageChange,
      onUpdate: onUpdate,
      onDelete: onDelete,
      tableConfig: TableConfig(
        showCheckbox: false,
        showActions: true,
        showPagination: true,
        pageSizeOptions: const [25, 50, 75, 100],
        defaultPageSize: pageSize ?? 25,
        stickyHeader: true,
        enableRowHover: true,
        enableStriped: true,
        rowHeight: '48px',
        currentPage: currentPage ?? 1,
        totalPages: null, // Will be calculated from totalRows
      ),
      actionBuilder: (context, item) {
        return [
          if (hasUpdatePermission)
            IconButton(
              icon: const Icon(Icons.edit_rounded),
              color: Colors.blue,
              tooltip: 'Düzenle',
              onPressed: () => onUpdate?.call(item),
            ),
          if (hasDeletePermission)
            IconButton(
              icon: const Icon(Icons.delete_rounded),
              color: Colors.red,
              tooltip: 'Sil',
              onPressed: () => onDelete?.call(item),
            ),
        ];
      },
    );
  }
}
