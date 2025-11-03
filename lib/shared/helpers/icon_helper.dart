import 'package:flutter/material.dart';

/// Helper class for dynamic icon management
/// يدعم Material Icons, Cupertino Icons, والصور المخصصة
class IconHelper {
  // ==================== 🎨 Icon Resolution ====================

  /// تحويل اسم الأيقونة إلى Widget
  static Widget getIconWidget(
    String iconName, {
    double size = 24.0,
    Color? color,
    String? customImagePath,
  }) {
    // إذا كان هناك مسار صورة مخصص، استخدمه
    if (customImagePath != null && customImagePath.isNotEmpty) {
      return _buildImageIcon(customImagePath, size: size, color: color);
    }

    // محاولة الحصول على Material Icon
    final materialIcon = _getMaterialIcon(iconName);
    if (materialIcon != null) {
      return Icon(
        materialIcon,
        size: size,
        color: color,
      );
    }

    // محاولة الحصول على Cupertino Icon
    final cupertinoIcon = _getCupertinoIcon(iconName);
    if (cupertinoIcon != null) {
      return Icon(
        cupertinoIcon,
        size: size,
        color: color,
      );
    }

    // إذا لم توجد أيقونة، استخدم أيقونة افتراضية
    return Icon(
      Icons.category,
      size: size,
      color: color ?? Colors.grey,
    );
  }

  /// بناء أيقونة من صورة
  static Widget _buildImageIcon(
    String imagePath, {
    required double size,
    Color? color,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.asset(
          imagePath,
          width: size,
          height: size,
          fit: BoxFit.contain,
          color: color,
          colorBlendMode: color != null ? BlendMode.srcIn : null,
          errorBuilder: (context, error, stackTrace) {
            return Icon(
              Icons.category,
              size: size,
              color: color ?? Colors.grey,
            );
          },
        ),
      ),
    );
  }

  // ==================== 🎯 Material Icons ====================

  /// الحصول على Material Icon
  static IconData? _getMaterialIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      // الأيقونات الموجودة في البيانات
      case 'pets':
        return Icons.pets;
      case 'favorite':
        return Icons.favorite;
      case 'assignment':
        return Icons.assignment;
      case 'gavel':
        return Icons.gavel;
      case 'inventory_2':
        return Icons.inventory_2;
      case 'local_shipping':
        return Icons.local_shipping;
      case 'biotech':
        return Icons.biotech;
      case 'car_rental':
        return Icons.car_rental;
      case 'hotel':
        return Icons.hotel;
      case 'celebration':
        return Icons.celebration;
      case 'sports_esports':
        return Icons.sports_esports;

      // أيقونات إضافية شائعة
      case 'medical_services':
      case 'hospital':
        return Icons.medical_services;
      case 'restaurant':
      case 'food':
        return Icons.restaurant;
      case 'shopping_cart':
      case 'shop':
        return Icons.shopping_cart;
      case 'school':
      case 'education':
        return Icons.school;
      case 'work':
      case 'business':
        return Icons.work;
      case 'home':
        return Icons.home;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'fitness_center':
      case 'gym':
        return Icons.fitness_center;
      case 'spa':
        return Icons.spa;
      case 'local_pharmacy':
      case 'pharmacy':
        return Icons.local_pharmacy;
      case 'construction':
      case 'build':
        return Icons.construction;
      case 'electrical_services':
        return Icons.electrical_services;
      case 'plumbing':
        return Icons.plumbing;
      case 'cleaning_services':
        return Icons.cleaning_services;
      case 'design_services':
        return Icons.design_services;
      case 'computer':
        return Icons.computer;
      case 'phone':
        return Icons.phone;
      case 'camera_alt':
        return Icons.camera_alt;
      case 'music_note':
        return Icons.music_note;
      case 'book':
        return Icons.book;
      case 'sports':
        return Icons.sports;
      case 'directions_car':
        return Icons.directions_car;
      case 'flight':
        return Icons.flight;
      case 'train':
        return Icons.train;
      case 'directions_bus':
        return Icons.directions_bus;

      // أيقونات أخرى
      case 'account_balance':
        return Icons.account_balance;
      case 'explore':
        return Icons.explore;
      case 'flag':
        return Icons.flag;
      case 'format_paint':
        return Icons.format_paint;
      case 'content_cut':
        return Icons.content_cut;
      case 'solar_power':
        return Icons.solar_power;

      default:
        return null;
    }
  }

  // ==================== 🍎 Cupertino Icons ====================

  /// الحصول على Cupertino Icon (iOS style)
  static IconData? _getCupertinoIcon(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'heart':
        return Icons.favorite; // CupertinoIcons.heart
      case 'house':
        return Icons.home; // CupertinoIcons.house
      case 'car':
        return Icons.directions_car; // CupertinoIcons.car
      case 'airplane':
        return Icons.flight; // CupertinoIcons.airplane
      case 'phone_fill':
        return Icons.phone; // CupertinoIcons.phone_fill
      default:
        return null;
    }
  }

  // ==================== 🎨 Color Management ====================

  /// الحصول على لون مناسب للأيقونة
  static Color getIconColor(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'pets':
        return const Color(0xFF4CAF50); // أخضر
      case 'favorite':
        return const Color(0xFFE91E63); // وردي
      case 'assignment':
        return const Color(0xFF2196F3); // أزرق
      case 'gavel':
        return const Color(0xFF795548); // بني
      case 'inventory_2':
        return const Color(0xFF9C27B0); // بنفسجي
      case 'local_shipping':
        return const Color(0xFF607D8B); // رمادي مزرق
      case 'biotech':
        return const Color(0xFF00BCD4); // سماوي
      case 'car_rental':
        return const Color(0xFFFF5722); // برتقالي محمر
      case 'hotel':
        return const Color(0xFF3F51B5); // أزرق داكن
      case 'celebration':
        return const Color(0xFFFFEB3B); // أصفر
      case 'sports_esports':
        return const Color(0xFF9C27B0); // بنفسجي
      case 'medical_services':
        return const Color(0xFFF44336); // أحمر
      case 'restaurant':
        return const Color(0xFFFF9800); // برتقالي
      case 'shopping_cart':
        return const Color(0xFF4CAF50); // أخضر
      case 'school':
        return const Color(0xFF2196F3); // أزرق
      case 'work':
        return const Color(0xFF607D8B); // رمادي
      default:
        return const Color(0xFF757575); // رمادي افتراضي
    }
  }

  // ==================== 📁 Custom Images ====================

  /// مسارات الصور المخصصة للفئات
  static String? getCustomImagePath(String iconName) {
    switch (iconName.toLowerCase()) {
      case 'qareeb_logo':
        return 'assets/images/logoQareeb.png';
      case 'custom_pets':
        return 'assets/images/vector/pets_custom.png';
      // يمكن إضافة المزيد من الصور المخصصة هنا
      default:
        return null;
    }
  }

  // ==================== 🔧 Utility Methods ====================

  /// التحقق من وجود أيقونة
  static bool hasIcon(String iconName) {
    return _getMaterialIcon(iconName) != null ||
        _getCupertinoIcon(iconName) != null ||
        getCustomImagePath(iconName) != null;
  }

  /// الحصول على قائمة بجميع الأيقونات المتاحة
  static List<String> getAvailableIcons() {
    return [
      'pets', 'favorite', 'assignment', 'gavel', 'inventory_2',
      'local_shipping', 'biotech', 'car_rental', 'hotel',
      'celebration', 'sports_esports', 'medical_services',
      'restaurant', 'shopping_cart', 'school', 'work',
      'home', 'phone', 'computer', 'camera_alt',
      // يمكن إضافة المزيد...
    ];
  }
}
