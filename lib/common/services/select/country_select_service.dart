import '../../../core/services/alert_service.dart';
import '../Auth/base_service.dart';
import '../Auth/http_client_auth_service.dart';

/// Ülke seçim servisi
class CountrySelectService extends BaseService {
  CountrySelectService({
    required HttpClientAuthService httpClientService,
    required AlertService alertService,
  }) : super(
          httpClientService: httpClientService,
          alertService: alertService,
          config: ServiceConfig(
            controller: 'Country',
            defaultActions: DefaultActions(
              list: 'GetCountryList',
              insert: 'InsertCountry',
              update: 'UpdateCountryById',
              listDropbox: 'GetCountryListAll',
            ),
          ),
        );

  /// Tüm ülkeleri dropdown için al
  Future<T?> getCountryListAll<T>({
    ReadOptions? options,
  }) async {
    return await read<T>(
      options: options,
      customAction: config.defaultActions?.listDropbox,
    );
  }

  /// Ülkeleri al
  Future<T?> getCountryList<T>({
    ReadOptions? options,
  }) async {
    return await read<T>(options: options);
  }

  /// Yeni ülke ekle
  Future<TRes?> insertCountry<TReq, TRes>(TReq model) async {
    return await create<TReq, TRes>(model);
  }

  /// Ülkeyi güncelle
  Future<TRes?> updateCountry<TReq, TRes>(TReq model) async {
    return await update<TReq, TRes>(model);
  }
}
