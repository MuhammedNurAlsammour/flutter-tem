import 'package:injectable/injectable.dart';
import '../../../core/network/http_client_service.dart';
import '../../../core/storage/storage_service.dart';
import '../../../core/services/base_service.dart';
import '../contracts/models/user_definition_model.dart';

@injectable
class UserDefinitionsService extends BaseService {
  UserDefinitionsService(
    HttpClientService httpClientService,
    StorageService storageService,
  ) : super(
          httpClientService,
          storageService,
          ServiceConfig(
            controller: 'User',
            defaultActions: {
              'list': 'GetAllUsers',
              'update': 'UpdateEmployeeUserId',
              'getById': 'GetUserById',
              'insert': 'CreateUser',
              'delete': 'DeleteUser',
            },
          ),
        );

} 