import 'dart:convert';

/// Şifreleme servisi - Base64 kodlama ve çözme işlemleri için kullanılır
class CryptoService {
  /// String değeri Base64 formatına kodla
  String encodeBase64(String value) {
    final bytes = utf8.encode(value);
    return base64.encode(bytes);
  }

  /// Base64 formatındaki string'i çöz
  String decodeBase64(String value) {
    final bytes = base64.decode(value);
    return utf8.decode(bytes);
  }
}
