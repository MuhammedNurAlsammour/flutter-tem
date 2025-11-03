import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

@injectable
class BannersService extends BaseService { 
  BannersService(
    HttpClientService httpClientService,
    StorageService storageService,
  ) : super(
          httpClientService,
          storageService,
          ServiceConfig(
            controller: 'Banners',
            defaultActions: {
              'list': 'GetAllBanners',
              'getById': 'GetBannersById',
            },
          ),
        );

  /// Parametresiz constructor - Test için
  BannersService.empty()
      : super(
          HttpClientService(StorageService()),
          StorageService(),
          ServiceConfig(
            controller: 'Banners',
            defaultActions: {
              'list': 'GetAllBanners',
              'getById': 'GetBannersById',
            },
          ),
        );
}
