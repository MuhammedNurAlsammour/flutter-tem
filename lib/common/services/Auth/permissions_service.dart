import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

import '../../../contracts/responses/list_permissions.dart';
import '../../../contracts/responses/list_user_roles.dart';
import '../../../core/config/environment.dart' as app_env;
import '../../../core/network/http_client_service.dart';
import '../../../core/storage/storage_service.dart';

@singleton
class PermissionsService {
  final HttpClientService _httpClientService;
  final StorageService _storageService;
  final Logger _logger = Logger(
    printer: PrettyPrinter(
      methodCount: 2,
      errorMethodCount: 8,
      lineLength: 120,
      colors: true,
      printEmojis: true,
      printTime: true,
    ),
  );

  PermissionsService(this._httpClientService, this._storageService) {
    _logger.i('🔧 PermissionsService başlatıldı');
  }

  /// Kullanıcı izinlerini filtre ile oku - Angular'daki readFilter gibi
  Future<ListPermissions?> readFilter(String userId, Map<String, dynamic> filters) async {
    try {
      _logger.i('🔐 Kullanıcı izinleri filtreleniyor...');
      _logger.d('🔍 Filtreler: $filters');

      final response = await _httpClientService.get  (
        '/Users/GetUserPermissions/$userId',
        baseUrl: app_env.Environment.authApiUrl,
      );

      _logger.i('📥 İzin yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');
      _logger.d('📄 Yanıt verisi: ${response.data}');

      if (response.statusCode == 200 && response.data != null) {
        final permissionsResponse = ListPermissions.fromJson(response.data);
        _logger.i('✅ Kullanıcı izinleri başarıyla alındı');
        return permissionsResponse;
      }

      _logger.w(
          '⚠️ Kullanıcı izinleri alınamadı - Durum Kodu: ${response.statusCode}');
      return null;
    } catch (e, stackTrace) {
      _logger.e('❌ Kullanıcı izinleri alma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return null;
    }
  }

  /// Kullanıcı izinlerini ID ile oku - Angular'daki readId gibi
  Future<ListPermissions?> readId(String userId) async {
    try {
      _logger.i('🔐 Kullanıcı izinleri okunuyor...');
      _logger.d('🆔 User ID: $userId');

      final response = await _httpClientService.get(
        '/Users/GetUserPermissions/$userId',
        baseUrl: app_env.Environment.authApiUrl,
      );

      _logger.i('📥 İzin yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200 && response.data != null) {
        final permissionsResponse = ListPermissions.fromJson(response.data);
        _logger.i('✅ Kullanıcı izinleri başarıyla alındı');
        return permissionsResponse;
      }

      _logger.w(
          '⚠️ Kullanıcı izinleri alınamadı - Durum Kodu: ${response.statusCode}');
      return null;
    } catch (e, stackTrace) {
      _logger.e('❌ Kullanıcı izinleri alma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return null;
    }
  }

  /// Kullanıcı rollerini oku - Angular'daki getUserRoles gibi
  Future<ListUserRoles?> getUserRoles(String userId) async {
    try {
      _logger.i('👥 Kullanıcı rolleri getiriliyor...');
      _logger.d('🆔 User ID: $userId');

      final response = await _httpClientService.get(
        '/Users/GetRolesToUser/$userId',
        baseUrl: app_env.Environment.authApiUrl,
      );

      _logger.i('📥 Rol yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200 && response.data != null) {
        final rolesResponse = ListUserRoles.fromJson(response.data);
        _logger.i('✅ Kullanıcı rolleri başarıyla alındı');
        return rolesResponse;
      }

      _logger.w(
          '⚠️ Kullanıcı rolleri alınamadı - Durum Kodu: ${response.statusCode}');
      return null;
    } catch (e, stackTrace) {
      _logger.e('❌ Kullanıcı rolleri alma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return null;
    }
  }

  /// Kullanıcının belirli bir yetkiye sahip olup olmadığını kontrol et
  Future<bool> ifPermit(String code) async {
    final permissions = await _storageService.getUserPermissions();
    return permissions.contains(code);
  }

  Future<bool> checkPermission(String code) async {
    try {
      return await ifPermit(code);
    } catch (e) {
      _logger.e('❌ Yetki kontrol hatası: $e');
      return false;
    }
  }

  /// دالة مساعدة للتحقق من الصلاحيات
  Future<bool> checkUserPermission(String code) async {
    return await checkPermission(code);
  }



  /// Kullanıcının yetkilerini kaydet
  Future<void> savePermissions(List<String> permissions) async {
    await _storageService.saveUserPermissions(permissions);
  }

  /// Kullanıcının yetkilerini al
  Future<List<String>> getPermissions() async {
    return await _storageService.getUserPermissions();
  }

  /// Kullanıcının yetkilerini temizle
  Future<void> clearPermissions() async {
    await _storageService.clearUserData();
  }

  /// Kullanıcının birden fazla yetkiye sahip olup olmadığını kontrol et
  Future<bool> hasAnyPermission(List<String> codes) async {
    for (String code in codes) {
      if (await ifPermit(code)) {
        return true;
      }
    }
    return false;
  }

  /// Kullanıcının tüm yetkilere sahip olup olmadığını kontrol et
  Future<bool> hasAllPermissions(List<String> codes) async {
    for (String code in codes) {
      if (!await ifPermit(code)) {
        return false;
      }
    }
    return true;
  }
}
