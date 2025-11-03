import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/injection/injection.dart';
import 'core/localization/app_localizations.dart';
import 'core/localization/localization_service.dart';
import 'core/router/app_router.dart';
import 'core/theme/theme_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Dependency Injection kurulumu
  try {
    await setupDependencies();
    print('✅ Bağımlılık kurulumu tamamlandı');
  } catch (e) {
    print('❌ Bağımlılık kurulumu başarısız: $e');
  }

  // Theme Service başlatma
  try {
    await ThemeService().initialize();
    print('✅ Tema sistemi başlatıldı');
    // Varsayılan yazı ölçeğini uygula (12px ≈ 0.86 oran) 79 degeri 11
    await ThemeService().setTextScale(0.86);
  } catch (e) {
    print('❌ Tema sistemi başlatılırken hata: $e');
  }

  // Localization Service başlatma
  try {
    await locate<LocalizationService>().initialize();
    print('✅ نظام الترجمة تم تهيئته');
  } catch (e) {
    print('❌ خطأ في تهيئة نظام الترجمة: $e');
  }

  runApp(const StorePlatformApp());
}

class StorePlatformApp extends StatelessWidget {
  const StorePlatformApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = locate<AppRouter>();
    final themeService = ThemeService();

    return ValueListenableBuilder<AppTheme>(
      valueListenable: themeService.currentTheme,
      builder: (context, theme, child) {
        return ValueListenableBuilder<double>(
          valueListenable: themeService.currentTextScale,
          builder: (context, textScale, child) {
            return ValueListenableBuilder<Locale>(
              valueListenable: locate<LocalizationService>().currentLocale,
              builder: (context, locale, child) {
                return MaterialApp.router(
                  title: 'Mağaza Platformu',
                  debugShowCheckedModeBanner: false,

                  // Tema Yapılandırması
                  theme: themeService.getThemeData(theme),
                  themeMode:
                      theme == AppTheme.dark ? ThemeMode.dark : ThemeMode.light,

                  // الترجمة والإعدادات المحلية
                  locale: locale,
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: [
                    AppLocalizations.localizationsDelegates.first,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],

                  // GoRouter yapılandırması
                  routerConfig: appRouter.router,
                  // Yazı ölçeğini uygulama genelinde uygula
                  builder: (context, appChild) {
                    final media = MediaQuery.of(context);
                    return MediaQuery(
                      data: media.copyWith(textScaleFactor: textScale),
                      child: appChild ?? const SizedBox.shrink(),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
