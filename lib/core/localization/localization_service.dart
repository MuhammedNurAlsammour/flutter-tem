import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../injection/injection.dart';
import '../storage/storage_service.dart';
import 'app_localizations.dart';

/// خدمة الترجمة المحسنة
/// تستخدم Flutter Localizations مع دعم RTL تلقائي
class LocalizationService {
  static final LocalizationService _instance = LocalizationService._internal();
  factory LocalizationService() => _instance;
  LocalizationService._internal();

  final ValueNotifier<Locale> _currentLocale =
      ValueNotifier(const Locale('ar', 'SA'));
  ValueNotifier<Locale> get currentLocale => _currentLocale;

  static const String _localeKey = 'app_locale';

  // تهيئة خدمة الترجمة
  Future<void> initialize() async {
    final storageService = locate<StorageService>();
    final savedLocale = await storageService.getString(_localeKey);

    if (savedLocale != null) {
      final parts = savedLocale.split('_');
      if (parts.length == 2) {
        final locale = Locale(parts[0], parts[1]);
        await setLocale(locale);
      } else {
        await setLocale(Locale(parts[0]));
      }
    } else {
      // اللغة الافتراضية
      await setLocale(const Locale('ar', 'SA'));
    }
  }

  // تغيير اللغة
  Future<void> setLocale(Locale locale) async {
    _currentLocale.value = locale;
    final storageService = locate<StorageService>();
    await storageService.setString(
        _localeKey, '${locale.languageCode}_${locale.countryCode}');

    // تطبيق اتجاه النص
    _updateTextDirection(locale);
  }

  // تبديل اللغة
  Future<void> toggleLanguage() async {
    final newLocale = _currentLocale.value.languageCode == 'ar'
        ? const Locale('en', 'US')
        : const Locale('ar', 'SA');
    await setLocale(newLocale);
  }

  // تحديث اتجاه النص
  void _updateTextDirection(Locale locale) {
    // تحديث اتجاه النص للنظام
    if (locale.languageCode == 'ar') {
      // العربية - RTL
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      // الإنجليزية - LTR
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  // الحصول على النص المترجم من Context
  static String translate(BuildContext context, String key) {
    return AppLocalizations.of(context).translate(key);
  }

  // الحصول على النص المترجم مع معاملات من Context
  static String translateWithParams(
      BuildContext context, String key, Map<String, String> params) {
    return AppLocalizations.of(context).translateWithParams(key, params);
  }

  // ترجمة البيانات القادمة من API من Context
  static String translateApiData(BuildContext context, String apiText) {
    return AppLocalizations.of(context).translateApiData(apiText);
  }

  // ترجمة قائمة من البيانات من Context
  static List<String> translateApiDataList(
      BuildContext context, List<String> apiTexts) {
    return AppLocalizations.of(context).translateApiDataList(apiTexts);
  }

  // ترجمة Map من البيانات من Context
  static Map<String, String> translateApiDataMap(
      BuildContext context, Map<String, String> apiData) {
    return AppLocalizations.of(context).translateApiDataMap(apiData);
  }

  // التحقق من اللغة الحالية
  bool get isArabic => _currentLocale.value.languageCode == 'ar';
  bool get isEnglish => _currentLocale.value.languageCode == 'en';

  // الحصول على اتجاه النص
  TextDirection get textDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  // الحصول على اتجاه التخطيط
  TextDirection get layoutDirection =>
      isArabic ? TextDirection.rtl : TextDirection.ltr;

  // الحصول على Locale الحالي
  Locale get currentLocaleValue => _currentLocale.value;
}
