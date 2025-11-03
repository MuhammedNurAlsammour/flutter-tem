import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/services/alert_service.dart';
import 'base_service.dart';
import 'http_client_auth_service.dart';

/// Token isteği modeli
class TokenRequest {
  final String username;
  final String password;

  TokenRequest({
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
      };
}

/// Refresh token isteği modeli
class RefreshTokenRequest {
  final String refreshToken;

  RefreshTokenRequest({required this.refreshToken});

  Map<String, dynamic> toJson() => {
        'refreshToken': refreshToken,
      };
}

/// Token yanıtı modeli
class TokenResponse {
  final String accessToken;
  final String refreshToken;
  final DateTime expiration;

  TokenResponse({
    required this.accessToken,
    required this.refreshToken,
    required this.expiration,
  });

  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      accessToken: json['accessToken'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
      expiration: DateTime.parse(json['expiration']),
    );
  }
}

/// Refresh token yanıtı modeli
class RefreshTokenResponse {
  final TokenResponse token;

  RefreshTokenResponse({required this.token});

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponse(
      token: TokenResponse.fromJson(json['token']),
    );
  }
}

/// Authentication servisi - kullanıcı girişi ve token yönetimi için kullanılır
class AuthService extends BaseService {
  AuthService({
    required HttpClientAuthService httpClientService,
    required AlertService alertService,
  }) : super(
          httpClientService: httpClientService,
          alertService: alertService,
          config: ServiceConfig(
            controller: 'Auth',
            defaultActions: DefaultActions(
              insert: 'Login',
              approve: 'RefreshTokenLogin',
            ),
          ),
        );

  /// Kullanıcı girişi
  Future<TokenResponse?> login(TokenRequest model) async {
    try {
      final result = await create<Map<String, dynamic>, Map<String, dynamic>>(
        model.toJson(),
        customAction: 'Login',
      );

      if (result != null) {
        return TokenResponse.fromJson(result);
      }
      return null;
    } catch (e) {
      alertService.error('Giriş yapılırken bir hata oluştu.');
      return null;
    }
  }

  /// Refresh token ile giriş
  Future<RefreshTokenResponse?> refreshTokenLogin(
      RefreshTokenRequest model) async {
    try {
      final result =
          await approvePost<Map<String, dynamic>, Map<String, dynamic>>(
        model.toJson(),
        customAction: 'RefreshTokenLogin',
      );

      if (result != null) {
        return RefreshTokenResponse.fromJson(result);
      }
      return null;
    } catch (e) {
      alertService.error('Token yenileme sırasında bir hata oluştu.');
      return null;
    }
  }

  /// Token süresini al
  Future<DateTime?> getTokenExpiration() async {
    final prefs = await SharedPreferences.getInstance();
    final expiration = prefs.getString('expiration');
    return expiration != null ? DateTime.tryParse(expiration) : null;
  }

  /// Çıkış işlemi
  Future<void> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      // SignalR bağlantısını kapat (gerekirse)
      final userId = prefs.getString('userId');
      if (userId != null) {
        // SignalR logout işlemi burada yapılabilir
        // await signalRConnectionService.onUserLogout(userId);
      }

      // SMS doğrulama durumunu temizle (gerekirse)
      // smsVerificationService.onLogout();

      // Session storage'ı temizle
      await prefs.remove('access_token');
      await prefs.remove('customerId');
      await prefs.remove('userId');
      await prefs.remove('isFirstLogin');
      await prefs.remove('isSuperUser');
      await prefs.remove('refreshToken');
      await prefs.remove('expiration');
      await prefs.remove('userPermissions');
    } catch (error) {
      alertService.error('Çıkış yapılırken bir hata oluştu.');
    }
  }

  /// Token'ları kaydet
  Future<void> saveTokens(TokenResponse tokenResponse) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('access_token', tokenResponse.accessToken);
    await prefs.setString('refreshToken', tokenResponse.refreshToken);
    await prefs.setString(
        'expiration', tokenResponse.expiration.toIso8601String());
  }

  /// Kullanıcı bilgilerini kaydet
  Future<void> saveUserInfo({
    required String userId,
    String? customerId,
    bool? isFirstLogin,
    bool? isSuperUser,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', userId);
    if (customerId != null) {
      await prefs.setString('customerId', customerId);
    }
    if (isFirstLogin != null) {
      await prefs.setBool('isFirstLogin', isFirstLogin);
    }
    if (isSuperUser != null) {
      await prefs.setBool('isSuperUser', isSuperUser);
    }
  }

  /// Kullanıcı ID'sini al
  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userId');
  }

  /// Customer ID'sini al
  Future<String?> getCustomerId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('customerId');
  }

  /// İlk giriş kontrolü
  Future<bool?> isFirstLogin() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isFirstLogin');
  }

  /// Süper kullanıcı kontrolü
  Future<bool?> isSuperUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('isSuperUser');
  }
}

/// Uygulama versiyonu
const String appVersion = '1.1.14';

/// Tanımlar
const String tanimlar = 'Tanımlar';
