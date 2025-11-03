import 'package:flutter/material.dart';

import '../../../../../core/theme/theme_service.dart';

/// Page List Widget - Liste/tablo gösterimi için base widget
/// Tüm listeler için ortak yapıyı sağlar
class CoderPageList<T> extends StatelessWidget {
  /// Liste verileri
  final List<T> data;

  /// Sütun tanımlamaları
  final List<ColumnDefinition> columns;

  /// Loading durumu
  final bool isLoading;

  /// Hata mesajı
  final String? errorMessage;

  /// Toplam satır sayısı
  final int totalRows;

  /// Filtre değeri
  final String? filterValue;

  /// Satıra tıklama callback'i
  final Function(T)? onRowClick;

  /// Sıralama değişikliği callback'i
  final Function(SortEvent)? onSortChange;

  /// Sayfa değişikliği callback'i
  final Function(PaginationState)? onPageChange;

  /// Güncelleme callback'i
  final Function(T)? onUpdate;

  /// Silme callback'i
  final Function(T)? onDelete;

  /// Empty state widget
  final Widget? emptyStateWidget;

  /// Custom empty message
  final String? emptyMessage;

  /// Actions widget
  final List<Widget> Function(BuildContext, T)? actionBuilder;

  /// Table configuration
  final TableConfig? tableConfig;

  const CoderPageList({
    super.key,
    required this.data,
    required this.columns,
    this.isLoading = false,
    this.errorMessage,
    this.totalRows = 0,
    this.filterValue,
    this.onRowClick,
    this.onSortChange,
    this.onPageChange,
    this.onUpdate,
    this.onDelete,
    this.emptyStateWidget,
    this.emptyMessage,
    this.actionBuilder,
    this.tableConfig,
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

        if (isLoading) {
          return Center(
            child: CircularProgressIndicator(
              color: colors.primary,
            ),
          );
        }

        if (errorMessage != null) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline_rounded,
                  size: 64,
                  color: colors.error,
                ),
                const SizedBox(height: 16),
                Text(
                  errorMessage!,
                  style: TextStyle(
                    fontSize: 16,
                    color: colors.error,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    // TODO: Retry callback
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Tekrar Dene'),
                ),
              ],
            ),
          );
        }

        if (data.isEmpty) {
          return emptyStateWidget ??
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.inbox_rounded,
                      size: 64,
                      color: colors.onSurface.withOpacity(0.5),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      emptyMessage ?? 'Kullanılabilir Veri Yok',
                      style: TextStyle(
                        fontSize: 16,
                        color: colors.onSurface.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              );
        }

        return Column(
          children: [
            // Tablo
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(
                      colors.surface,
                    ),
                    dataRowColor: MaterialStateProperty.resolveWith((states) {
                      if (states.contains(MaterialState.selected)) {
                        return colors.primary.withOpacity(0.1);
                      }
                      return null;
                    }),
                    columns: columns.map((col) {
                      return DataColumn(
                        label: Text(
                          col.label,
                          style: TextStyle(
                            color: colors.onSurface,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        onSort: col.sortable
                            ? (columnIndex, ascending) {
                                onSortChange?.call(SortEvent(
                                  column: col.name,
                                  direction: ascending ? 'asc' : 'desc',
                                ));
                              }
                            : null,
                      );
                    }).toList(),
                    rows: data.map((item) {
                      return DataRow(
                        onSelectChanged: onRowClick != null
                            ? (selected) {
                                if (selected == true) {
                                  onRowClick!(item);
                                }
                              }
                            : null,
                        cells: columns.map((col) {
                          return DataCell(
                            Text(
                              _getCellValue(item, col.name).toString(),
                              style: TextStyle(
                                fontSize: col.fontSize ?? 14,
                                color: colors.onSurface,
                              ),
                            ),
                          );
                        }).toList(),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),

            // Pagination
            if (totalRows > 0 && tableConfig?.showPagination != false) ...[
              Builder(
                builder: (context) {
                  // Calculate pagination values
                  final pageSize = tableConfig?.defaultPageSize ?? 25;
                  final totalPages = (totalRows / pageSize).ceil();
                  final currentPage = (tableConfig?.currentPage ?? 1);
                  final canGoPrevious = currentPage > 1;
                  final canGoNext = currentPage < totalPages;

                  return Container(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: canGoPrevious
                              ? () {
                                  onPageChange?.call(PaginationState(
                                    pageIndex: currentPage - 2, // 0-based
                                    pageSize: pageSize,
                                  ));
                                }
                              : null,
                          icon: Icon(
                            Icons.chevron_left_rounded,
                            color: canGoPrevious
                                ? colors.primary
                                : colors.onSurface.withOpacity(0.3),
                          ),
                        ),
                        Text(
                          'Sayfa $currentPage / $totalPages',
                          style: TextStyle(
                            color: colors.onSurface,
                          ),
                        ),
                        IconButton(
                          onPressed: canGoNext
                              ? () {
                                  onPageChange?.call(PaginationState(
                                    pageIndex: currentPage, // 0-based
                                    pageSize: pageSize,
                                  ));
                                }
                              : null,
                          icon: Icon(
                            Icons.chevron_right_rounded,
                            color: canGoNext
                                ? colors.primary
                                : colors.onSurface.withOpacity(0.3),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ],
        );
      },
    );
  }

  dynamic _getCellValue(T item, String columnName) {
    // JSON benzeri erişim için
    if (item is Map) {
      return item[columnName] ?? '';
    }

    // Model benzeri erişim için
    try {
      final dynamic value = (item as dynamic).toJson()[columnName];
      return value ?? '';
    } catch (e) {
      return '';
    }
  }
}

/// Column Definition Modeli
class ColumnDefinition {
  final String name;
  final String label;
  final bool visible;
  final bool sortable;
  final String type;
  final bool showTooltip;
  final double? fontSize;

  const ColumnDefinition({
    required this.name,
    required this.label,
    this.visible = true,
    this.sortable = false,
    this.type = 'string',
    this.showTooltip = false,
    this.fontSize,
  });
}

/// Sort Event Modeli
class SortEvent {
  final String column;
  final String direction;

  const SortEvent({
    required this.column,
    required this.direction,
  });
}

/// Pagination State Modeli
class PaginationState {
  final int pageIndex;
  final int pageSize;

  const PaginationState({
    required this.pageIndex,
    required this.pageSize,
  });
}

/// Table Configuration Modeli
class TableConfig {
  final bool showCheckbox;
  final bool showActions;
  final bool showPagination;
  final List<int> pageSizeOptions;
  final int defaultPageSize;
  final bool stickyHeader;
  final bool enableRowHover;
  final bool enableStriped;
  final String? rowHeight;
  final int? currentPage;
  final int? totalPages;

  const TableConfig({
    this.showCheckbox = false,
    this.showActions = true,
    this.showPagination = true,
    this.pageSizeOptions = const [25, 50, 75, 100],
    this.defaultPageSize = 25,
    this.stickyHeader = true,
    this.enableRowHover = true,
    this.enableStriped = false,
    this.rowHeight,
    this.currentPage,
    this.totalPages,
  });
}
