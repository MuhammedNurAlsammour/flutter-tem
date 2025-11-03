import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../injection/injection.dart';
import '../../localization/localization_service.dart';
import '../../theme/theme_helper.dart';
import '../../theme/theme_service.dart';

/// Bottom Navigation Bar - Modern design with rounded corners
/// Matches the design shown in the image with 4 icons
class AppNavigationBar extends StatelessWidget {
  final int currentIndex;

  const AppNavigationBar({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    // حل جذري: الاستماع المباشر لتغيير اللغة داخل الويدجت نفسه
    return ValueListenableBuilder<Locale>(
      valueListenable: locate<LocalizationService>().currentLocale,
      builder: (context, locale, _) {
        return ThemeConsumer(
          builder: (context, colors) {
            return Container(
              margin: const EdgeInsets.only(
                  top: 0, left: 16, right: 16, bottom: 16),
              decoration: BoxDecoration(
                color: colors.surface, // استخدام لون السطح من الثيم
                borderRadius: BorderRadius.circular(25), // Rounded corners
                boxShadow: [
                  BoxShadow(
                    color: colors.primary
                        .withOpacity(0.1), // استخدام لون أساسي مع شفافية
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Builder(builder: (context) {
                  final items = <Widget>[
                    _buildNavItem(
                      context: context,
                      colors: colors,
                      icon: Icons.person_outline,
                      label: 'الملف الشخصي',
                      index: 0,
                      isSelected: currentIndex == 0,
                    ),
                    _buildNavItem(
                      context: context,
                      colors: colors,
                      icon: Icons.card_giftcard_outlined,
                      label: 'الهدايا',
                      index: 1,
                      isSelected: currentIndex == 1,
                    ),
                    _buildNavItem(
                      context: context,
                      colors: colors,
                      icon: Icons.grid_view_outlined,
                      label: 'الفئات',
                      index: 2,
                      isSelected: currentIndex == 2,
                    ),
                    _buildNavItem(
                      context: context,
                      colors: colors,
                      icon: Icons.home_outlined,
                      label: 'الرئيسية',
                      index: 3,
                      isSelected: currentIndex == 3,
                    ),
                  ];

                  // تحديد الاتجاه بناءً على اللغة الحالية مباشرة
                  final isArabic = locale.languageCode == 'ar';
                  // حل فعال: استخدام Directionality widget لفرض الاتجاه
                  return Directionality(
                    textDirection:
                        isArabic ? TextDirection.ltr : TextDirection.rtl,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children:
                          items, // استخدام الترتيب الأصلي، Directionality ستتولى العكس
                    ),
                  );
                }),
              ),
            );
          },
        );
      },
    );
  }

  /// Build individual navigation item
  Widget _buildNavItem({
    required BuildContext context,
    required ThemeColors colors,
    required IconData icon,
    required String label,
    required int index,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _navigateToRoute(context, index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? colors.primary // استخدام اللون الأساسي للعنصر المحدد
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Icon(
          icon,
          color: isSelected
              ? colors.onPrimary // لون النص على اللون الأساسي
              : colors.onSurface, // لون النص على السطح للعناصر غير المحددة
          size: 24,
        ),
      ),
    );
  }

  /// Navigate to specific route based on index
  void _navigateToRoute(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go('/');
        break;
      case 1:
        context.go('/user-definitions');
        break;
      case 2:
        context.go('/categories-view');
        break;
      case 3:
        context.go('/home');
        break;
      default:
        context.go('/home');
    }
  }
}
