import '../../../core/services/alert_service.dart';
import '../Auth/base_service.dart';
import '../Auth/http_client_auth_service.dart';

/// İlçe seçim servisi
class DistrictSelectService extends BaseService {
  DistrictSelectService({
    required HttpClientAuthService httpClientService,
    required AlertService alertService,
  }) : super(
          httpClientService: httpClientService,
          alertService: alertService,
          config: ServiceConfig(
            controller: 'District',
            defaultActions: DefaultActions(
              listDropbox: 'GetDistrictListAll',
            ),
          ),
        );

  /// Tüm ilçeleri dropdown için al
  Future<T?> getDistrictListAll<T>({
    ReadOptions? options,
  }) async {
    return await read<T>(
      options: options,
      customAction: config.defaultActions?.listDropbox,
    );
  }

  /// İle göre ilçeleri al
  Future<T?> getDistrictsByProvinceId<T>(String provinceId) async {
    return await read<T>(
      options: ReadOptions(provinceId: provinceId),
      customAction: config.defaultActions?.listDropbox,
    );
  }
}
