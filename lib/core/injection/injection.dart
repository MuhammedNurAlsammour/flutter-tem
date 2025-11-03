import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../../auth/services/auth_service.dart';
import '../../auth/services/jwt_auth_service.dart';
import '../../common/services/Auth/permissions_service.dart';
import '../../features/area-definitions/services/country_service.dart';
import '../../features/area-definitions/services/province_definitions_service.dart';
import '../../features/auth/services/personnel_service.dart';
import '../../features/categorie-management/services/categorie_service.dart';
import '../../features/home-management/services/banners_service.dart';
import '../../features/identity-management/services/customer_definitions_service.dart';
import '../../features/identity-management/services/role_definitions_service.dart';
import '../../features/identity-management/services/user_definitions_service.dart';
import '../localization/localization_service.dart';
import '../network/http_client_service.dart';
import '../network/http_client_service_shared.dart';
import '../router/app_router.dart';
import '../services/alert_service.dart';
import '../storage/storage_service.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  await getIt.init();
}

// Auto-register dependencies using injectable
@module
abstract class RegisterModule {
  // Services are registered in setupDependencies() function
}

// Helper للوصول السريع للخدمات
T locate<T extends Object>() => getIt<T>();

// تسجيل الخدمات يدوياً للتأكد
Future<void> setupDependencies() async {
  // تسجيل Alert Service
  if (!getIt.isRegistered<AlertService>()) {
    getIt.registerSingleton<AlertService>(AlertService());
  }

  // تسجيل Storage Service
  if (!getIt.isRegistered<StorageService>()) {
    getIt.registerSingleton<StorageService>(StorageService());
  }

  // تسجيل HTTP Client Service
  if (!getIt.isRegistered<HttpClientService>()) {
    getIt.registerSingleton<HttpClientService>(
      HttpClientService(getIt<StorageService>()),
    );
  }

  // تسجيل HTTP Client Service Shared
  if (!getIt.isRegistered<HttpClientServiceShared>()) {
    getIt.registerSingleton<HttpClientServiceShared>(
      HttpClientServiceShared(getIt<StorageService>()),
    );
  }

  // تسجيل JWT Auth Service
  if (!getIt.isRegistered<JwtAuthService>()) {
    getIt.registerSingleton<JwtAuthService>(
      JwtAuthService(getIt<StorageService>()),
    );
  }

  // تسجيل Auth Service (خدمة تسجيل الدخول الرئيسية)
  if (!getIt.isRegistered<AuthService>()) {
    getIt.registerSingleton<AuthService>(
      AuthService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Permissions Service
  if (!getIt.isRegistered<PermissionsService>()) {
    getIt.registerSingleton<PermissionsService>(
      PermissionsService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Personnel Service
  if (!getIt.isRegistered<PersonnelService>()) {
    getIt.registerSingleton<PersonnelService>(
      PersonnelService(
        getIt<HttpClientService>(),
      ),
    );
  }

  // تسجيل App Router
  if (!getIt.isRegistered<AppRouter>()) {
    getIt.registerSingleton<AppRouter>(
      AppRouter(getIt<JwtAuthService>()),
    );
  }

  // تسجيل Identity Management Services
  if (!getIt.isRegistered<UserDefinitionsService>()) {
    getIt.registerSingleton<UserDefinitionsService>(
      UserDefinitionsService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  if (!getIt.isRegistered<RoleDefinitionsService>()) {
    getIt.registerSingleton<RoleDefinitionsService>(
      RoleDefinitionsService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  if (!getIt.isRegistered<CustomerDefinitionsService>()) {
    getIt.registerSingleton<CustomerDefinitionsService>(
      CustomerDefinitionsService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Categorie Service
  if (!getIt.isRegistered<CategorieService>()) {
    getIt.registerSingleton<CategorieService>(
      CategorieService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Banners Service
  if (!getIt.isRegistered<BannersService>()) {
    getIt.registerSingleton<BannersService>(
      BannersService(
        getIt<HttpClientService>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Area Definitions Services
  if (!getIt.isRegistered<ProvinceDefinitionsService>()) {
    getIt.registerSingleton<ProvinceDefinitionsService>(
      ProvinceDefinitionsService(
        getIt<HttpClientServiceShared>(),
        getIt<StorageService>(),
      ),
    );
  }

  if (!getIt.isRegistered<CountryService>()) {
    getIt.registerSingleton<CountryService>(
      CountryService(
        getIt<HttpClientServiceShared>(),
        getIt<StorageService>(),
      ),
    );
  }

  // تسجيل Localization Service
  if (!getIt.isRegistered<LocalizationService>()) {
    getIt.registerSingleton<LocalizationService>(LocalizationService());
  }
}
