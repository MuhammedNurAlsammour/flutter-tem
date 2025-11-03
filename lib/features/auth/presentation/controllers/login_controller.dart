import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:store_platform_flutter/core/router/app_router.dart';

import '../../../../auth/services/auth_service.dart';
import '../../../../common/services/Auth/permissions_service.dart';
import '../../../../contracts/responses/list_permissions.dart';
import '../../../../contracts/responses/list_user_roles.dart';
import '../../../../core/services/alert_service.dart';
import '../../../../core/storage/storage_service.dart';
import '../../contracts/responses/employee_response.dart';
import '../../services/personnel_service.dart';

/// Giriş işlemlerini yöneten controller
/// Angular'daki LoginComponent'inin Flutter karşılığı
/// Aynı iş mantığını ve akışı uygular
class LoginController with ChangeNotifier {
  final AuthService _authService;
  final PermissionsService _permissionsService;
  final PersonnelService _personnelService;
  final StorageService _storageService;
  final AlertService _alertService;
  final AppRouter _appRouter;
  final Logger _logger = Logger();

  // Observable değişkenler - Angular'daki reactive properties gibi
  bool _isLoading = false;
  bool _showPassword = false;
  String _username = '';
  String _password = '';
  String _usernameError = '';
  String _passwordError = '';

  // Getters
  bool get isLoading => _isLoading;
  bool get showPassword => _showPassword;
  String get username => _username;
  String get password => _password;
  String get usernameError => _usernameError;
  String get passwordError => _passwordError;

  LoginController({
    required AuthService authService,
    required PermissionsService permissionsService,
    required PersonnelService personnelService,
    required StorageService storageService,
    required AlertService alertService,
    required AppRouter appRouter,
  })  : _authService = authService,
        _permissionsService = permissionsService,
        _personnelService = personnelService,
        _storageService = storageService,
        _alertService = alertService,
        _appRouter = appRouter;

  void initialize() {
    _logger.i('🔧 LoginController başlatıldı');
  }

  /// Kimlik doğrulama durumunu kontrol et
  /// Angular'daki checkAuthStatus gibi
  Future<bool> checkAuthStatus() async {
    try {
      _logger.i('🔍 Kimlik doğrulama durumu kontrol ediliyor...');
      final isAuthenticated = await _authService.checkAuthStatus();
      _logger.i('✅ Kimlik doğrulama durumu: $isAuthenticated');
      return isAuthenticated;
    } catch (e) {
      _logger.e('❌ Kimlik doğrulama kontrolü hatası: $e');
      return false;
    }
  }

  /// Şifre görünürlüğünü değiştir
  /// Angular'daki togglePasswordVisibility gibi
  void togglePasswordVisibility() {
    _showPassword = !_showPassword;
    notifyListeners();
    _logger.d('👁️ Şifre görünürlüğü: $_showPassword');
  }

  /// Form doğrulaması - Angular'daki form validation gibi
  bool _validateForm() {
    bool isValid = true;

    // Username doğrulaması
    if (_username.trim().isEmpty) {
      _usernameError = 'Kullanıcı adı gereklidir';
      isValid = false;
    } else if (_username.trim().length < 3) {
      _usernameError = 'Kullanıcı adı en az 3 karakter olmalıdır';
      isValid = false;
    } else {
      _usernameError = '';
    }

    // Password doğrulaması
    if (_password.isEmpty) {
      _passwordError = 'Şifre gereklidir';
      isValid = false;
    } else if (_password.length < 6) {
      _passwordError = 'Şifre en az 6 karakter olmalıdır';
      isValid = false;
    } else {
      _passwordError = '';
    }

    notifyListeners();

    return isValid;
  }

  /// Giriş işlemi - Angular'daki login method'u gibi
  /// Aynı iş akışını ve hata yönetimini uygular
  Future<void> login() async {
    try {
      _logger.i('🚀 Giriş işlemi başlatılıyor...');

      // Form doğrulaması
      if (!_validateForm()) {
        _logger.w('⚠️ Form doğrulaması başarısız');
        _alertService.error('Lütfen tüm alanları doğru şekilde doldurun');
        return;
      }

      // Loading durumunu başlat - Angular'daki isLoading = true gibi
      _isLoading = true;
      notifyListeners();

      // Giriş işlemini gerçekleştir
      final authResponse = await _authService.login(
        _username.trim(),
        _password,
      );

      _logger.i('✅ Giriş başarılı');

      // Ek kullanıcı verilerini yükle - Angular'daki completeLoginProcess gibi
      await _completeLoginProcess(authResponse.userId);

      // Başarılı giriş sonrası yönlendirme
      await _handleLoginSuccess();
    } catch (e) {
      _logger.e('❌ Giriş hatası: $e');
      String errorMessage = 'Kullanıcı Adı veya Şifre Hatalı';

      // Hata mesajını detaylandır
      if (e.toString().contains('mesajDetay')) {
        errorMessage = e.toString();
      }

      _alertService.error(errorMessage);
    } finally {
      // Loading durumunu kapat
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Giriş işlemini tamamla - Angular'daki completeLoginProcess gibi
  /// Kullanıcı izinleri, roller ve personel bilgilerini yükler
  Future<void> _completeLoginProcess(String userId) async {
    try {
      _logger.i('📋 Giriş işlemi tamamlanıyor...');

      // Paralel olarak tüm verileri yükle - Angular'daki Promise.all gibi
      final results = await Future.wait([
        _personnelService.readId(userId),
        _permissionsService.readFilter(userId, {'id': userId}),
        _permissionsService.getUserRoles(userId),
      ]);

      final employeeData = results[0] as EmployeeResponse?;
      final userPermissions = results[1] as ListPermissions?;
      final userRoles = results[2] as ListUserRoles?;

      // Personel bilgilerini kaydet - Angular'daki sessionStorage.setItem gibi
      if (employeeData != null) {
        final emp = employeeData;
        await _storageService.saveEmployeeData({
          'institutionId': emp.institutionId,
          'idNumber': emp.idNumber,
          'employeeId': emp.employeeId,
          'fullName': '${emp.firstName} ${emp.lastName}',
          'firstName': emp.firstName,
          'lastName': emp.lastName,
          'unitId': emp.unitId,
          'provinceId': emp.provinceId,
          'titleName': emp.titleName,
        });
        _logger.i('👤 Personel bilgileri kaydedildi');
      }

      // Kullanıcı izinlerini kaydet - Angular'daki sessionStorage.setItem gibi
      if (userPermissions != null && userPermissions.permissions != null) {
        await _storageService.saveUserPermissions(userPermissions.permissions!);
        _logger.i(
            '🔐 Kullanıcı izinleri kaydedildi: ${userPermissions.permissions}');
      } else {
        _logger.w('⚠️ Kullanıcı izinleri alınamadı veya boş!');
        _logger.d('🔍 userPermissions: $userPermissions');
        if (userPermissions != null) {
          _logger.d(
              '🔍 userPermissions.permissions: ${userPermissions.permissions}');
        }
      }

      // Kullanıcı rollerini kaydet - Angular'daki sessionStorage.setItem gibi
      if (userRoles != null && userRoles.userRoles.isNotEmpty) {
        await _storageService.saveUserRoles(userRoles.userRoles);
        _logger.i('👥 Kullanıcı rolleri kaydedildi: ${userRoles.userRoles}');
      } else {
        _logger.w('⚠️ Kullanıcı rolleri alınamadı veya boş!');
        _logger.d('🔍 userRoles: $userRoles');
        if (userRoles != null) {
          _logger.d('🔍 userRoles.userRoles: ${userRoles.userRoles}');
        }
      }

      // Session timer'ı başlat - Angular'daki sessionTimerService.startTimer gibi
      await _storageService.saveSessionStartTime(DateTime.now());
      _logger.i('⏰ Session timer başlatıldı');
    } catch (e) {
      _logger.e('❌ Giriş tamamlama hatası: $e');
      // Hata olsa bile devam et, kritik değil
    }
  }

  /// Başarılı giriş sonrası yönlendirme - Angular'daki routing logic gibi
  Future<void> _handleLoginSuccess() async {
    try {
      _logger.i('🎯 Giriş sonrası yönlendirme başlatılıyor...');

      _logger.i('🏠 Ana sayfaya yönlendiriliyor');
      _appRouter.router.go(AppRoutes.home);
    } catch (e) {
      _logger.e('❌ Yönlendirme hatası: $e');
      // Varsayılan olarak ana sayfaya git
      // TODO: Get.offAllNamed(AppRoutes.home) kullanılacak
      // Navigator.of(context).pushReplacementNamed(AppRoutes.home);
    }
  }

  /// Misafir olarak devam et - Angular'daki guest login gibi
  Future<void> continueAsGuest() async {
    try {
      _logger.i('👤 Misafir modu başlatılıyor...');

      // Misafir kullanıcı bilgilerini kaydet
      await _storageService.setBool('isGuest', true);
      await _storageService.setString('userRole', 'guest');

      // Ana sayfaya yönlendir
      // _appRouter.router.go(AppRoutes.home);
      _logger.i('✅ Misafir modu başlatıldı');
    } catch (e) {
      _logger.e('❌ Misafir modu hatası: $e');
      _alertService.error('Misafir modu başlatılamadı');
    }
  }

  /// Şifre sıfırlama - Angular'daki forgot password gibi
  void forgotPassword() {
    try {
      _logger.i('🔑 Şifre sıfırlama sayfasına yönlendiriliyor...');
      // TODO: Get.toNamed(AppRoutes.forgotPassword) kullanılacak
      // Navigator.of(context).pushNamed(AppRoutes.forgotPassword);
    } catch (e) {
      _logger.e('❌ Şifre sıfırlama hatası: $e');
      _alertService.error('Şifre sıfırlama sayfası açılamadı');
    }
  }

  /// Session süresi dolduğunda çağrılır - Angular'daki handleSessionExpired gibi
  void handleSessionExpired() {
    _logger.w('⏰ Session süresi doldu');
    _alertService.warning('Oturum süresi doldu. Lütfen tekrar giriş yapın.');

    // Giriş sayfasına yönlendir
    // TODO: Get.offAllNamed(AppRoutes.login) kullanılacak
    // Navigator.of(context).pushReplacementNamed(AppRoutes.login);
  }

  /// Username değişikliği - form binding için
  void updateUsername(String value) {
    _username = value;
    if (_usernameError.isNotEmpty) {
      _usernameError = '';
      notifyListeners();
    }
  }

  /// Password değişikliği - form binding için
  void updatePassword(String value) {
    _password = value;
    if (_passwordError.isNotEmpty) {
      _passwordError = '';
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _logger.i('🔚 LoginController kapatılıyor');
    super.dispose();
  }
}
