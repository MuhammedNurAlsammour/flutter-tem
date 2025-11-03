import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service_shared.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

/// İl Tanımları Service
@injectable
class ProvinceDefinitionsService extends BaseService {
  ProvinceDefinitionsService(
    HttpClientServiceShared httpClientServiceShared,
    StorageService storageService,
  ) : super(
          httpClientServiceShared,
          storageService,
          ServiceConfig(
            controller: 'Province',
            defaultActions: {
              'list': 'GetProvinceList',
              'listFilter': 'GetProvinceListAll',
              'insert': 'InsertProvince',
              'update': 'UpdateProvinceById',
            },
          ),
          isShared: true,
        );

}
