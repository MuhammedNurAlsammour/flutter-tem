class Environment {
  static const bool isProduction = false;
  static const bool isDevelopment = true;

  static const String baseUrl = 'http://72.61.157.19:3000/guideapi/api';
  static const String whUrl = 'http://72.61.157.19:3000/whapi/api';
  static const String authApiUrl = 'http://72.61.157.19:3000/storeauth/api';
  static const String sharedApiUrl = 'http://72.61.157.19:3000/sharedapi/api';
  static const String securityApiUrl =
      'http://72.61.157.19:3000/securityapi/api';

  static const List<String> allowedDomains = [
    '72.61.157.19',
    '72.61.157.19:3000'
  ];

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
