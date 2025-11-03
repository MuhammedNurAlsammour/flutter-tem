import 'package:injectable/injectable.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../../core/storage/storage_service.dart';

@singleton
class JwtAuthService {
  final StorageService _storageService;
  bool _isAuthenticated = false;

  JwtAuthService(this._storageService);

  /// فحص هوية المستخدم
  Future<bool> identityCheck() async {
    final token = await _storageService.getAccessToken();
    
    if (token == null) {
      _isAuthenticated = false;
      return false;
    }

    try {
      final bool expired = JwtDecoder.isExpired(token);
      _isAuthenticated = !expired;
      
      if (expired) {
        await _storageService.clearToken();
      }
      
      return _isAuthenticated;
    } catch (e) {
      _isAuthenticated = false;
      await _storageService.clearToken();
      return false;
    }
  }

  /// الحصول على حالة التحقق
  bool get isAuthenticated => _isAuthenticated;

  /// الحصول على Access Token
  Future<String?> getAccessToken() async {
    return await _storageService.getAccessToken();
  }

  /// فك تشفير Token والحصول على البيانات
  Future<Map<String, dynamic>?> getTokenData() async {
    final token = await _storageService.getAccessToken();
    if (token != null && !JwtDecoder.isExpired(token)) {
      try {
        return JwtDecoder.decode(token);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// الحصول على معرف المستخدم من Token
  Future<String?> getUserId() async {
    final data = await getTokenData();
    return data?['sub'] ?? data?['userId'] ?? data?['user_id'];
  }

  /// الحصول على اسم المستخدم من Token
  Future<String?> getUsername() async {
    final data = await getTokenData();
    return data?['username'] ?? data?['name'] ?? data?['preferred_username'];
  }

  /// الحصول على أدوار المستخدم من Token
  Future<List<String>> getUserRoles() async {
    final data = await getTokenData();
    if (data != null) {
      final roles = data['roles'] ?? data['authorities'] ?? [];
      if (roles is List) {
        return roles.cast<String>();
      }
    }
    return [];
  }

  /// تسجيل الخروج
  Future<void> logout() async {
    _isAuthenticated = false;
    await _storageService.clearAll();
  }
} 