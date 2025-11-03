import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// نظام الترجمة المحسن للتطبيق
/// يدعم العربية والإنجليزية مع RTL تلقائي
class AppLocalizations {
  static const List<Locale> supportedLocales = [
    Locale('ar', 'SA'), // العربية - السعودية
    Locale('en', 'US'), // الإنجليزية - أمريكا
  ];

  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = [
    AppLocalizationsDelegate(),
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  // النصوص المترجمة
  static const Map<String, Map<String, String>> _translations = {
    'ar': {
      // الصفحة الرئيسية
      'home': 'الرئيسية',
      'categories': 'الفئات',
      'services': 'الخدمات',
      'quick_actions': 'الإجراءات السريعة',
      'banners': 'إعلانات ممولة',
      'view_all': 'الكل',

      // الخدمات
      'job_seekers': 'باحثون عن عمل',
      'job_opportunities': 'فرص العمل',
      'prayer_times': 'مواقيت الصلاة',
      'exchange_rate': 'سعر الصرف',
      'weather': 'الطقس',
      'storage_debug': 'Storage Debug',
      'permissions_debug': 'Permissions Debug',

      // الإجراءات السريعة
      'local_events': 'الفعاليات المحلية',
      'emergency_contacts': 'جهات الطوارئ',
      'transportation': 'النقل',
      'delivery': 'التوصيل',

      // الحالات
      'loading': 'جاري التحميل...',
      'error': 'خطأ',
      'retry': 'إعادة المحاولة',
      'no_data': 'لا توجد بيانات',
      'no_categories': 'لا توجد فئات',
      'no_services': 'لا توجد خدمات',
      'no_banners': 'لا توجد إعلانات',

      // الرسائل
      'category_selected': 'تم اختيار الفئة - التفاصيل متاحة في لوحة التحكم',
      'service_selected': 'تم اختيار الخدمة',
      'banner_selected': 'تم اختيار الإعلان',
      'action_selected': 'تم اختيار',
      'view_all_services': 'عرض جميع الخدمات',
      'view_all_categories': 'عرض جميع الفئات',
      'view_all_actions': 'عرض جميع الإجراءات',

      // التشخيص
      'diagnosing_permissions': 'جاري تشخيص الصلاحيات... تحقق من وحدة التحكم',
      'diagnosis_complete': 'انتهى التشخيص - تحقق من وحدة التحكم للنتائج',

      // الأزرار
      'save': 'حفظ',
      'cancel': 'إلغاء',
      'delete': 'حذف',
      'edit': 'تعديل',
      'add': 'إضافة',
      'search': 'بحث',
      'filter': 'تصفية',
      'sort': 'ترتيب',
      'refresh': 'تحديث',
      'back': 'رجوع',
      'next': 'التالي',
      'previous': 'السابق',
      'done': 'تم',
      'close': 'إغلاق',
      'ok': 'موافق',
      'yes': 'نعم',
      'no': 'لا',
      'confirm': 'تأكيد',
      'continue': 'متابعة',
      'finish': 'إنهاء',
      'start': 'بدء',
      'stop': 'إيقاف',
      'pause': 'إيقاف مؤقت',
      'resume': 'استئناف',

      // الحالة
      'active': 'نشط',
      'inactive': 'غير نشط',
      'pending': 'في الانتظار',
      'suspended': 'موقوف',
      'deleted': 'محذوف',
      'enabled': 'مفعل',
      'disabled': 'معطل',
      'available': 'متاح',
      'unavailable': 'غير متاح',
      'online': 'متصل',
      'offline': 'غير متصل',

      // الأخطاء الشائعة
      'network_error': 'خطأ في الشبكة',
      'server_error': 'خطأ في الخادم',
      'permission_denied': 'تم رفض الصلاحية',
      'data_not_found': 'البيانات غير موجودة',
      'invalid_data': 'بيانات غير صحيحة',
      'timeout_error': 'انتهت مهلة الاتصال',
      'connection_error': 'خطأ في الاتصال',
      'authentication_error': 'خطأ في المصادقة',
      'authorization_error': 'خطأ في التفويض',
      'validation_error': 'خطأ في التحقق',
      'unknown_error': 'خطأ غير معروف',

      // API Categories - ترجمة الفئات القادمة من API
      'electronics': 'إلكترونيات',
      'clothing': 'ملابس',
      'food': 'طعام',
      'books': 'كتب',
      'sports': 'رياضة',
      'beauty': 'جمال',
      'home_category': 'منزل',
      'automotive': 'سيارات',
      'health': 'صحة',
      'education': 'تعليم',
      'technology': 'تكنولوجيا',
      'fashion': 'أزياء',
      'furniture': 'أثاث',
      'jewelry': 'مجوهرات',
      'toys': 'ألعاب',
      'garden': 'حديقة',
      'office': 'مكتب',
      'travel': 'سفر',
      'entertainment': 'ترفيه',
      'music': 'موسيقى',
      'art': 'فن',
      'photography': 'تصوير',
      'fitness': 'لياقة بدنية',
      'cooking': 'طبخ',
      'baby': 'أطفال',
      'pets': 'حيوانات أليفة',
      'tools': 'أدوات',
      'machinery': 'آلات',
      'construction': 'بناء',
      'agriculture': 'زراعة',
      'medical': 'طبي',
      'pharmaceutical': 'صيدلاني',
      'chemical': 'كيميائي',
      'textile': 'نسيج',
      'leather': 'جلد',
      'wood': 'خشب',
      'metal': 'معدن',
      'plastic': 'بلاستيك',
      'glass': 'زجاج',
      'ceramic': 'سيراميك',
      'paper': 'ورق',
      'rubber': 'مطاط',
      'fabric': 'قماش',
    },
    'en': {
      // Home Page
      'home': 'Home',
      'categories': 'Categories',
      'services': 'Services',
      'quick_actions': 'Quick Actions',
      'banners': 'Sponsored Ads',
      'view_all': 'View All',

      // Services
      'job_seekers': 'Job Seekers',
      'job_opportunities': 'Job Opportunities',
      'prayer_times': 'Prayer Times',
      'exchange_rate': 'Exchange Rate',
      'weather': 'Weather',
      'storage_debug': 'Storage Debug',
      'permissions_debug': 'Permissions Debug',

      // Quick Actions
      'local_events': 'Local Events',
      'emergency_contacts': 'Emergency Contacts',
      'transportation': 'Transportation',
      'delivery': 'Delivery',

      // States
      'loading': 'Loading...',
      'error': 'Error',
      'retry': 'Retry',
      'no_data': 'No Data',
      'no_categories': 'No Categories',
      'no_services': 'No Services',
      'no_banners': 'No Banners',

      // Messages
      'category_selected': 'Category selected - Details available in dashboard',
      'service_selected': 'Service selected',
      'banner_selected': 'Banner selected',
      'action_selected': 'Selected',
      'view_all_services': 'View All Services',
      'view_all_categories': 'View All Categories',
      'view_all_actions': 'View All Actions',

      // Diagnostics
      'diagnosing_permissions': 'Diagnosing permissions... Check console',
      'diagnosis_complete': 'Diagnosis complete - Check console for results',

      // Buttons
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'add': 'Add',
      'search': 'Search',
      'filter': 'Filter',
      'sort': 'Sort',
      'refresh': 'Refresh',
      'back': 'Back',
      'next': 'Next',
      'previous': 'Previous',
      'done': 'Done',
      'close': 'Close',
      'ok': 'OK',
      'yes': 'Yes',
      'no': 'No',
      'confirm': 'Confirm',
      'continue': 'Continue',
      'finish': 'Finish',
      'start': 'Start',
      'stop': 'Stop',
      'pause': 'Pause',
      'resume': 'Resume',

      // Status
      'active': 'Active',
      'inactive': 'Inactive',
      'pending': 'Pending',
      'suspended': 'Suspended',
      'deleted': 'Deleted',
      'enabled': 'Enabled',
      'disabled': 'Disabled',
      'available': 'Available',
      'unavailable': 'Unavailable',
      'online': 'Online',
      'offline': 'Offline',

      // Common Errors
      'network_error': 'Network Error',
      'server_error': 'Server Error',
      'permission_denied': 'Permission Denied',
      'data_not_found': 'Data Not Found',
      'invalid_data': 'Invalid Data',
      'timeout_error': 'Connection Timeout',
      'connection_error': 'Connection Error',
      'authentication_error': 'Authentication Error',
      'authorization_error': 'Authorization Error',
      'validation_error': 'Validation Error',
      'unknown_error': 'Unknown Error',

      // API Categories - Translation for API categories
      'electronics': 'Electronics',
      'clothing': 'Clothing',
      'food': 'Food',
      'books': 'Books',
      'sports': 'Sports',
      'beauty': 'Beauty',
      'home_category': 'Home',
      'automotive': 'Automotive',
      'health': 'Health',
      'education': 'Education',
      'technology': 'Technology',
      'fashion': 'Fashion',
      'furniture': 'Furniture',
      'jewelry': 'Jewelry',
      'toys': 'Toys',
      'garden': 'Garden',
      'office': 'Office',
      'travel': 'Travel',
      'entertainment': 'Entertainment',
      'music': 'Music',
      'art': 'Art',
      'photography': 'Photography',
      'fitness': 'Fitness',
      'cooking': 'Cooking',
      'baby': 'Baby',
      'pets': 'Pets',
      'tools': 'Tools',
      'machinery': 'Machinery',
      'construction': 'Construction',
      'agriculture': 'Agriculture',
      'medical': 'Medical',
      'pharmaceutical': 'Pharmaceutical',
      'chemical': 'Chemical',
      'textile': 'Textile',
      'leather': 'Leather',
      'wood': 'Wood',
      'metal': 'Metal',
      'plastic': 'Plastic',
      'glass': 'Glass',
      'ceramic': 'Ceramic',
      'paper': 'Paper',
      'rubber': 'Rubber',
      'fabric': 'Fabric',
    },
  };

  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  // الحصول على النص المترجم
  String translate(String key) {
    final languageCode = locale.languageCode;
    return _translations[languageCode]?[key] ?? key;
  }

  // الحصول على النص المترجم مع معاملات
  String translateWithParams(String key, Map<String, String> params) {
    String text = translate(key);
    params.forEach((key, value) {
      text = text.replaceAll('{$key}', value);
    });
    return text;
  }

  // ترجمة البيانات القادمة من API
  String translateApiData(String apiText) {
    final languageCode = locale.languageCode;
    final translations = _translations[languageCode];

    if (translations != null) {
      // البحث عن الترجمة المطابقة
      for (final entry in translations.entries) {
        if (entry.value.toLowerCase() == apiText.toLowerCase()) {
          return entry.value;
        }
      }
    }

    // إذا لم توجد ترجمة، إرجاع النص الأصلي
    return apiText;
  }

  // ترجمة قائمة من البيانات
  List<String> translateApiDataList(List<String> apiTexts) {
    return apiTexts.map((text) => translateApiData(text)).toList();
  }

  // ترجمة Map من البيانات
  Map<String, String> translateApiDataMap(Map<String, String> apiData) {
    final translatedData = <String, String>{};
    apiData.forEach((key, value) {
      translatedData[key] = translateApiData(value);
    });
    return translatedData;
  }

  // التحقق من اللغة الحالية
  bool get isArabic => locale.languageCode == 'ar';
  bool get isEnglish => locale.languageCode == 'en';

  // الحصول على اتجاه النص
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  // الحصول على اتجاه التخطيط
  TextDirection get layoutDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;
}

/// AppLocalizationsDelegate للتعامل مع الترجمة
class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return AppLocalizations.supportedLocales.any((supportedLocale) =>
        supportedLocale.languageCode == locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
