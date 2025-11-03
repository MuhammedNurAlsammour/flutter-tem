import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

import '../../contracts/requests/login_request.dart';
import '../../contracts/responses/auth_response.dart';
import '../../core/config/environment.dart' as app_env;
import '../../core/network/http_client_service.dart';
import '../../core/storage/storage_service.dart';

@singleton
class AuthService {
  final HttpClientService _httpClient;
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

  AuthService(this._httpClient, this._storageService) {
    _logger.i('🔧 AuthService başlatıldı');
  }

  /// Giriş işlemi
  Future<AuthResponse> login(String usernameOrEmail, String password) async {
    try {
      _logger.i('🚀 Giriş işlemi başlatılıyor...');
      _logger.d('📝 Kullanıcı adı/E-posta: $usernameOrEmail');
      _logger.d('🔒 Şifre: ${'*' * password.length}');

      final request = LoginRequest(
        usernameOrEmail: usernameOrEmail,
        password: password,
      );

      _logger.i(
          '📤 Giriş isteği gönderiliyor: ${app_env.Environment.authApiUrl}/Auth/Login');
      _logger.d('📋 İstek verisi: ${request.toJson()}');

      final response = await _httpClient.post(
        '/Auth/Login',
        data: request.toJson(),
        baseUrl: app_env.Environment.authApiUrl,
      );

      _logger.i('📥 Giriş yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');
      _logger.d('📄 Yanıt verisi: ${response.data}');

      if (response.statusCode == 200) {
        final authResponse = AuthResponse.fromJson(response.data);

        // Token'ı sakla
        await _storageService.saveAccessToken(authResponse.token.accessToken);
        await _storageService.saveRefreshToken(authResponse.token.refreshToken);

        // Kullanıcı bilgilerini sakla
        await _storageService.saveUserData({
          'userId': authResponse.userId,
          'customerId': authResponse.customerId,
          'isFirstLogin': authResponse.isFirstLogin,
          'isSuperUser': authResponse.isSuperUser,
          'id': authResponse.id,
          'email': authResponse.email,
          'phoneNumber': authResponse.phoneNumber,
          'nameSurname': authResponse.nameSurname,
          'userName': authResponse.userName,
          'userRole': authResponse.userRole,
          'customerName': authResponse.customerName,
          'twoFactorEnabled': authResponse.twoFactorEnabled,
          'isActive': authResponse.isActive,
        });

        _logger.i('✅ Giriş başarılı');
        _logger.d('👤 Kullanıcı ID: ${authResponse.userId}');
        _logger.d('🏢 Müşteri ID: ${authResponse.customerId}');
        _logger.d('🔑 Token kaydedildi');

        return authResponse;
      } else {
        _logger.e('❌ Giriş başarısız - Durum Kodu: ${response.statusCode}');
        throw Exception('Giriş başarısız: ${response.statusCode}');
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Giriş hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      throw Exception('Giriş hatası: $e');
    }
  }

  /// Çıkış işlemi
  Future<void> logout() async {
    _logger.i('🚪 Çıkış işlemi başlatılıyor...');

    try {
      // Sunucuya çıkış isteği göndermeyi dene
      _logger.i(
          '📤 Çıkış isteği gönderiliyor: ${app_env.Environment.authApiUrl}/Auth/Logout');

      await _httpClient.post(
        '/Auth/Logout',
        baseUrl: app_env.Environment.authApiUrl,
      );
      _logger.i('✅ Sunucu çıkışı başarılı');
    } catch (e) {
      _logger.w('⚠️ Sunucu çıkışı başarısız: $e');
      // Sunucu çıkışı başarısız olsa bile yerel temizlik yapmaya devam et
    }

    // Yerel verileri tamamen temizle
    await _storageService.clearAll();

    // Ek güvenlik için tüm auth-related keys'i manuel olarak sil
    await _storageService.remove('access_token');
    await _storageService.remove('refresh_token');
    await _storageService.remove('auth_token');
    await _storageService.remove('user_data');
    await _storageService.remove('is_logged_in');
    await _storageService.remove('login_timestamp');

    _logger.i('🧹 Tüm yerel veriler temizlendi');
    _logger.i('🔒 Kullanıcı oturumu tamamen sonlandırıldı');
    _logger.i('✅ Çıkış tamamlandı - Yeniden giriş gerekli');
  }

  /// Token yenileme
  Future<String?> refreshToken() async {
    _logger.i('🔄 Token yenileme başlatılıyor...');

    try {
      final refreshToken = await _storageService.getRefreshToken();
      if (refreshToken == null) {
        _logger.w('⚠️ Refresh token bulunamadı');
        return null;
      }

      _logger.i(
          '📤 Token yenileme isteği gönderiliyor: ${app_env.Environment.authApiUrl}/Auth/RefreshToken');
      _logger.d('🎫 Refresh Token: ${refreshToken.substring(0, 20)}...');

      final response = await _httpClient.post<Map<String, dynamic>>(
        '/Auth/RefreshToken',
        data: {'refreshToken': refreshToken},
        baseUrl: app_env.Environment.authApiUrl,
      );

      _logger.i('📥 Token yenileme yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200 && response.data != null) {
        final newAccessToken = response.data!['accessToken'] as String?;

        if (newAccessToken != null) {
          await _storageService.saveAccessToken(newAccessToken);
          _logger.i('✅ Token başarıyla yenilendi');
          _logger
              .d('🎫 Yeni Access Token: ${newAccessToken.substring(0, 20)}...');
          return newAccessToken;
        }
      }

      _logger.w('⚠️ Token yenileme başarısız');
      return null;
    } catch (e) {
      _logger.e('❌ Token yenileme hatası: $e');
      return null;
    }
  }

  /// Kimlik doğrulama durumunu kontrol et
  Future<bool> checkAuthStatus() async {
    _logger.i('🔍 Kimlik doğrulama durumu kontrol ediliyor...');

    final token = await _storageService.getAccessToken();
    if (token == null || token.isEmpty) {
      _logger.i('❌ Access token bulunamadı veya boş');
      return false;
    }

    // Token'ın geçerliliğini kontrol et (basit format kontrolü)
    if (token.length < 10) {
      _logger.i('❌ Geçersiz token formatı');
      await logout(); // Geçersiz token'ı temizle
      return false;
    }

    _logger.i('✅ Access token bulundu ve geçerli');
    _logger.d('🎫 Token: ${token.substring(0, 20)}...');
    return true;
  }
}
