import 'package:flutter/material.dart';

import '../../common/constants/app_constants.dart';

class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;
  final void Function(int page) onPageChanged;
  final bool isLoading;

  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    this.itemsPerPage = AppConstants.defaultPageSize,
    required this.onPageChanged,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Page info
          Text(
            'صفحة $currentPage من $totalPages ($totalItems عنصر)',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),

          // Pagination controls
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // First page
              IconButton(
                onPressed: currentPage > 1 && !isLoading
                    ? () => onPageChanged(1)
                    : null,
                icon: const Icon(Icons.first_page),
                tooltip: 'الصفحة الأولى',
              ),

              // Previous page
              IconButton(
                onPressed: currentPage > 1 && !isLoading
                    ? () => onPageChanged(currentPage - 1)
                    : null,
                icon: const Icon(Icons.chevron_left),
                tooltip: 'الصفحة السابقة',
              ),

              // Page numbers
              ..._buildPageNumbers(context),

              // Next page
              IconButton(
                onPressed: currentPage < totalPages && !isLoading
                    ? () => onPageChanged(currentPage + 1)
                    : null,
                icon: const Icon(Icons.chevron_right),
                tooltip: 'الصفحة التالية',
              ),

              // Last page
              IconButton(
                onPressed: currentPage < totalPages && !isLoading
                    ? () => onPageChanged(totalPages)
                    : null,
                icon: const Icon(Icons.last_page),
                tooltip: 'الصفحة الأخيرة',
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<Widget> _buildPageNumbers(BuildContext context) {
    List<Widget> pages = [];
    int start = (currentPage - 2).clamp(1, totalPages);
    int end = (currentPage + 2).clamp(1, totalPages);

    // Add first page if not in range
    if (start > 1) {
      pages.add(_buildPageButton(1, context));
      if (start > 2) {
        pages.add(const Text('...'));
      }
    }

    // Add pages in range
    for (int i = start; i <= end; i++) {
      pages.add(_buildPageButton(i, context));
    }

    // Add last page if not in range
    if (end < totalPages) {
      if (end < totalPages - 1) {
        pages.add(const Text('...'));
      }
      pages.add(_buildPageButton(totalPages, context));
    }

    return pages;
  }

  Widget _buildPageButton(int page, BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      child: TextButton(
        onPressed: page != currentPage && !isLoading
            ? () => onPageChanged(page)
            : null,
        style: TextButton.styleFrom(
          backgroundColor:
              page == currentPage ? Theme.of(context).primaryColor : null,
          foregroundColor: page == currentPage ? Colors.white : null,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          minimumSize: const Size(40, 40),
        ),
        child: Text('$page'),
      ),
    );
  }
}

class SimplePaginationWidget extends StatelessWidget {
  final int currentPage;
  final bool hasNextPage;
  final void Function() onNextPage;
  final void Function() onPreviousPage;
  final bool isLoading;

  const SimplePaginationWidget({
    super.key,
    required this.currentPage,
    required this.hasNextPage,
    required this.onNextPage,
    required this.onPreviousPage,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ElevatedButton.icon(
            onPressed: currentPage > 1 && !isLoading ? onPreviousPage : null,
            icon: const Icon(Icons.chevron_left),
            label: const Text('السابق'),
          ),
          Text(
            'صفحة $currentPage',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          ElevatedButton.icon(
            onPressed: hasNextPage && !isLoading ? onNextPage : null,
            icon: const Icon(Icons.chevron_right),
            label: const Text('التالي'),
          ),
        ],
      ),
    );
  }
}
