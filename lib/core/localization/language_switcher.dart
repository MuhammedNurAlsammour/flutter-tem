import 'package:flutter/material.dart';

import '../injection/injection.dart';
import 'localization_service.dart';

/// Widget لتبديل اللغة
/// يوفر واجهة سهلة لتبديل بين العربية والإنجليزية
class LanguageSwitcher extends StatefulWidget {
  final Widget? child;
  final bool showAsButton;
  final bool showIcon;
  final Color? backgroundColor;
  final Color? textColor;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;

  const LanguageSwitcher({
    super.key,
    this.child,
    this.showAsButton = true,
    this.showIcon = true,
    this.backgroundColor,
    this.textColor,
    this.padding,
    this.borderRadius,
  });

  @override
  State<LanguageSwitcher> createState() => _LanguageSwitcherState();
}

class _LanguageSwitcherState extends State<LanguageSwitcher> {
  late LocalizationService _localizationService;

  @override
  void initState() {
    super.initState();
    _localizationService = locate<LocalizationService>();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: _localizationService.currentLocale,
      builder: (context, locale, child) {
        final isArabic = locale.languageCode == 'ar';
        final currentLanguage = isArabic ? 'العربية' : 'English';
        final nextLanguage = isArabic ? 'English' : 'العربية';

        if (widget.showAsButton) {
          return _buildButton(context, currentLanguage, nextLanguage);
        } else {
          return _buildDropdown(context, currentLanguage);
        }
      },
    );
  }

  /// بناء زر التبديل
  Widget _buildButton(
      BuildContext context, String currentLanguage, String nextLanguage) {
    return GestureDetector(
      onTap: () => _toggleLanguage(context),
      child: Container(
        padding: widget.padding ??
            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? Theme.of(context).primaryColor,
          borderRadius: widget.borderRadius ?? BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).primaryColor.withOpacity(0.3),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.showIcon) ...[
              Icon(
                Icons.language,
                size: 18,
                color: widget.textColor ?? Colors.white,
              ),
              const SizedBox(width: 6),
            ],
            Text(
              currentLanguage,
              style: TextStyle(
                color: widget.textColor ?? Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down,
              size: 18,
              color: widget.textColor ?? Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  /// بناء قائمة منسدلة
  Widget _buildDropdown(BuildContext context, String currentLanguage) {
    return DropdownButton<String>(
      value: currentLanguage,
      items: [
        DropdownMenuItem(
          value: 'العربية',
          child: Row(
            children: [
              const Text('🇸🇦'),
              const SizedBox(width: 8),
              const Text('العربية'),
            ],
          ),
        ),
        DropdownMenuItem(
          value: 'English',
          child: Row(
            children: [
              const Text('🇺🇸'),
              const SizedBox(width: 8),
              const Text('English'),
            ],
          ),
        ),
      ],
      onChanged: (String? newValue) {
        if (newValue != null) {
          _changeLanguage(context, newValue);
        }
      },
      underline: const SizedBox(),
      icon: Icon(
        Icons.language,
        color: widget.textColor ?? Theme.of(context).primaryColor,
      ),
    );
  }

  /// تبديل اللغة
  Future<void> _toggleLanguage(BuildContext context) async {
    try {
      await _localizationService.toggleLanguage();

      // إظهار رسالة نجاح
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _localizationService.isArabic
                  ? 'تم تغيير اللغة إلى العربية'
                  : 'Language changed to English',
            ),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _localizationService.isArabic
                  ? 'خطأ في تغيير اللغة: $e'
                  : 'Error changing language: $e',
            ),
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// تغيير اللغة المحددة
  Future<void> _changeLanguage(BuildContext context, String language) async {
    try {
      final locale = language == 'العربية'
          ? const Locale('ar', 'SA')
          : const Locale('en', 'US');

      await _localizationService.setLocale(locale);

      // إظهار رسالة نجاح
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              language == 'العربية'
                  ? 'تم تغيير اللغة إلى العربية'
                  : 'Language changed to English',
            ),
            duration: const Duration(seconds: 2),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              language == 'العربية'
                  ? 'خطأ في تغيير اللغة: $e'
                  : 'Error changing language: $e',
            ),
            duration: const Duration(seconds: 3),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}

/// Widget مبسط لتبديل اللغة
class SimpleLanguageSwitcher extends StatelessWidget {
  final Color? backgroundColor;
  final Color? textColor;
  final double? size;

  const SimpleLanguageSwitcher({
    super.key,
    this.backgroundColor,
    this.textColor,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: locate<LocalizationService>().currentLocale,
      builder: (context, locale, child) {
        final isArabic = locale.languageCode == 'ar';

        return GestureDetector(
          onTap: () => _toggleLanguage(context),
          child: Container(
            width: size ?? 40,
            height: size ?? 40,
            decoration: BoxDecoration(
              color: backgroundColor ?? Theme.of(context).primaryColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Text(
                isArabic ? 'ع' : 'EN',
                style: TextStyle(
                  color: textColor ?? Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: (size ?? 40) * 0.4,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _toggleLanguage(BuildContext context) async {
    try {
      await locate<LocalizationService>().toggleLanguage();
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
