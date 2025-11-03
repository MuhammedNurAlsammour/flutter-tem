import 'package:flutter/material.dart';

import '../injection/injection.dart';
import 'localization_service.dart';

/// Extension للترجمة السهلة
/// يجعل استخدام الترجمة أسهل في جميع أنحاء التطبيق
extension LocalizationExtension on BuildContext {
  /// ترجمة نص بسيط
  String tr(String key) {
    return LocalizationService.translate(this, key);
  }

  /// ترجمة نص مع معاملات
  String trWithParams(String key, Map<String, String> params) {
    return LocalizationService.translateWithParams(this, key, params);
  }

  /// ترجمة بيانات API
  String trApi(String apiText) {
    return LocalizationService.translateApiData(this, apiText);
  }

  /// ترجمة قائمة من بيانات API
  List<String> trApiList(List<String> apiTexts) {
    return LocalizationService.translateApiDataList(this, apiTexts);
  }

  /// ترجمة Map من بيانات API
  Map<String, String> trApiMap(Map<String, String> apiData) {
    return LocalizationService.translateApiDataMap(this, apiData);
  }

  /// التحقق من اللغة الحالية
  bool get isArabic => locate<LocalizationService>().isArabic;
  bool get isEnglish => locate<LocalizationService>().isEnglish;

  /// الحصول على اتجاه النص
  TextDirection get textDirection =>
      locate<LocalizationService>().textDirection;

  /// الحصول على اتجاه التخطيط
  TextDirection get layoutDirection =>
      locate<LocalizationService>().layoutDirection;
}

/// Extension للترجمة في String
extension StringLocalizationExtension on String {
  /// ترجمة نص مباشرة (يحتاج BuildContext)
  String tr(BuildContext context) {
    return LocalizationService.translate(context, this);
  }

  /// ترجمة نص مع معاملات مباشرة
  String trWithParams(BuildContext context, Map<String, String> params) {
    return LocalizationService.translateWithParams(context, this, params);
  }

  /// ترجمة بيانات API مباشرة
  String trApi(BuildContext context) {
    return LocalizationService.translateApiData(context, this);
  }
}
