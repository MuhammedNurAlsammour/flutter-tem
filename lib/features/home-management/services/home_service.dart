import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

@injectable
class HomeService extends BaseService {
  HomeService(
    HttpClientService httpClientService,
    StorageService storageService,
  ) : super(
          httpClientService,
          storageService,
          ServiceConfig(
            controller: 'Home',
            defaultActions: {
              'list': 'GetAllHome',
              'getById': 'GetHomeById',
            },
          ),
        );

  /// Parametresiz constructor - Test için
  HomeService.empty()
      : super(
          HttpClientService(StorageService()),
          StorageService(),
          ServiceConfig(
            controller: 'Home',
            defaultActions: {
              'list': 'GetAllHome',
              'getById': 'GetHomeById',
            },
          ),
        );
}
