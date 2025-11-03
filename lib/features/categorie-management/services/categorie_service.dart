import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

@injectable
class CategorieService extends BaseService {
  CategorieService(
    HttpClientService httpClientService,
    StorageService storageService,
  ) : super(
          httpClientService,
          storageService,
          ServiceConfig(
            controller: 'categories',
            defaultActions: {
              'list': 'GetAllcategories',
              'getById': 'GetByIdcategories',
            },
          ),
        );

  /// Parametresiz constructor - Test için
  CategorieService.empty()
      : super(
          HttpClientService(StorageService()),
          StorageService(),
          ServiceConfig(
            controller: 'categories',
            defaultActions: {
              'list': 'GetAllcategories',
              'getById': 'GetByIdcategories',
            },
          ),
        );

  /// Kategorileri listeleme - Sadece GET
  Future<Map<String, dynamic>?> list() async {
    return await read<Map<String, dynamic>>();
  }

  /// ID'ye göre kategori getirme - Sadece GET
  Future<Map<String, dynamic>?> getCategoryById(String categoryId) async {
    return await getById<Map<String, dynamic>>(categoryId);
  }

  /// Filtrelenmiş kategoriler - Sadece GET
  Future<Map<String, dynamic>?> getFiltered({
    String? parentId,
    bool? isActive,
    int? page,
    int? size,
  }) async {
    return await read<Map<String, dynamic>>(
      filters: {
        if (parentId != null) 'parentId': parentId,
        if (isActive != null) 'isActive': isActive,
      },
      page: page,
      size: size,
    );
  }
}
