import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';

import '../contracts/responses/employee_response.dart';
import '../../../core/config/environment.dart' as app_env;
import '../../../core/network/http_client_service.dart';

/// Personel servisi - Angular'daki PersonnelsService gibi
/// Kullanıcı personel bilgilerini yönetir
@singleton
class PersonnelService {
  final HttpClientService _httpClient;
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

  PersonnelService(this._httpClient) {
    _logger.i('🔧 PersonnelService başlatıldı');
  }

  /// Personel bilgilerini ID ile oku - Angular'daki readId gibi
  Future<EmployeeResponse?> readId(String userId) async {
    try {
      _logger.i('👤 Personel bilgileri okunuyor...');
      _logger.d('🆔 User ID: $userId');

      final response = await _httpClient.get(
        '/Personnels/$userId',
        baseUrl: app_env.Environment.sharedApiUrl,
      );

      _logger.i('📥 Personel bilgileri yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');
      _logger.d('📄 Yanıt verisi: ${response.data}');

      if (response.statusCode == 200 && response.data != null) {
        final employeeResponse = EmployeeResponse.fromJson(response.data);
        _logger.i('✅ Personel bilgileri başarıyla alındı');
        return employeeResponse;
      } else {
        _logger.w(
            '⚠️ Personel bilgileri alınamadı - Durum Kodu: ${response.statusCode}');
        return null;
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Personel bilgileri alma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return null;
    }
  }

  /// Personel listesini filtre ile oku
  Future<List<EmployeeResponse>> readFilter(
      Map<String, dynamic> filters) async {
    try {
      _logger.i('📋 Personel listesi filtreleniyor...');
      _logger.d('🔍 Filtreler: $filters');

      final response = await _httpClient.post(
        '/Personnels/Filter',
        data: filters,
        baseUrl: app_env.Environment.sharedApiUrl,
      );

      _logger.i('📥 Personel listesi yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> dataList = response.data as List<dynamic>;
        final employees =
            dataList.map((json) => EmployeeResponse.fromJson(json)).toList();

        _logger.i('✅ ${employees.length} personel bilgisi alındı');
        return employees;
      } else {
        _logger.w(
            '⚠️ Personel listesi alınamadı - Durum Kodu: ${response.statusCode}');
        return [];
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Personel listesi alma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return [];
    }
  }

  /// Personel bilgilerini güncelle
  Future<bool> updateEmployee(
      String userId, Map<String, dynamic> employeeData) async {
    try {
      _logger.i('📝 Personel bilgileri güncelleniyor...');
      _logger.d('🆔 User ID: $userId');
      _logger.d('📋 Güncellenecek veriler: $employeeData');

      final response = await _httpClient.put(
        '/Personnels/$userId',
        data: employeeData,
        baseUrl: app_env.Environment.sharedApiUrl,
      );

      _logger.i('📥 Personel güncelleme yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200) {
        _logger.i('✅ Personel bilgileri başarıyla güncellendi');
        return true;
      } else {
        _logger.w(
            '⚠️ Personel güncelleme başarısız - Durum Kodu: ${response.statusCode}');
        return false;
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Personel güncelleme hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return false;
    }
  }

  /// Personel bilgilerini oluştur
  Future<bool> createEmployee(Map<String, dynamic> employeeData) async {
    try {
      _logger.i('➕ Yeni personel oluşturuluyor...');
      _logger.d('📋 Personel verileri: $employeeData');

      final response = await _httpClient.post(
        '/Personnels',
        data: employeeData,
        baseUrl: app_env.Environment.sharedApiUrl,
      );

      _logger.i('📥 Personel oluşturma yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 201 || response.statusCode == 200) {
        _logger.i('✅ Yeni personel başarıyla oluşturuldu');
        return true;
      } else {
        _logger.w(
            '⚠️ Personel oluşturma başarısız - Durum Kodu: ${response.statusCode}');
        return false;
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Personel oluşturma hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return false;
    }
  }

  /// Personel bilgilerini sil
  Future<bool> deleteEmployee(String userId) async {
    try {
      _logger.i('🗑️ Personel siliniyor...');
      _logger.d('🆔 User ID: $userId');

      final response = await _httpClient.delete(
        '/Personnels/$userId',
        baseUrl: app_env.Environment.sharedApiUrl,
      );

      _logger.i('📥 Personel silme yanıtı alındı');
      _logger.d('📊 Durum Kodu: ${response.statusCode}');

      if (response.statusCode == 200 || response.statusCode == 204) {
        _logger.i('✅ Personel başarıyla silindi');
        return true;
      } else {
        _logger.w(
            '⚠️ Personel silme başarısız - Durum Kodu: ${response.statusCode}');
        return false;
      }
    } catch (e, stackTrace) {
      _logger.e('❌ Personel silme hatası: $e');
      _logger.d('📍 Stack Trace: $stackTrace');
      return false;
    }
  }
}
