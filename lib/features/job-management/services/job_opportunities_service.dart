import 'package:injectable/injectable.dart';

import '../../../core/network/http_client_service_shared.dart';
import '../../../core/services/base_service.dart';
import '../../../core/storage/storage_service.dart';

/// İş İlanları Service
@injectable
class JobOpportunitiesService extends BaseService {
  JobOpportunitiesService(
    HttpClientServiceShared httpClientServiceShared,
    StorageService storageService,
  ) : super(
          httpClientServiceShared,
          storageService,
          ServiceConfig(
            controller: 'JobOpportunities',
            defaultActions: {
              'list': 'GetAllJobOpportunities',
              'getById': 'GetByIdJobOpportunities',
              'getDropboxes': 'GetAllDropboxesJobOpportunities',
              'insert': 'CreateJobOpportunities',
              'update': 'UpdateJobOpportunities',
              'updateStatus': 'UpdateJobOpportunityStatus',
              'bulkApprove': 'BulkApproveJobOpportunities',
            },
          ),
          isShared: true,
        );
}
