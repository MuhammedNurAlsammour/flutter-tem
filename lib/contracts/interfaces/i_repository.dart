import '../models/base_response.dart';

abstract class IRepository<T, TId> {
  Future<BaseResponse<List<T>>> getAll({
    int page = 1,
    int pageSize = 20,
    String? search,
    Map<String, dynamic>? filters,
  });

  Future<BaseResponse<T>> getById(TId id);

  Future<BaseResponse<T>> create(T entity);

  Future<BaseResponse<T>> update(TId id, T entity);

  Future<BaseResponse<bool>> delete(TId id);

  Future<BaseResponse<List<T>>> search(String query, {
    int page = 1,
    int pageSize = 20,
  });
}

abstract class IAuthRepository {
  Future<BaseResponse<dynamic>> login(String username, String password);
  Future<BaseResponse<dynamic>> logout();
  Future<BaseResponse<dynamic>> refreshToken();
  Future<BaseResponse<dynamic>> forgotPassword(String email);
  Future<BaseResponse<dynamic>> resetPassword(String token, String newPassword);
  Future<BaseResponse<dynamic>> changePassword(String oldPassword, String newPassword);
  Future<BaseResponse<dynamic>> getProfile();
  Future<BaseResponse<dynamic>> updateProfile(Map<String, dynamic> data);
}

abstract class IUserRepository extends IRepository<dynamic, String> {
  Future<BaseResponse<List<String>>> getUserPermissions(String userId);
  Future<BaseResponse<List<String>>> getUserRoles(String userId);
  Future<BaseResponse<bool>> updateUserStatus(String userId, String status);
}

abstract class ICacheRepository<T> {
  Future<T?> get(String key);
  Future<void> set(String key, T value, {Duration? expiry});
  Future<void> remove(String key);
  Future<void> clear();
  Future<bool> exists(String key);
}

abstract class IFileRepository {
  Future<BaseResponse<String>> upload(String filePath);
  Future<BaseResponse<List<String>>> uploadMultiple(List<String> filePaths);
  Future<BaseResponse<bool>> delete(String fileUrl);
  Future<BaseResponse<String>> download(String fileUrl, String savePath);
} 