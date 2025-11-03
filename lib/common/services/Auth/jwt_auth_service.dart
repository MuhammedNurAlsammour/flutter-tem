import 'package:jwt_decoder/jwt_decoder.dart';

import '../../../core/storage/storage_service.dart';

/// JWT Authentication servisi - token doğrulama ve yönetimi için kullanılır
class JwtAuthService {
  bool _isAuthenticated = false;
  final StorageService _storageService;

  JwtAuthService(this._storageService);

  bool get isAuthenticated => _isAuthenticated;
  Future<String?> getUsername() async {
    final token = await _storageService.getString('access_token');
    if (token == null || token.isEmpty) return null;
    final decodedToken = JwtDecoder.decode(token);
    return decodedToken['username'] ?? decodedToken['sub'];
  }
  /// Token doğrulama kontrolü
  Future<bool> identityCheck() async {
    final token = await _storageService.getString('access_token');

    if (token == null || token.isEmpty) {
      _isAuthenticated = false;
      return false;
    }

    try {
      final isExpired = JwtDecoder.isExpired(token);
      _isAuthenticated = !isExpired;
      return _isAuthenticated;
    } catch (e) {
      _isAuthenticated = false;
      return false;
    }
  }

  /// Access token'ı al
  Future<String?> getAccessToken() async {
    return await _storageService.getString('access_token');
  }

  /// Token'ı kaydet
  Future<void> saveToken(String token) async {
    await _storageService.setString('access_token', token);
  }

  /// Token'ı temizle
  Future<void> clearAccessToken() async {
    await _storageService.remove('access_token');
    _isAuthenticated = false;
  }

  /// Token'dan kullanıcı ID'sini al
  Future<String?> getUserIdFromToken() async {
    final token = await getAccessToken();
    if (token == null) return null;

    try {
      final decodedToken = JwtDecoder.decode(token);
      return decodedToken['userId'] ?? decodedToken['sub'];
    } catch (e) {
      return null;
    }
  }

  /// Token'dan kullanıcı bilgilerini al
  Future<Map<String, dynamic>?> getUserInfoFromToken() async {
    final token = await getAccessToken();
    if (token == null) return null;

    try {
      return JwtDecoder.decode(token);
    } catch (e) {
      return null;
    }
  }

  /// Token'ın süresini al
  Future<DateTime?> getTokenExpiration() async {
    final token = await getAccessToken();
    if (token == null) return null;

    try {
      final expiryDate = JwtDecoder.getExpirationDate(token);
      return expiryDate;
    } catch (e) {
      return null;
    }
  }

  /// Token'ın kalan süresini al (saniye cinsinden)
  Future<int?> getTokenRemainingTime() async {
    final expiryDate = await getTokenExpiration();
    if (expiryDate == null) return null;

    final now = DateTime.now();
    final difference = expiryDate.difference(now);

    return difference.inSeconds > 0 ? difference.inSeconds : 0;
  }
}
