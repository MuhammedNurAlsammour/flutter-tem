import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service_shared.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

/// Ülke Service
@injectable
class CountryService extends BaseService {
  CountryService(
    HttpClientServiceShared httpClientServiceShared,
    StorageService storageService,
  ) : super(
          httpClientServiceShared,
          storageService,
          ServiceConfig(
            controller: 'Country',
            defaultActions: {
              'list': 'GetCountryList',
              'listDropbox': 'GetCountryListDropbox',
            },
          ),
          isShared: true,
        );
}
