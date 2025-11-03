import 'package:injectable/injectable.dart';
import '../../../core/network/http_client_service.dart';
import '../../../core/storage/storage_service.dart';
import '../contracts/models/role_definition_model.dart';

@injectable
class RoleDefinitionsService {
  final HttpClientService _httpClientService;
  final StorageService _storageService;

  RoleDefinitionsService(this._httpClientService, this._storageService);

  /// Tüm rolleri getir - Angular GetRoles benzeri
  Future<Map<String, dynamic>?> getRoles({
    int page = 1,
    int pageSize = 10,
    String? search,
    bool? isActive,
  }) async {
    try {
      print('🎭 Tüm roller getiriliyor...');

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

      final response = await _httpClientService.get(
        '/Roles/GetRoles',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Roller başarıyla alındı');
        return response.data;
      }

      print('⚠️ Roller alınamadı');
      return null;
    } catch (e) {
      print('❌ Roller getirme hatası: $e');
      return null;
    }
  }

  /// ID'ye göre rol getir
  Future<RoleDefinitionModel?> getRoleById(String roleId) async {
    try {
      print('🎭 Rol getiriliyor - ID: $roleId');

      final response = await _httpClientService.get(
        '/Roles/GetRoleById',
        queryParameters: {'id': roleId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Rol başarıyla alındı');
        return RoleDefinitionModel.fromJson(response.data['result'] ?? response.data);
      }

      print('⚠️ Rol alınamadı');
      return null;
    } catch (e) {
      print('❌ Rol getirme hatası: $e');
      return null;
    }
  }

  /// Yeni rol oluştur - Angular CreateRole benzeri
  Future<Map<String, dynamic>?> createRole(RoleDefinitionModel role) async {
    try {
      print('➕ Yeni rol oluşturuluyor...');

      final response = await _httpClientService.post(
        '/Roles/CreateRole',
        data: role.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('✅ Rol başarıyla oluşturuldu');
        return response.data;
      }

      print('⚠️ Rol oluşturulamadı');
      return null;
    } catch (e) {
      print('❌ Rol oluşturma hatası: $e');
      return null;
    }
  }

  /// Rol güncelle - Angular UpdateRole benzeri
  Future<Map<String, dynamic>?> updateRole(RoleDefinitionModel role) async {
    try {
      print('🔄 Rol güncelleniyor - ID: ${role.id}');

      final response = await _httpClientService.put(
        '/Roles/UpdateRole',
        data: role.toJson(),
      );

      if (response.statusCode == 200) {
        print('✅ Rol başarıyla güncellendi');
        return response.data;
      }

      print('⚠️ Rol güncellenemedi');
      return null;
    } catch (e) {
      print('❌ Rol güncelleme hatası: $e');
      return null;
    }
  }

  /// Rol sil - Angular DeleteRole benzeri
  Future<bool> deleteRole(String roleId) async {
    try {
      print('🗑️ Rol siliniyor - ID: $roleId');

      final response = await _httpClientService.delete(
        '/Roles/DeleteRole',
        queryParameters: {'id': roleId},
      );

      if (response.statusCode == 200) {
        print('✅ Rol başarıyla silindi');
        return true;
      }

      print('⚠️ Rol silinemedi');
      return false;
    } catch (e) {
      print('❌ Rol silme hatası: $e');
      return false;
    }
  }

  /// Rol izinlerini getir - Angular RolePermissions benzeri
  Future<List<RolePermissionModel>?> getRolePermissions(String roleId) async {
    try {
      print('🔐 Rol izinleri getiriliyor - RoleID: $roleId');

      final response = await _httpClientService.get(
        '/Roles/RolePermissions',
        queryParameters: {'id': roleId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Rol izinleri başarıyla alındı');
        
        final List<dynamic> permissionsData = response.data['permissions'] ?? response.data['result'] ?? [];
        return permissionsData
            .map((json) => RolePermissionModel.fromJson(json))
            .toList();
      }

      print('⚠️ Rol izinleri alınamadı');
      return null;
    } catch (e) {
      print('❌ Rol izinleri getirme hatası: $e');
      return null;
    }
  }

  /// Role izin ata
  Future<bool> assignPermissionToRole({
    required String roleId,
    required String permissionId,
  }) async {
    try {
      print('🔐 Role izin atanıyor - RoleID: $roleId, PermissionID: $permissionId');

      final response = await _httpClientService.post(
        '/Roles/AssignPermissionToRole',
        data: {
          'roleId': roleId,
          'permissionId': permissionId,
        },
      );

      if (response.statusCode == 200) {
        print('✅ İzin başarıyla atandı');
        return true;
      }

      print('⚠️ İzin atanamadı');
      return false;
    } catch (e) {
      print('❌ İzin atama hatası: $e');
      return false;
    }
  }

  /// Rolden izin kaldır
  Future<bool> removePermissionFromRole({
    required String roleId,
    required String permissionId,
  }) async {
    try {
      print('🔐 Rolden izin kaldırılıyor - RoleID: $roleId, PermissionID: $permissionId');

      final response = await _httpClientService.delete(
        '/Roles/RemovePermissionFromRole',
        queryParameters: {
          'roleId': roleId,
          'permissionId': permissionId,
        },
      );

      if (response.statusCode == 200) {
        print('✅ İzin başarıyla kaldırıldı');
        return true;
      }

      print('⚠️ İzin kaldırılamadı');
      return false;
    } catch (e) {
      print('❌ İzin kaldırma hatası: $e');
      return false;
    }
  }

  /// Manager ID'sine göre izin isteklerini getir - Angular GetLeaveRequestsByManagerId benzeri
  Future<Map<String, dynamic>?> getLeaveRequestsByManagerId(String managerId) async {
    try {
      print('📋 Manager izin istekleri getiriliyor - ManagerID: $managerId');

      final response = await _httpClientService.get(
        '/Roles/GetLeaveRequestsByManagerId',
        queryParameters: {'id': managerId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Manager izin istekleri başarıyla alındı');
        return response.data;
      }

      print('⚠️ Manager izin istekleri alınamadı');
      return null;
    } catch (e) {
      print('❌ Manager izin istekleri getirme hatası: $e');
      return null;
    }
  }

  /// Tüm mevcut izinleri getir
  Future<List<Map<String, dynamic>>?> getAllPermissions() async {
    try {
      print('🔐 Tüm izinler getiriliyor...');

      final response = await _httpClientService.get('/Roles/GetAllPermissions');

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Tüm izinler başarıyla alındı');
        
        final List<dynamic> permissionsData = response.data['permissions'] ?? response.data['result'] ?? [];
        return permissionsData.cast<Map<String, dynamic>>();
      }

      print('⚠️ İzinler alınamadı');
      return null;
    } catch (e) {
      print('❌ İzinler getirme hatası: $e');
      return null;
    }
  }

  /// Kullanıcının sahip olduğu rolleri getir
  Future<List<RoleDefinitionModel>?> getUserRoles(String userId) async {
    try {
      print('👤 Kullanıcı rolleri getiriliyor - UserID: $userId');

      final response = await _httpClientService.get(
        '/Roles/GetUserRoles',
        queryParameters: {'userId': userId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Kullanıcı rolleri başarıyla alındı');
        
        final List<dynamic> rolesData = response.data['roles'] ?? response.data['result'] ?? [];
        return rolesData
            .map((json) => RoleDefinitionModel.fromJson(json))
            .toList();
      }

      print('⚠️ Kullanıcı rolleri alınamadı');
      return null;
    } catch (e) {
      print('❌ Kullanıcı rolleri getirme hatası: $e');
      return null;
    }
  }

  /// Roleün kullanıcılarını getir
  Future<List<Map<String, dynamic>>?> getRoleUsers(String roleId) async {
    try {
      print('👥 Rol kullanıcıları getiriliyor - RoleID: $roleId');

      final response = await _httpClientService.get(
        '/Roles/GetRoleUsers',
        queryParameters: {'roleId': roleId},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Rol kullanıcıları başarıyla alındı');
        
        final List<dynamic> usersData = response.data['users'] ?? response.data['result'] ?? [];
        return usersData.cast<Map<String, dynamic>>();
      }

      print('⚠️ Rol kullanıcıları alınamadı');
      return null;
    } catch (e) {
      print('❌ Rol kullanıcıları getirme hatası: $e');
      return null;
    }
  }

  /// Kullanıcıdan rol kaldır
  Future<bool> removeRoleFromUser({
    required String userId,
    required String roleId,
  }) async {
    try {
      print('👤 Kullanıcıdan rol kaldırılıyor - UserID: $userId, RoleID: $roleId');

      final response = await _httpClientService.delete(
        '/Roles/RemoveRoleFromUser',
        queryParameters: {
          'userId': userId,
          'roleId': roleId,
        },
      );

      if (response.statusCode == 200) {
        print('✅ Rol başarıyla kaldırıldı');
        return true;
      }

      print('⚠️ Rol kaldırılamadı');
      return false;
    } catch (e) {
      print('❌ Rol kaldırma hatası: $e');
      return false;
    }
  }

  /// Rol adının kullanılıp kullanılmadığını kontrol et
  Future<bool> isRoleNameExists(String roleName, {String? excludeRoleId}) async {
    try {
      print('🔍 Rol adı kontrol ediliyor: $roleName');

      final queryParams = <String, dynamic>{
        'roleName': roleName,
      };

      if (excludeRoleId != null) {
        queryParams['excludeRoleId'] = excludeRoleId;
      }

      final response = await _httpClientService.get(
        '/Roles/IsRoleNameExists',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        final exists = response.data['exists'] ?? false;
        print('✅ Rol adı kontrol edildi: $exists');
        return exists;
      }

      print('⚠️ Rol adı kontrol edilemedi');
      return false;
    } catch (e) {
      print('❌ Rol adı kontrol hatası: $e');
      return false;
    }
  }
} 