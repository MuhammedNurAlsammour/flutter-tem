import 'package:injectable/injectable.dart';
import '../../../core/network/http_client_service.dart';
import '../../../core/storage/storage_service.dart';
import '../contracts/models/customer_definition_model.dart';

@injectable
class CustomerDefinitionsService {
  final HttpClientService _httpClientService;
  final StorageService _storageService;

  CustomerDefinitionsService(this._httpClientService, this._storageService);

  /// Tüm müşterileri getir - Angular GetAllCustomers benzeri
  Future<Map<String, dynamic>?> getAllCustomers({
    int page = 1,
    int pageSize = 10,
    String? search,
    bool? isActive,
    String? province,
    String? city,
  }) async {
    try {
      print('🏢 Tüm müşteriler getiriliyor...');

      final queryParams = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
      };

      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (isActive != null) {
        queryParams['isActive'] = isActive;
      }
      if (province != null && province.isNotEmpty) {
        queryParams['province'] = province;
      }
      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }

      final response = await _httpClientService.get(
        '/Customers/GetAllCustomers',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteriler başarıyla alındı');
        return response.data;
      }

      print('⚠️ Müşteriler alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteriler getirme hatası: $e');
      return null;
    }
  }

  /// ID'ye göre müşteri getir - Angular GetCustomerById benzeri
  Future<CustomerDefinitionModel?> getCustomerById(String customerId) async {
    try {
      print('🏢 Müşteri getiriliyor - ID: $customerId');

      final response = await _httpClientService.get(
        '/Customers/GetCustomerById',
        queryParameters: {'id': customerId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteri başarıyla alındı');
        return CustomerDefinitionModel.fromJson(response.data['result'] ?? response.data);
      }

      print('⚠️ Müşteri alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri getirme hatası: $e');
      return null;
    }
  }

  /// Yeni müşteri oluştur - Angular CreateCustomer benzeri
  Future<Map<String, dynamic>?> createCustomer(CustomerDefinitionModel customer) async {
    try {
      print('➕ Yeni müşteri oluşturuluyor...');

      final response = await _httpClientService.post(
        '/Customers/CreateCustomer',
        data: customer.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('✅ Müşteri başarıyla oluşturuldu');
        return response.data;
      }

      print('⚠️ Müşteri oluşturulamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri oluşturma hatası: $e');
      return null;
    }
  }

  /// Müşteri güncelle - Angular UpdateCustomer benzeri
  Future<Map<String, dynamic>?> updateCustomer(CustomerDefinitionModel customer) async {
    try {
      print('🔄 Müşteri güncelleniyor - ID: ${customer.id}');

      final response = await _httpClientService.put(
        '/Customers/UpdateCustomer',
        data: customer.toJson(),
      );

      if (response.statusCode == 200) {
        print('✅ Müşteri başarıyla güncellendi');
        return response.data;
      }

      print('⚠️ Müşteri güncellenemedi');
      return null;
    } catch (e) {
      print('❌ Müşteri güncelleme hatası: $e');
      return null;
    }
  }

  /// Müşteri sil - Angular RemoveCustomer benzeri
  Future<bool> removeCustomer(String customerId) async {
    try {
      print('🗑️ Müşteri siliniyor - ID: $customerId');

      final response = await _httpClientService.delete(
        '/Customers/RemoveCustomer',
        queryParameters: {'id': customerId},
      );

      if (response.statusCode == 200) {
        print('✅ Müşteri başarıyla silindi');
        return true;
      }

      print('⚠️ Müşteri silinemedi');
      return false;
    } catch (e) {
      print('❌ Müşteri silme hatası: $e');
      return false;
    }
  }

  /// Müşterinin kurumlarını getir
  Future<List<Map<String, dynamic>>?> getCustomerInstitutions(String customerId) async {
    try {
      print('🏢 Müşteri kurumları getiriliyor - CustomerID: $customerId');

      final response = await _httpClientService.get(
        '/Customers/GetCustomerInstitutions',
        queryParameters: {'customerId': customerId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteri kurumları başarıyla alındı');
        
        final List<dynamic> institutionsData = response.data['institutions'] ?? response.data['result'] ?? [];
        return institutionsData.cast<Map<String, dynamic>>();
      }

      print('⚠️ Müşteri kurumları alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri kurumları getirme hatası: $e');
      return null;
    }
  }

  /// Müşterinin kullanıcılarını getir
  Future<List<Map<String, dynamic>>?> getCustomerUsers(String customerId) async {
    try {
      print('👥 Müşteri kullanıcıları getiriliyor - CustomerID: $customerId');

      final response = await _httpClientService.get(
        '/Customers/GetCustomerUsers',
        queryParameters: {'customerId': customerId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteri kullanıcıları başarıyla alındı');
        
        final List<dynamic> usersData = response.data['users'] ?? response.data['result'] ?? [];
        return usersData.cast<Map<String, dynamic>>();
      }

      print('⚠️ Müşteri kullanıcıları alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri kullanıcıları getirme hatası: $e');
      return null;
    }
  }

  /// Müşteri adının kullanılıp kullanılmadığını kontrol et
  Future<bool> isCustomerNameExists(String customerName, {String? excludeCustomerId}) async {
    try {
      print('🔍 Müşteri adı kontrol ediliyor: $customerName');

      final queryParams = <String, dynamic>{
        'customerName': customerName,
      };

      if (excludeCustomerId != null) {
        queryParams['excludeCustomerId'] = excludeCustomerId;
      }

      final response = await _httpClientService.get(
        '/Customers/IsCustomerNameExists',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        final exists = response.data['exists'] ?? false;
        print('✅ Müşteri adı kontrol edildi: $exists');
        return exists;
      }

      print('⚠️ Müşteri adı kontrol edilemedi');
      return false;
    } catch (e) {
      print('❌ Müşteri adı kontrol hatası: $e');
      return false;
    }
  }

  /// Vergi numarasının kullanılıp kullanılmadığını kontrol et
  Future<bool> isTaxNumberExists(String taxNumber, {String? excludeCustomerId}) async {
    try {
      print('🔍 Vergi numarası kontrol ediliyor: $taxNumber');

      final queryParams = <String, dynamic>{
        'taxNumber': taxNumber,
      };

      if (excludeCustomerId != null) {
        queryParams['excludeCustomerId'] = excludeCustomerId;
      }

      final response = await _httpClientService.get(
        '/Customers/IsTaxNumberExists',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        final exists = response.data['exists'] ?? false;
        print('✅ Vergi numarası kontrol edildi: $exists');
        return exists;
      }

      print('⚠️ Vergi numarası kontrol edilemedi');
      return false;
    } catch (e) {
      print('❌ Vergi numarası kontrol hatası: $e');
      return false;
    }
  }

  /// Müşteri aktif/pasif durumunu değiştir
  Future<bool> toggleCustomerStatus(String customerId, bool isActive) async {
    try {
      print('🔄 Müşteri durumu değiştiriliyor - ID: $customerId, Active: $isActive');

      final response = await _httpClientService.put(
        '/Customers/ToggleCustomerStatus',
        data: {
          'customerId': customerId,
          'isActive': isActive,
        },
      );

      if (response.statusCode == 200) {
        print('✅ Müşteri durumu başarıyla değiştirildi');
        return true;
      }

      print('⚠️ Müşteri durumu değiştirilemedi');
      return false;
    } catch (e) {
      print('❌ Müşteri durumu değiştirme hatası: $e');
      return false;
    }
  }

  /// Müşteri istatistiklerini getir
  Future<Map<String, dynamic>?> getCustomerStatistics(String customerId) async {
    try {
      print('📊 Müşteri istatistikleri getiriliyor - CustomerID: $customerId');

      final response = await _httpClientService.get(
        '/Customers/GetCustomerStatistics',
        queryParameters: {'customerId': customerId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteri istatistikleri başarıyla alındı');
        return response.data;
      }

      print('⚠️ Müşteri istatistikleri alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri istatistikleri getirme hatası: $e');
      return null;
    }
  }

  /// Müşteri arama (gelişmiş)
  Future<Map<String, dynamic>?> searchCustomers({
    String? searchTerm,
    String? province,
    String? city,
    bool? isActive,
    String? taxOffice,
    int page = 1,
    int pageSize = 10,
    String? sortField,
    String? sortDirection,
  }) async {
    try {
      print('🔍 Müşteri arama yapılıyor...');

      final queryParams = <String, dynamic>{
        'page': page,
        'pageSize': pageSize,
      };

      if (searchTerm != null && searchTerm.isNotEmpty) {
        queryParams['searchTerm'] = searchTerm;
      }
      if (province != null && province.isNotEmpty) {
        queryParams['province'] = province;
      }
      if (city != null && city.isNotEmpty) {
        queryParams['city'] = city;
      }
      if (isActive != null) {
        queryParams['isActive'] = isActive;
      }
      if (taxOffice != null && taxOffice.isNotEmpty) {
        queryParams['taxOffice'] = taxOffice;
      }
      if (sortField != null && sortField.isNotEmpty) {
        queryParams['sortField'] = sortField;
      }
      if (sortDirection != null && sortDirection.isNotEmpty) {
        queryParams['sortDirection'] = sortDirection;
      }

      final response = await _httpClientService.get(
        '/Customers/SearchCustomers',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Müşteri arama sonuçları başarıyla alındı');
        return response.data;
      }

      print('⚠️ Müşteri arama sonuçları alınamadı');
      return null;
    } catch (e) {
      print('❌ Müşteri arama hatası: $e');
      return null;
    }
  }

  /// Müşteriyi favori olarak işaretle/kaldır
  Future<bool> toggleCustomerFavorite(String customerId, bool isFavorite) async {
    try {
      print('⭐ Müşteri favori durumu değiştiriliyor - ID: $customerId, Favorite: $isFavorite');

      final response = await _httpClientService.put(
        '/Customers/ToggleCustomerFavorite',
        data: {
          'customerId': customerId,
          'isFavorite': isFavorite,
        },
      );

      if (response.statusCode == 200) {
        print('✅ Müşteri favori durumu başarıyla değiştirildi');
        return true;
      }

      print('⚠️ Müşteri favori durumu değiştirilemedi');
      return false;
    } catch (e) {
      print('❌ Müşteri favori durumu değiştirme hatası: $e');
      return false;
    }
  }
} 