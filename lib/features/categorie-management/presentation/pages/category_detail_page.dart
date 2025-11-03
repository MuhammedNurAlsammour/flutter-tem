import 'package:flutter/material.dart';

import '../../../../contracts/models/category_model.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/theme/theme_service.dart';

/// صفحة تفاصيل الفئة
class CategoryDetailPage extends StatelessWidget {
  final CategoryModel category;

  const CategoryDetailPage({
    super.key,
    required this.category,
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

        return AppLayout(
          title: category.name,
          child: _buildBody(colors, context),
        );
      },
    );
  }

  Widget _buildBody(ThemeColors colors, BuildContext context) {
    return Container(
      color: colors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // بطاقة الفئة الرئيسية
              _buildCategoryCard(colors),

              const SizedBox(height: 24),

              // معلومات الفئة
              _buildCategoryInfo(colors),

              const SizedBox(height: 24),

              // أزرار الإجراءات
              _buildActionButtons(colors, context),
            ],
          ),
        ),
      ),
    );
  }

  /// بطاقة الفئة الرئيسية
  Widget _buildCategoryCard(ThemeColors colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // أيقونة الفئة
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: category.iconColor.withOpacity(0.15),
            ),
            child: Icon(
              category.icon,
              size: 40,
              color: category.iconColor,
            ),
          ),

          const SizedBox(height: 16),

          // اسم الفئة
          Text(
            category.name,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          // وصف الفئة
          Text(
            category.description ?? 'لا يوجد وصف',
            style: TextStyle(
              fontSize: 14,
              color: colors.onSurface.withOpacity(0.7),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// معلومات الفئة
  Widget _buildCategoryInfo(ThemeColors colors) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.onSurface.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات الفئة',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),

          const SizedBox(height: 16),

          // معرف الفئة
          _buildInfoRow(
            colors,
            'معرف الفئة',
            category.id,
            Icons.fingerprint,
          ),

          const SizedBox(height: 12),

          // لون الأيقونة
          _buildInfoRow(
            colors,
            'لون الأيقونة',
            'Color(${category.iconColor.value})',
            Icons.palette,
          ),

          const SizedBox(height: 12),

          // حالة النشاط
          _buildInfoRow(
            colors,
            'الحالة',
            'نشطة',
            Icons.check_circle,
          ),
        ],
      ),
    );
  }

  /// صف معلومات
  Widget _buildInfoRow(
      ThemeColors colors, String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: colors.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: colors.onSurface.withOpacity(0.6),
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  color: colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// أزرار الإجراءات
  Widget _buildActionButtons(ThemeColors colors, BuildContext context) {
    return Column(
      children: [
        // زر عرض الخدمات
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: () {
              // TODO: تنقل إلى صفحة خدمات الفئة
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('عرض خدمات ${category.name}'),
                  backgroundColor: colors.primary,
                ),
              );
            },
            icon: const Icon(Icons.work_outline),
            label: const Text('عرض الخدمات'),
            style: ElevatedButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // زر مشاركة الفئة
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () {
              // TODO: مشاركة الفئة
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('مشاركة ${category.name}'),
                  backgroundColor: colors.primary,
                ),
              );
            },
            icon: const Icon(Icons.share_outlined),
            label: const Text('مشاركة الفئة'),
            style: OutlinedButton.styleFrom(
              foregroundColor: colors.primary,
              side: BorderSide(color: colors.primary),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
