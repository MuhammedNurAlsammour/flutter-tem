// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:store_platform_flutter/auth/services/auth_service.dart'
    as _i569;
import 'package:store_platform_flutter/auth/services/jwt_auth_service.dart'
    as _i1010;
import 'package:store_platform_flutter/common/services/Auth/permissions_service.dart'
    as _i758;
import 'package:store_platform_flutter/core/network/http_client_service.dart'
    as _i873;
import 'package:store_platform_flutter/core/router/app_router.dart' as _i163;
import 'package:store_platform_flutter/core/services/alert_service.dart'
    as _i878;
import 'package:store_platform_flutter/core/services/tokin_service.dart'
    as _i495;
import 'package:store_platform_flutter/core/storage/storage_service.dart'
    as _i1048;
import 'package:store_platform_flutter/features/auth/services/personnel_service.dart'
    as _i663;
import 'package:store_platform_flutter/features/categorie-management/services/categorie_service.dart'
    as _i547;
import 'package:store_platform_flutter/features/home-management/services/banners_service.dart'
    as _i712;
import 'package:store_platform_flutter/features/home-management/services/home_service.dart'
    as _i344;
import 'package:store_platform_flutter/features/identity-management/services/customer_definitions_service.dart'
    as _i967;
import 'package:store_platform_flutter/features/identity-management/services/role_definitions_service.dart'
    as _i1062;
import 'package:store_platform_flutter/features/identity-management/services/user_definitions_service.dart'
    as _i71;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i878.AlertService>(() => _i878.AlertService());
    gh.singleton<_i1048.StorageService>(() => _i1048.StorageService());
    gh.singleton<_i1010.JwtAuthService>(
        () => _i1010.JwtAuthService(gh<_i1048.StorageService>()));
    gh.singleton<_i873.HttpClientService>(
        () => _i873.HttpClientService(gh<_i1048.StorageService>()));
    gh.singleton<_i758.PermissionsService>(() => _i758.PermissionsService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.factory<_i967.CustomerDefinitionsService>(
        () => _i967.CustomerDefinitionsService(
              gh<_i873.HttpClientService>(),
              gh<_i1048.StorageService>(),
            ));
    gh.factory<_i1062.RoleDefinitionsService>(
        () => _i1062.RoleDefinitionsService(
              gh<_i873.HttpClientService>(),
              gh<_i1048.StorageService>(),
            ));
    gh.singleton<_i163.AppRouter>(
        () => _i163.AppRouter(gh<_i1010.JwtAuthService>()));
    gh.singleton<_i663.PersonnelService>(
        () => _i663.PersonnelService(gh<_i873.HttpClientService>()));
    gh.factory<_i495.UserDefinitionsService>(() => _i495.UserDefinitionsService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.factory<_i547.CategorieService>(() => _i547.CategorieService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.factory<_i344.HomeService>(() => _i344.HomeService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.factory<_i71.UserDefinitionsService>(() => _i71.UserDefinitionsService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.factory<_i712.BannersService>(() => _i712.BannersService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    gh.singleton<_i569.AuthService>(() => _i569.AuthService(
          gh<_i873.HttpClientService>(),
          gh<_i1048.StorageService>(),
        ));
    return this;
  }
}
