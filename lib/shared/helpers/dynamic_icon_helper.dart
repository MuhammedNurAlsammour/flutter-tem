import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';

/// نظام أيقونات ديناميكي متطور يدعم Material Icons و Material Design Icons
class DynamicIconHelper {
  // ==================== 🎯 Main Icon Resolution Method ====================

  /// الحصول على الأيقونة من النص - يدعم جميع أنواع الأيقونات
  static IconData getIconFromString(String iconString) {
    final cleanIcon = iconString.toLowerCase().trim();

    // أولاً: جرب Material Design Icons (أكثر من 7000 أيقونة)
    final mdiIcon = _getMaterialDesignIcon(cleanIcon);
    if (mdiIcon != null) return mdiIcon;

    // ثانياً: جرب Material Icons العادية
    final materialIcon = _getMaterialIcon(cleanIcon);
    if (materialIcon != null) return materialIcon;

    // ثالثاً: جرب الأيقونات المخصصة
    final customIcon = _getCustomIcon(cleanIcon);
    if (customIcon != null) return customIcon;

    // افتراضي: أيقونة الفئة
    return Icons.category;
  }

  // ==================== 🎨 Material Design Icons (MDI) ====================

  /// Material Design Icons - أكثر من 7000 أيقونة
  static IconData? _getMaterialDesignIcon(String iconString) {
    switch (iconString) {
      // الحيوانات والطبيعة
      case 'pets':
      case 'pet':
      case 'animal':
        return MdiIcons.paw;
      case 'dog':
        return MdiIcons.dog;
      case 'cat':
        return MdiIcons.cat;
      case 'bird':
        return MdiIcons.bird;

      // الطب والصحة
      case 'medical':
      case 'medical_services':
      case 'hospital':
        return MdiIcons.hospital;
      case 'doctor':
        return MdiIcons.doctor;
      case 'pharmacy':
      case 'local_pharmacy':
        return MdiIcons.pill;
      case 'biotech':
      case 'lab':
      case 'laboratory':
        return MdiIcons.testTube;
      case 'dental':
      case 'dentistry':
        return MdiIcons.tooth;
      case 'heart':
      case 'healing':
        return MdiIcons.heart;
      case 'ambulance':
        return MdiIcons.ambulance;

      // القانون والعدالة
      case 'gavel':
      case 'law':
      case 'lawyer':
      case 'legal':
        return MdiIcons.gavel;
      case 'justice':
        return MdiIcons.scaleBalance;
      case 'court':
        return MdiIcons.bank;

      // النقل والمواصلات
      case 'car_rental':
      case 'car':
        return MdiIcons.car;
      case 'local_shipping':
      case 'shipping':
      case 'truck':
        return MdiIcons.truck;
      case 'bus':
      case 'directions_bus':
        return MdiIcons.bus;
      case 'train':
        return MdiIcons.train;
      case 'flight':
      case 'airplane':
        return MdiIcons.airplane;
      case 'taxi':
        return MdiIcons.taxi;
      case 'motorcycle':
        return MdiIcons.motorbike;

      // الفنادق والضيافة
      case 'hotel':
      case 'accommodation':
        return MdiIcons.bed;
      case 'restaurant':
      case 'food':
        return MdiIcons.silverwareForkKnife;
      case 'cafe':
      case 'coffee':
        return MdiIcons.coffee;

      // الترفيه والأحداث
      case 'celebration':
      case 'party':
      case 'wedding':
        return MdiIcons.cake;
      case 'sports_esports':
      case 'gaming':
      case 'games':
        return MdiIcons.gamepad;
      case 'music':
      case 'music_note':
        return MdiIcons.music;
      case 'movie':
      case 'cinema':
        return MdiIcons.movie;

      // التسوق والتجارة
      case 'shopping_cart':
      case 'shopping':
        return MdiIcons.cart;
      case 'store':
      case 'shop':
        return MdiIcons.store;
      case 'inventory_2':
      case 'inventory':
      case 'warehouse':
        return MdiIcons.warehouse;

      // التعليم والتدريب
      case 'school':
      case 'education':
        return MdiIcons.school;
      case 'university':
        return MdiIcons.schoolOutline;
      case 'book':
      case 'library':
        return MdiIcons.book;
      case 'training':
        return MdiIcons.school;

      // التكنولوجيا والخدمات
      case 'computer':
      case 'it':
        return MdiIcons.laptop;
      case 'phone':
      case 'mobile':
        return MdiIcons.phone;
      case 'camera_alt':
      case 'photography':
        return MdiIcons.camera;
      case 'design_services':
      case 'design':
        return MdiIcons.palette;

      // البناء والإنشاءات
      case 'construction':
      case 'build':
        return MdiIcons.hammer;
      case 'electrical_services':
      case 'electrical':
        return MdiIcons.flash;
      case 'plumbing':
        return MdiIcons.pipe;
      case 'cleaning_services':
      case 'cleaning':
        return MdiIcons.broom;

      // الأعمال والمكاتب
      case 'business':
      case 'office':
        return MdiIcons.briefcase;
      case 'work':
      case 'job':
        return MdiIcons.briefcase;
      case 'assignment':
      case 'document':
        return MdiIcons.fileDocument;
      case 'accounting':
        return MdiIcons.calculator;

      // الخدمات المالية
      case 'bank':
      case 'banking':
        return MdiIcons.bank;
      case 'money':
      case 'finance':
        return MdiIcons.cash;
      case 'insurance':
        return MdiIcons.shield;

      // الخدمات الاجتماعية
      case 'favorite':
      case 'charity':
      case 'volunteer':
        return MdiIcons.heart;
      case 'community':
        return MdiIcons.accountGroup;
      case 'help':
        return MdiIcons.helpCircle;

      // الرياضة واللياقة
      case 'fitness_center':
      case 'gym':
        return MdiIcons.dumbbell;
      case 'sports':
        return MdiIcons.soccer;
      case 'swimming':
        return MdiIcons.swim;
      case 'spa':
        return MdiIcons.spa;

      // الخدمات المالية والتجارية
      case 'currency_exchange':
        return MdiIcons.currencyUsd;
      case 'diamond':
        return MdiIcons.diamond;

      // التعليم والكتب
      case 'menu_book':
      case 'auto_stories':
        return MdiIcons.bookOpen;

      // السكن والعقارات
      case 'apartment':
        return MdiIcons.home;

      // الجمال والعناية
      case 'face_retouching_natural':
        return MdiIcons.faceWoman;
      case 'hot_tub':
        return MdiIcons.hotTub;

      // الطعام والمشروبات
      case 'local_cafe':
        return MdiIcons.coffee;
      case 'set_meal':
        return MdiIcons.foodForkDrink;
      case 'cake':
        return MdiIcons.cake;
      case 'cookie':
        return MdiIcons.cookie;

      // الرياضة المتخصصة
      case 'sports_soccer':
        return MdiIcons.soccer;

      // السفر والنقل المتخصص
      case 'luggage':
        return MdiIcons.bagSuitcase;
      case 'local_taxi':
        return MdiIcons.taxi;
      case 'forklift':
        return MdiIcons.forklift;

      // الخدمات المتخصصة
      case 'test':
        return MdiIcons.testTube;
      case 'local_florist':
        return MdiIcons.flower;
      case 'dry_cleaning':
        return MdiIcons.tshirtCrew;
      case 'checkroom':
        return MdiIcons.hanger;

      // التكنولوجيا المتقدمة
      case 'smartphone':
        return MdiIcons.cellphone;
      case 'devices':
        return MdiIcons.devices;
      case 'terminal':
        return MdiIcons.console;
      case 'print':
        return MdiIcons.printer;

      // الخدمات المنزلية والمرافق
      case 'water_drop':
        return MdiIcons.water;
      case 'cable':
        return MdiIcons.ethernet;
      case 'water_heater':
        return MdiIcons.waterBoiler;
      case 'ac_unit':
        return MdiIcons.airConditioner;

      // التصميم والديكور
      case 'chair':
        return MdiIcons.sofa;
      case 'curtains':
        return MdiIcons.curtains;
      case 'texture':
        return MdiIcons.texture;

      // خدمات السيارات
      case 'local_car_wash':
        return MdiIcons.carWash;

      // البناء والحرف المتخصصة
      case 'handyman':
        return MdiIcons.hammer;
      case 'carpenter':
        return MdiIcons.handSaw;

      // أخرى
      case 'home':
        return MdiIcons.home;
      case 'location':
      case 'place':
        return MdiIcons.mapMarker;
      case 'time':
      case 'clock':
        return MdiIcons.clock;
      case 'calendar':
        return MdiIcons.calendar;

      default:
        return null;
    }
  }

  // ==================== 🎯 Material Icons العادية ====================

  /// Material Icons العادية من Flutter
  static IconData? _getMaterialIcon(String iconString) {
    switch (iconString) {
      case 'category':
        return Icons.category;
      case 'explore':
        return Icons.explore;
      case 'flag':
        return Icons.flag;
      case 'solar_power':
        return Icons.solar_power;
      case 'account_balance':
        return Icons.account_balance;
      case 'format_paint':
        return Icons.format_paint;
      case 'content_cut':
        return Icons.content_cut;
      default:
        return null;
    }
  }

  // ==================== 🎨 Custom Icons ====================

  /// أيقونات مخصصة للمشروع
  static IconData? _getCustomIcon(String iconString) {
    switch (iconString) {
      case 'qareeb':
        return Icons.business;
      case 'syria':
        return Icons.flag;
      case 'turkey':
        return Icons.flag_outlined;
      default:
        return null;
    }
  }

  // ==================== 🌈 Color Helper ====================

  /// الحصول على لون مناسب للأيقونة
  static Color getIconColor(String iconString) {
    final cleanIcon = iconString.toLowerCase().trim();

    switch (cleanIcon) {
      // ألوان الطب والصحة
      case 'medical':
      case 'medical_services':
      case 'hospital':
      case 'doctor':
      case 'pharmacy':
      case 'biotech':
        return const Color(0xFF4CAF50); // أخضر طبي

      // ألوان القانون
      case 'gavel':
      case 'law':
      case 'lawyer':
        return const Color(0xFF795548); // بني

      // ألوان النقل
      case 'car_rental':
      case 'local_shipping':
      case 'flight':
        return const Color(0xFF2196F3); // أزرق

      // ألوان الطعام والضيافة
      case 'hotel':
      case 'restaurant':
        return const Color(0xFFFF9800); // برتقالي

      // ألوان الترفيه
      case 'celebration':
      case 'sports_esports':
      case 'music':
        return const Color(0xFFE91E63); // وردي

      // ألوان التسوق
      case 'shopping_cart':
      case 'inventory_2':
        return const Color(0xFF9C27B0); // بنفسجي

      // ألوان التعليم
      case 'school':
      case 'book':
        return const Color(0xFF3F51B5); // أزرق داكن

      // ألوان التكنولوجيا
      case 'computer':
      case 'phone':
        return const Color(0xFF607D8B); // رمادي مزرق

      // ألوان البناء
      case 'construction':
      case 'electrical_services':
        return const Color(0xFFFF5722); // برتقالي محمر

      // ألوان الأعمال
      case 'business':
        return const Color(0xFF3F51B5); // أزرق داكن احترافي
      case 'work':
        return const Color(0xFF607D8B); // أزرق رمادي للعمل

      // ألوان الخيرية
      case 'favorite':
        return const Color(0xFFE91E63); // وردي جميل للقلب
      case 'charity':
        return const Color(0xFF4CAF50); // أخضر للخير

      // ألوان الحيوانات
      case 'pets':
      case 'pet':
        return const Color(0xFF8BC34A); // أخضر فاتح جميل

      // ألوان الخدمات المالية
      case 'currency_exchange':
        return const Color(0xFF4CAF50); // أخضر مالي
      case 'diamond':
        return const Color(0xFF9C27B0); // بنفسجي فاخر

      // ألوان التعليم والكتب
      case 'menu_book':
      case 'auto_stories':
        return const Color(0xFF3F51B5); // أزرق تعليمي

      // ألوان السكن
      case 'apartment':
        return const Color(0xFF795548); // بني للعقارات

      // ألوان الجمال والعناية
      case 'face_retouching_natural':
        return const Color(0xFFE91E63); // وردي جمالي
      case 'hot_tub':
        return const Color(0xFF00BCD4); // أزرق فاتح للجاكوزي
      case 'spa':
        return const Color(0xFF4CAF50); // أخضر للاسترخاء

      // ألوان الطعام المتخصص
      case 'local_cafe':
        return const Color(0xFF795548); // بني قهوة
      case 'set_meal':
        return const Color(0xFFFF9800); // برتقالي طعام
      case 'cake':
        return const Color(0xFFE91E63); // وردي للكعك
      case 'cookie':
        return const Color(0xFF8BC34A); // أخضر فاتح للحلويات

      // ألوان الرياضة المتخصصة
      case 'sports_soccer':
        return const Color(0xFF4CAF50); // أخضر كرة قدم

      // ألوان النقل المتخصص
      case 'luggage':
        return const Color(0xFF2196F3); // أزرق للسفر
      case 'local_taxi':
        return const Color(0xFFFFC107); // أصفر تاكسي
      case 'forklift':
        return const Color(0xFFFF9800); // برتقالي صناعي

      // ألوان الخدمات المتخصصة
      case 'test':
        return const Color(0xFF4CAF50); // أخضر طبي
      case 'local_florist':
        return const Color(0xFFE91E63); // وردي زهور
      case 'dry_cleaning':
        return const Color(0xFF00BCD4); // أزرق للتنظيف
      case 'checkroom':
        return const Color(0xFF9C27B0); // بنفسجي خدمات

      // ألوان التكنولوجيا المتقدمة
      case 'smartphone':
        return const Color(0xFF2196F3); // أزرق جذاب للهواتف
      case 'devices':
        return const Color(0xFF3F51B5); // أزرق داكن للأجهزة
      case 'terminal':
        return const Color(0xFF4CAF50); // أخضر للتقنية
      case 'print':
        return const Color(0xFF9C27B0); // بنفسجي للطباعة

      // ألوان الخدمات المنزلية
      case 'water_drop':
        return const Color(0xFF00BCD4); // أزرق فاتح جميل للمياه
      case 'cable':
        return const Color(0xFF9C27B0); // بنفسجي للكابلات
      case 'water_heater':
        return const Color(0xFFFF5722); // برتقالي محمر للتدفئة
      case 'ac_unit':
        return const Color(0xFF00BCD4); // أزرق فاتح للتكييف

      // ألوان التصميم والديكور
      case 'chair':
        return const Color(0xFF795548); // بني للكراسي
      case 'curtains':
        return const Color(0xFF9C27B0); // بنفسجي للستائر
      case 'texture':
        return const Color(0xFF607D8B); // أزرق رمادي للمواد

      // ألوان خدمات السيارات
      case 'local_car_wash':
        return const Color(0xFF00BCD4); // أزرق فاتح للغسيل

      // ألوان الحرف المتخصصة
      case 'handyman':
        return const Color(0xFFFF9800); // برتقالي للصيانة
      case 'carpenter':
        return const Color(0xFF795548); // بني للنجارة

      default:
        return const Color(0xFF2196F3); // أزرق بدلاً من رمادي
    }
  }

  // ==================== 📝 Helper Methods ====================

  /// التحقق من وجود أيقونة للنص المعطى
  static bool hasIcon(String iconString) {
    return getIconFromString(iconString) != Icons.category;
  }

  /// الحصول على قائمة بجميع الأيقونات المتاحة
  static List<String> getAvailableIcons() {
    return [
      // الأيقونات الأساسية
      'pets', 'medical', 'gavel', 'car_rental', 'local_shipping',
      'hotel', 'celebration', 'sports_esports', 'shopping_cart',
      'inventory_2', 'school', 'computer', 'construction', 'business',
      'favorite', 'restaurant', 'pharmacy', 'biotech', 'lawyer',
      'flight', 'music', 'book', 'phone', 'electrical_services',
      'work', 'charity', 'fitness_center', 'spa', 'home',

      // الأيقونات الجديدة المضافة
      'local_pharmacy', 'currency_exchange', 'menu_book', 'apartment',
      'medical_services', 'dentistry', 'healing', 'sports_soccer',
      'luggage', 'local_taxi', 'test', 'local_florist',
      'face_retouching_natural', 'hot_tub', 'local_cafe', 'set_meal',
      'cake', 'cookie', 'auto_stories', 'dry_cleaning', 'checkroom',
      'diamond', 'smartphone', 'devices', 'water_drop', 'cable',
      'water_heater', 'ac_unit', 'design_services', 'chair',
      'curtains', 'texture', 'local_car_wash', 'build', 'warehouse',
      'format_paint', 'handyman', 'carpenter', 'solar_power',
      'terminal', 'print', 'photo_camera', 'assignment',
      'explore', 'forklift'
    ];
  }

  /// إنشاء Widget للأيقونة مع الإعدادات المناسبة
  static Widget buildIcon(
    String iconString, {
    double size = 24.0,
    Color? color,
    String? semanticLabel,
  }) {
    final iconData = getIconFromString(iconString);
    final iconColor = color ?? getIconColor(iconString);

    return Icon(
      iconData,
      size: size,
      color: iconColor,
      semanticLabel: semanticLabel ?? iconString,
    );
  }
}
