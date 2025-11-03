import '../../../core/services/alert_service.dart';
import '../Auth/base_service.dart';
import '../Auth/http_client_auth_service.dart';

/// İl seçim servisi
class ProvinceSelectService extends BaseService {
  ProvinceSelectService({
    required HttpClientAuthService httpClientService,
    required AlertService alertService,
  }) : super(
          httpClientService: httpClientService,
          alertService: alertService,
          config: ServiceConfig(
            controller: 'Province',
            defaultActions: DefaultActions(
              list: 'GetProvinceList',
              listDropbox: 'GetProvinceListDropBox',
              listId: 'GetProvinceListAll', // Ülke ID'ye göre alma eylemi
            ),
          ),
        );

  /// İl listesini al
  Future<T?> getProvinceList<T>({
    ReadOptions? options,
  }) async {
    return await read<T>(options: options);
  }

  /// Tüm illeri dropdown için al
  Future<T?> getProvinceListDropBox<T>({
    ReadOptions? options,
  }) async {
    return await read<T>(
      options: options,
      customAction: config.defaultActions?.listDropbox,
    );
  }

  /// Ülke ID'ye göre illeri al
  Future<T?> getProvincesByCountryId<T>(String countryId) async {
    return await read<T>(
      options: ReadOptions(upperId: countryId),
      customAction: config.defaultActions?.listId,
    );
  }

  /// İlleri al (async/await pattern)
  Future<List<T>> getProvinces<T>() async {
    try {
      final response = await getProvinceListDropBox<Map<String, dynamic>>();

      if (response != null && response['result'] != null) {
        final List<dynamic> results = response['result'] as List<dynamic>;
        return results.cast<T>();
      }

      return [];
    } catch (error) {
      return [];
    }
  }
}
