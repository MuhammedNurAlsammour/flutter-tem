import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../injection/injection.dart';
import '../storage/storage_service.dart';
import '../../contracts/enums/user_status.dart';

/// خدمة الترجمة الشاملة للتطبيق
/// تدعم العربية والإنجليزية مع إمكانية التبديل بينهما
class LocalizationService {
  static final LocalizationService _instance = LocalizationService._internal();
  factory LocalizationService() => _instance;
  LocalizationService._internal();

  final ValueNotifier<Language> _currentLanguage = ValueNotifier(Language.arabic);
  ValueNotifier<Language> get currentLanguage => _currentLanguage;

  static const String _languageKey = 'app_language';
  
  // ترجمات النصوص الثابتة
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
      
      // الرسائل
      'category_selected': 'تم اختيار الفئة - التفاصيل متاحة في لوحة التحكم',
      'service_selected': 'تم اختيار الخدمة',
      'banner_selected': 'تم اختيار الإعلان',
      'action_selected': 'تم اختيار',
      'view_all_services': 'عرض جميع الخدمات',
      'view_all_categories': 'عرض جميع الفئات',
      
      // التشخيص
      'diagnosing_permissions': 'جاري تشخيص الصلاحيات... تحقق من وحدة التحكم',
      'diagnosis_complete': 'انتهى التشخيص - تحقق من وحدة التحكم للنتائج',
      
      // التواريخ والأوقات
      'today': 'اليوم',
      'yesterday': 'أمس',
      'tomorrow': 'غداً',
      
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
      
      // الحالة
      'active': 'نشط',
      'inactive': 'غير نشط',
      'pending': 'في الانتظار',
      'suspended': 'موقوف',
      'deleted': 'محذوف',
      
      // الأخطاء الشائعة
      'network_error': 'خطأ في الشبكة',
      'server_error': 'خطأ في الخادم',
      'permission_denied': 'تم رفض الصلاحية',
      'data_not_found': 'البيانات غير موجودة',
      'invalid_data': 'بيانات غير صحيحة',
      'timeout_error': 'انتهت مهلة الاتصال',
      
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
    },
    'en': {
      // Home Page
      'home_category': 'Home',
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
      
      // Messages
      'category_selected': 'Category selected - Details available in dashboard',
      'service_selected': 'Service selected',
      'banner_selected': 'Banner selected',
      'action_selected': 'Selected',
      'view_all_services': 'View All Services',
      'view_all_categories': 'View All Categories',
      
      // Diagnostics
      'diagnosing_permissions': 'Diagnosing permissions... Check console',
      'diagnosis_complete': 'Diagnosis complete - Check console for results',
      
      // Dates and Times
      'today': 'Today',
      'yesterday': 'Yesterday',
      'tomorrow': 'Tomorrow',
      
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
      
      // Status
      'active': 'Active',
      'inactive': 'Inactive',
      'pending': 'Pending',
      'suspended': 'Suspended',
      'deleted': 'Deleted',
      
      // Common Errors
      'network_error': 'Network Error',
      'server_error': 'Server Error',
      'permission_denied': 'Permission Denied',
      'data_not_found': 'Data Not Found',
      'invalid_data': 'Invalid Data',
      'timeout_error': 'Connection Timeout',
      
      // API Categories - Translation for API categories
      'electronics': 'Electronics',
      'clothing': 'Clothing',
      'food': 'Food',
      'books': 'Books',
      'sports': 'Sports',
      'beauty': 'Beauty',
      'home': 'Home',
      'automotive': 'Automotive',
      'health': 'Health',
      'education': 'Education',
    },
  };

  // تهيئة خدمة الترجمة
  Future<void> initialize() async {
    final storageService = locate<StorageService>();
    final savedLanguage = await storageService.getString(_languageKey);

    if (savedLanguage != null) {
      final language = Language.fromCode(savedLanguage);
      await setLanguage(language);
    } else {
      // اللغة الافتراضية من التطبيق
      await setLanguage(Language.arabic);
    }
  }

  // تغيير اللغة
  Future<void> setLanguage(Language language) async {
    _currentLanguage.value = language;
    final storageService = locate<StorageService>();
    await storageService.setString(_languageKey, language.code);

    // تطبيق اتجاه النص
    _updateTextDirection(language);
  }

  // تبديل اللغة
  Future<void> toggleLanguage() async {
    final newLanguage = _currentLanguage.value == Language.arabic 
        ? Language.english 
        : Language.arabic;
    await setLanguage(newLanguage);
  }

  // تحديث اتجاه النص
  void _updateTextDirection(Language language) {
    if (language == Language.arabic) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);
    }
  }

  // الحصول على النص المترجم
  String translate(String key) {
    final currentLang = _currentLanguage.value.code;
    return _translations[currentLang]?[key] ?? key;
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
    // البحث عن الترجمة المطابقة
    final currentLang = _currentLanguage.value.code;
    final translations = _translations[currentLang];
    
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
  bool get isArabic => _currentLanguage.value == Language.arabic;
  bool get isEnglish => _currentLanguage.value == Language.english;

  // الحصول على اتجاه النص
  TextDirection get textDirection => isArabic ? TextDirection.rtl : TextDirection.ltr;

  // الحصول على اتجاه التخطيط
  TextDirection get layoutDirection => isArabic ? TextDirection.rtl : TextDirection.ltr;
}
