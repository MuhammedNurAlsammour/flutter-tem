import 'package:dio/dio.dart';
import '../../../core/services/alert_service.dart';
import 'http_client_auth_service.dart';
import 'http_client_service.dart';

/// Servis yapılandırma ayarları
class ServiceConfig {
  final String controller;
  final DefaultActions? defaultActions;

  ServiceConfig({
    required this.controller,
    this.defaultActions,
  });
}

/// Varsayılan eylemler sınıfı
class DefaultActions {
  final String? list;
  final String? listId;
  final String? listFilter;
  final String? listDropbox;
  final String? insert;
  final String? update;
  final String? delete;
  final String? getQueryById;
  final String? getById;
  final String? approve;
  final String? reject;
  final String? post1;
  final String? post2;
  final String? put1;
  final String? put2;
  final String? put3;

  DefaultActions({
    this.list,
    this.listId,
    this.listFilter,
    this.listDropbox,
    this.insert,
    this.update,
    this.delete,
    this.getQueryById,
    this.getById,
    this.approve,
    this.reject,
    this.post1,
    this.post2,
    this.put1,
    this.put2,
    this.put3,
  });
}

/// Read options sınıfı
class ReadOptions {
  final int? page;
  final int? size;
  final Map<String, dynamic>? filters;
  final SortOption? sort;
  final String? customerId;
  final String? institutionId;
  final String? provinceId;
  final String? titleId;
  final String? employeeId;
  final String? managerId;
  final int? year;
  final int? month;
  final String? employeeInstitutionId;
  final int? status;
  final String? supportRequestId;
  final String? startDate;
  final String? endDate;
  final List<int>? requestTypes;
  final int? isActive;
  final String? upperId;
  final String? query;
  final bool? passive;
  final String? userId;

  ReadOptions({
    this.page,
    this.size,
    this.filters,
    this.sort,
    this.customerId,
    this.institutionId,
    this.provinceId,
    this.titleId,
    this.employeeId,
    this.managerId,
    this.year,
    this.month,
    this.employeeInstitutionId,
    this.status,
    this.supportRequestId,
    this.startDate,
    this.endDate,
    this.requestTypes,
    this.isActive,
    this.upperId,
    this.query,
    this.passive,
    this.userId,
  });
}

/// Sıralama seçeneği
class SortOption {
  final String field;
  final String direction; // 'asc' veya 'desc'

  SortOption({
    required this.field,
    required this.direction,
  });
}

/// Delete options sınıfı
class DeleteOptions {
  final String? id;
  final int? page;
  final int? size;
  final Map<String, dynamic>? filters;
  final SortOption? sort;
  final String? customerId;
  final String? institutionId;
  final String? employeeId;

  DeleteOptions({
    this.id,
    this.page,
    this.size,
    this.filters,
    this.sort,
    this.customerId,
    this.institutionId,
    this.employeeId,
  });
}

/// Genel BaseService sınıfı
abstract class BaseService {
  final dynamic httpClientService;
  final AlertService alertService;
  final ServiceConfig config;

  BaseService({
    required this.httpClientService,
    required this.alertService,
    required this.config,
  });

  /// Listeleme metodu
  Future<T?> read<T>({
    ReadOptions? options,
    String? customAction,
  }) async {
    try {
      final params = <String, String>{};
      
      if (options != null) {
        if (options.page != null) params['Page'] = options.page.toString();
        if (options.size != null) params['Size'] = options.size.toString();
        if (options.customerId != null) params['CustomerId'] = options.customerId!;
        if (options.institutionId != null) params['InstitutionId'] = options.institutionId!;
        if (options.provinceId != null) params['ProvinceId'] = options.provinceId!;
        if (options.titleId != null) params['TitleId'] = options.titleId!;
        if (options.employeeId != null) params['EmployeeId'] = options.employeeId!;
        if (options.managerId != null) params['managerId'] = options.managerId!;
        if (options.year != null) params['Year'] = options.year.toString();
        if (options.month != null) params['Month'] = options.month.toString();
        if (options.query != null) params['Query'] = options.query!;
        if (options.employeeInstitutionId != null) params['EmployeeInstitutionId'] = options.employeeInstitutionId!;
        if (options.status != null) params['Status'] = options.status.toString();
        if (options.supportRequestId != null) params['SupportRequestId'] = options.supportRequestId!;
        if (options.startDate != null) params['StartDate'] = options.startDate!;
        if (options.endDate != null) params['EndDate'] = options.endDate!;
        if (options.userId != null) params['UserId'] = options.userId!;
        if (options.upperId != null) params['upperId'] = options.upperId!;
        if (options.passive != null) params['Passive'] = options.passive.toString();
        if (options.isActive != null) params['IsActive'] = options.isActive.toString();

        if (options.requestTypes != null) {
          for (var type in options.requestTypes!) {
            params['RequestTypes'] = type.toString();
          }
        }

        if (options.filters != null) {
          options.filters!.forEach((key, value) {
            if (value is List) {
              for (var item in value) {
                params[key] = item.toString();
              }
            } else {
              params[key] = value.toString();
            }
          });
        }

        if (options.sort != null) {
          params['SortField'] = options.sort!.field;
          params['SortDirection'] = options.sort!.direction;
        }
      }

      final queryString = params.entries
          .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
          .join('&');

      final action = customAction ?? config.defaultActions?.list ?? 'GetList';

      final result = await httpClientService.get<T>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: action,
          queryString: queryString,
        ),
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    } catch (e) {
      alertService.error('Beklenmeyen bir hata oluştu.');
      return null;
    }
  }

  /// Oluşturma metodu
  Future<TRes?> create<TReq, TRes>(
    TReq model, {
    String? customAction,
  }) async {
    try {
      final result = await httpClientService.post<TReq, TRes>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: customAction ?? config.defaultActions?.insert ?? 'Insert',
        ),
        body: model,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    } catch (e) {
      alertService.error('Beklenmeyen bir hata oluştu.');
      return null;
    }
  }

  /// Güncelleme metodu
  Future<TRes?> update<TReq, TRes>(
    TReq model, {
    String? customAction,
    String? customController,
  }) async {
    try {
      final result = await httpClientService.put<TReq, TRes>(
        requestParameter: RequestParameters(
          controller: customController ?? config.controller,
          action: customAction ?? config.defaultActions?.update ?? 'UpdateById',
        ),
        body: model,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    } catch (e) {
      alertService.error('Beklenmeyen bir hata oluştu.');
      return null;
    }
  }

  /// Silme metodu
  Future<T?> delete<T>({
    DeleteOptions? options,
    bool useQueryParams = false,
    String? customAction,
  }) async {
    try {
      String? queryString;
      String? id = options?.id;

      if (useQueryParams) {
        final params = <String, String>{};
        
        if (options != null) {
          if (options.id != null) params['Id'] = options.id!;
          if (options.page != null) params['Page'] = options.page.toString();
          if (options.size != null) params['Size'] = options.size.toString();
          if (options.customerId != null) params['CustomerId'] = options.customerId!;
          if (options.institutionId != null) params['InstitutionId'] = options.institutionId!;
          if (options.employeeId != null) params['EmployeeId'] = options.employeeId!;

          if (options.filters != null) {
            options.filters!.forEach((key, value) {
              if (value is List) {
                for (var item in value) {
                  params[key] = item.toString();
                }
              } else {
                params[key] = value.toString();
              }
            });
          }

          if (options.sort != null) {
            params['SortField'] = options.sort!.field;
            params['SortDirection'] = options.sort!.direction;
          }
        }

        queryString = params.entries
            .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
            .join('&');
      }

      final result = await httpClientService.delete<T>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: customAction ?? config.defaultActions?.delete ?? 'DeleteById',
          queryString: queryString,
        ),
        id: id,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    } catch (e) {
      alertService.error('Beklenmeyen bir hata oluştu.');
      return null;
    }
  }

  /// ID'ye göre alma metodu
  Future<T?> getById<T>(
    String? id, {
    String? customAction,
  }) async {
    try {
      final result = await httpClientService.get<T>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: customAction ?? config.defaultActions?.getById ?? 'GetById',
        ),
        id: id,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Server ile iletişim sağlanamadı lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    } catch (e) {
      alertService.error('Beklenmeyen bir hata oluştu.');
      return null;
    }
  }

  /// Onaylama metodu (PUT)
  Future<TRes?> approve<TReq, TRes>(
    TReq model, {
    String? customAction,
  }) async {
    try {
      final result = await httpClientService.put<TReq, TRes>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: customAction ?? config.defaultActions?.approve ?? 'ApproveById',
        ),
        body: model,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    }
  }

  /// Onaylama metodu (POST)
  Future<TRes?> approvePost<TReq, TRes>(
    TReq model, {
    String? customAction,
  }) async {
    try {
      final result = await httpClientService.post<TReq, TRes>(
        requestParameter: RequestParameters(
          controller: config.controller,
          action: customAction ?? config.defaultActions?.approve ?? 'ApproveById',
        ),
        body: model,
      );

      return result;
    } on DioException catch (e) {
      final errorMessage = e.response?.data?['mesajIcerik'] ??
          'Sunucu ile iletişim kurulamadı. Lütfen daha sonra tekrar deneyiniz.';
      alertService.error(errorMessage);
      return null;
    }
  }
}

