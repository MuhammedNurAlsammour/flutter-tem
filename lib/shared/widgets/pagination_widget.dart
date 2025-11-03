import 'package:flutter/material.dart';

// مكون منفصل للترقيم قابل لإعادة الاستخدام
class PaginationWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final Function(int) onPageChanged;
  final String itemName; // للإعداد العام مثل "kullanıcı"

  const PaginationWidget({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.onPageChanged,
    this.itemName = 'öğe',
  });

  @override
  Widget build(BuildContext context) {
    if (totalPages <= 1) {
      return const SizedBox.shrink(); // إخفاء المكون إذا كانت الصفحات قليلة
    }

    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildTotalInfo(),
          _buildPaginationControls(context),
        ],
      ),
    );
  }

  Widget _buildTotalInfo() {
    return Text('Toplam: $totalItems $itemName');
  }

  Widget _buildPaginationControls(BuildContext context) {
    return Row(
      children: [
        // زر السابق
        IconButton(
          onPressed: currentPage > 1 ? () => onPageChanged(currentPage - 1) : null,
          icon: const Icon(Icons.chevron_left),
          tooltip: 'Önceki sayfa',
        ),
        
        // أرقام الصفحات
        ..._buildPageNumbers(context),
        
        // زر التالي
        IconButton(
          onPressed: currentPage < totalPages ? () => onPageChanged(currentPage + 1) : null,
          icon: const Icon(Icons.chevron_right),
          tooltip: 'Sonraki sayfa',
        ),
      ],
    );
  }

  List<Widget> _buildPageNumbers(BuildContext context) {
    List<Widget> pageNumbers = [];
    
    // حساب نطاق الصفحات للعرض
    int start, end;
    const int maxVisiblePages = 5;
    
    if (totalPages <= maxVisiblePages) {
      start = 1;
      end = totalPages;
    } else {
      start = (currentPage - (maxVisiblePages ~/ 2)).clamp(1, totalPages - maxVisiblePages + 1);
      end = start + maxVisiblePages - 1;
    }
    
    // إضافة الصفحة الأولى ونقاط إذا لزم الأمر
    if (start > 1) {
      pageNumbers.add(_buildPageButton(context, 1));
      if (start > 2) {
        pageNumbers.add(_buildEllipsis());
      }
    }
    
    // إضافة الصفحات في النطاق
    for (int i = start; i <= end; i++) {
      pageNumbers.add(_buildPageButton(context, i));
    }
    
    // إضافة نقاط والصفحة الأخيرة إذا لزم الأمر
    if (end < totalPages) {
      if (end < totalPages - 1) {
        pageNumbers.add(_buildEllipsis());
      }
      pageNumbers.add(_buildPageButton(context, totalPages));
    }
    
    return pageNumbers;
  }

  Widget _buildPageButton(BuildContext context, int pageNumber) {
    final isCurrentPage = pageNumber == currentPage;
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: ElevatedButton(
        onPressed: isCurrentPage ? null : () => onPageChanged(pageNumber),
        style: ElevatedButton.styleFrom(
          backgroundColor: isCurrentPage 
              ? Theme.of(context).primaryColor 
              : null,
          foregroundColor: isCurrentPage 
              ? Colors.white 
              : null,
          minimumSize: const Size(40, 40),
          padding: const EdgeInsets.all(8),
        ),
        child: Text('$pageNumber'),
      ),
    );
  }

  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4),
      child: Text('...', style: TextStyle(fontSize: 16)),
    );
  }
} 