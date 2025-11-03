import '../storage/storage_service.dart';

/// Hizmet yapılandırma ayarları
class ServiceConfig {
  final String controller;
  final Map<String, String>? defaultActions;

  ServiceConfig({
    required this.controller,
    this.defaultActions,
  });
}

/// Genel bir BaseService sınıfı
/// Not: Abstract class oldugu icin @injectable kullanilmaz
abstract class BaseService {
  final dynamic httpClientService;
  final StorageService storageService;
  final ServiceConfig config;
  final bool isShared;

  BaseService(
    this.httpClientService,
    this.storageService,
    this.config, {
    this.isShared = false,
  });

  /// Gelişmiş sayfalama ve filtreleme ile ayarlanabilir listeleme metodu
  Future<T?> read<T>({
    int? page,
    int? size,
    Map<String, dynamic>? filters,
    Map<String, String>? sort,
    String? customerId,
    String? institutionId,
    String? provinceId,
    String? titleId,
    String? employeeId,
    String? managerId,
    int? year,
    int? month,
    String? employeeInstitutionId,
    int? status,
    String? supportRequestId,
    String? startDate,
    String? endDate,
    List<int>? requestTypes,
    int? isActive,
    String? upperId,
    String? query,
    bool? passive,
    String? userId,
    String? customAction,
  }) async {
    try {
      print('📋 Liste verisi getiriliyor...');

      final queryParams = <String, dynamic>{};

      if (page != null) queryParams['Page'] = page;
      if (size != null) queryParams['Size'] = size;
      if (customerId != null) queryParams['CustomerId'] = customerId;
      if (institutionId != null) queryParams['InstitutionId'] = institutionId;
      if (isActive != null) queryParams['IsActive'] = isActive;
      if (provinceId != null) queryParams['ProvinceId'] = provinceId;
      if (titleId != null) queryParams['TitleId'] = titleId;
      if (employeeId != null) {
        queryParams['EmployeeId'] = employeeId;
        queryParams['employeeId'] = employeeId;
      }
      if (managerId != null) queryParams['managerId'] = managerId;
      if (year != null) queryParams['Year'] = year;
      if (month != null) queryParams['Month'] = month;
      if (query != null) queryParams['Query'] = query;
      if (employeeInstitutionId != null)
        queryParams['EmployeeInstitutionId'] = employeeInstitutionId;
      if (status != null) queryParams['Status'] = status;
      if (supportRequestId != null)
        queryParams['SupportRequestId'] = supportRequestId;
      if (startDate != null) queryParams['StartDate'] = startDate;
      if (endDate != null) queryParams['EndDate'] = endDate;
      if (userId != null) queryParams['UserId'] = userId;
      if (upperId != null) queryParams['upperId'] = upperId;
      if (passive != null) queryParams['Passive'] = passive;

      if (requestTypes != null && requestTypes.isNotEmpty) {
        for (int i = 0; i < requestTypes.length; i++) {
          queryParams['RequestTypes[$i]'] = requestTypes[i];
        }
      }

      if (filters != null) {
        queryParams.addAll(filters);
      }

      if (sort != null) {
        if (sort.containsKey('field')) queryParams['SortField'] = sort['field'];
        if (sort.containsKey('direction'))
          queryParams['SortDirection'] = sort['direction'];
      }

      final action =
          customAction ?? config.defaultActions?['list'] ?? 'GetList';

      final response = await httpClientService.get(
        '/${config.controller}/$action',
        queryParameters: queryParams,
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Liste başarıyla alındı');
        return response.data as T?;
      }

      print('⚠️ Liste alınamadı');
      return null;
    } catch (e) {
      print('❌ Liste getirme hatası: $e');
      return null;
    }
  }

  /// Filtreleme ile listeleme metodu
  Future<T?> readFilter<T>({
    String? id,
    String? userId,
    String? roleId,
    int? page,
    int? size,
    Map<String, dynamic>? filters,
    Map<String, String>? sort,
    String? customerId,
    String? institutionId,
    String? provinceId,
    String? countryId,
    String? employeeId,
    String? supportRequestDetailId,
    int? status,
    String? productType,
    String? startDate,
    String? endDate,
    bool useQueryParams = false,
  }) async {
    try {
      print('🔍 Filtrelenmiş liste getiriliyor...');

      final action = config.defaultActions?['listFilter'] ?? 'GetById';

      if (useQueryParams) {
        final queryParams = <String, dynamic>{};

        if (page != null) queryParams['Page'] = page;
        if (size != null) queryParams['Size'] = size;
        if (customerId != null) queryParams['CustomerId'] = customerId;
        if (institutionId != null) queryParams['InstitutionId'] = institutionId;
        if (employeeId != null) {
          queryParams['EmployeeId'] = employeeId;
          queryParams['employeeId'] = employeeId;
        }
        if (supportRequestDetailId != null)
          queryParams['SupportRequestDetailId'] = supportRequestDetailId;
        if (status != null) queryParams['status'] = status;
        if (productType != null) queryParams['productType'] = productType;
        if (startDate != null) queryParams['StartDate'] = startDate;
        if (endDate != null) queryParams['EndDate'] = endDate;

        if (filters != null) queryParams.addAll(filters);

        if (sort != null) {
          if (sort.containsKey('field'))
            queryParams['SortField'] = sort['field'];
          if (sort.containsKey('direction'))
            queryParams['SortDirection'] = sort['direction'];
        }

        final response = await httpClientService.get(
          '/${config.controller}/$action',
          queryParameters: queryParams,
        );

        return response.statusCode == 200 ? response.data as T? : null;
      } else {
        String actionPath = action;
        if (countryId != null) actionPath += '/$countryId';
        if (provinceId != null) actionPath += '/$provinceId';
        if (employeeId != null) actionPath += '/$employeeId';
        if (supportRequestDetailId != null)
          actionPath += '/$supportRequestDetailId';
        if (id != null) actionPath += '/$id';
        if (roleId != null) actionPath += '/$roleId';

        final response =
            await httpClientService.get('/${config.controller}/$actionPath');
        return response.statusCode == 200 ? response.data as T? : null;
      }
    } catch (e) {
      print('❌ Filtrelenmiş liste getirme hatası: $e');
      return null;
    }
  }

  /// ID ile listeleme metodu
  Future<T?> readId<T>({
    int? page,
    int? size,
    Map<String, dynamic>? filters,
    Map<String, String>? sort,
    String? customerId,
    String? institutionId,
    String? userId,
    String? provinceId,
    String? employeeId,
    String? supportRequestDetailId,
    int? status,
    int? productType,
    String? startDate,
    String? endDate,
    String? id,
    String? upperId,
    bool useQueryParams = false,
  }) async {
    try {
      print('🆔 ID ile liste getiriliyor...');

      final action = config.defaultActions?['listId'] ?? 'GetById';

      if (useQueryParams) {
        final queryParams = <String, dynamic>{};

        if (page != null) queryParams['Page'] = page;
        if (size != null) queryParams['Size'] = size;
        if (customerId != null) queryParams['CustomerId'] = customerId;
        if (institutionId != null) queryParams['InstitutionId'] = institutionId;
        if (userId != null) queryParams['UserId'] = userId;
        if (employeeId != null) {
          queryParams['EmployeeId'] = employeeId;
          queryParams['employeeId'] = employeeId;
        }
        if (supportRequestDetailId != null)
          queryParams['SupportRequestDetailId'] = supportRequestDetailId;
        if (status != null) {
          queryParams['status'] = status;
          queryParams['Status'] = status;
        }
        if (productType != null) queryParams['productType'] = productType;
        if (startDate != null) queryParams['StartDate'] = startDate;
        if (endDate != null) queryParams['EndDate'] = endDate;
        if (id != null) queryParams['id'] = id;
        if (upperId != null) {
          queryParams['upperId'] = upperId;
          queryParams['UpperId'] = upperId;
        }

        if (filters != null) queryParams.addAll(filters);

        if (sort != null) {
          if (sort.containsKey('field'))
            queryParams['SortField'] = sort['field'];
          if (sort.containsKey('direction'))
            queryParams['SortDirection'] = sort['direction'];
        }

        final response = await httpClientService.get(
          '/${config.controller}/$action',
          queryParameters: queryParams,
        );

        return response.statusCode == 200 ? response.data as T? : null;
      } else {
        String actionPath = action;
        if (provinceId != null) actionPath += '/$provinceId';
        if (employeeId != null) actionPath += '/$employeeId';
        if (id != null) actionPath += '/$id';

        final response =
            await httpClientService.get('/${config.controller}/$actionPath');
        return response.statusCode == 200 ? response.data as T? : null;
      }
    } catch (e) {
      print('❌ ID ile liste getirme hatası: $e');
      return null;
    }
  }

  /// Dropdown listesi getirme metodu
  Future<T?> readDropbox<T>({
    int? page,
    int? size,
    Map<String, dynamic>? filters,
    Map<String, String>? sort,
    String? customerId,
    String? institutionId,
    String? titleId,
    String? employeeId,
    String? managerId,
    int? year,
    int? month,
    String? employeeInstitutionId,
    String? provinceId,
    int? isActive,
    bool useQueryParams = true,
    String? customAction,
    String? customController,
  }) async {
    try {
      print('📋 Dropdown listesi getiriliyor...');

      final action = customAction ??
          config.defaultActions?['listDropbox'] ??
          'GetListDropbox';
      final controller = customController ?? config.controller;

      if (useQueryParams) {
        final queryParams = <String, dynamic>{};

        if (page != null) queryParams['Page'] = page;
        if (size != null) queryParams['Size'] = size;
        if (customerId != null) queryParams['CustomerId'] = customerId;
        if (institutionId != null) queryParams['InstitutionId'] = institutionId;
        if (titleId != null) queryParams['TitleId'] = titleId;
        if (employeeId != null) queryParams['EmployeeId'] = employeeId;
        if (managerId != null) queryParams['managerId'] = managerId;
        if (year != null) queryParams['Year'] = year;
        if (month != null) queryParams['Month'] = month;
        if (employeeInstitutionId != null)
          queryParams['EmployeeInstitutionId'] = employeeInstitutionId;
        if (provinceId != null) queryParams['ProvinceId'] = provinceId;
        if (isActive != null) queryParams['IsActive'] = isActive;

        if (filters != null) queryParams.addAll(filters);

        if (sort != null) {
          if (sort.containsKey('field'))
            queryParams['SortField'] = sort['field'];
          if (sort.containsKey('direction'))
            queryParams['SortDirection'] = sort['direction'];
        }

        final response = await httpClientService.get(
          '/$controller/$action',
          queryParameters: queryParams,
        );

        return response.statusCode == 200 ? response.data as T? : null;
      } else {
        String actionPath = action;
        if (provinceId != null) actionPath += '/$provinceId';
        if (employeeId != null) actionPath += '/$employeeId';

        final response =
            await httpClientService.get('/${config.controller}/$actionPath');
        return response.statusCode == 200 ? response.data as T? : null;
      }
    } catch (e) {
      print('❌ Dropdown listesi getirme hatası: $e');
      return null;
    }
  }

  /// Yeni kayıt oluşturma metodu
  Future<T?> create<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('➕ Yeni kayıt oluşturuluyor...');

      final action =
          customAction ?? config.defaultActions?['insert'] ?? 'Insert';

      final response = await httpClientService.post(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        print('✅ Kayıt başarıyla oluşturuldu');
        return response.data as T?;
      }

      print('⚠️ Kayıt oluşturulamadı');
      return null;
    } catch (e) {
      print('❌ Kayıt oluşturma hatası: $e');
      return null;
    }
  }

  /// Kayıt güncelleme metodu
  Future<T?> update<T>(
    dynamic model, {
    String? customAction,
    String? customController,
  }) async {
    try {
      print('🔄 Kayıt güncelleniyor...');

      final action =
          customAction ?? config.defaultActions?['update'] ?? 'UpdateById';
      final controller = customController ?? config.controller;

      final response = await httpClientService.put(
        '/$controller/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ Kayıt başarıyla güncellendi');
        return response.data as T?;
      }

      print('⚠️ Kayıt güncellenemedi');
      return null;
    } catch (e) {
      print('❌ Kayıt güncelleme hatası: $e');
      return null;
    }
  }

  /// Kayıt silme metodu
  Future<bool> delete({
    String? id,
    int? page,
    int? size,
    Map<String, dynamic>? filters,
    Map<String, String>? sort,
    String? customerId,
    String? institutionId,
    String? employeeId,
    bool useQueryParams = false,
    String? customAction,
  }) async {
    try {
      print('🗑️ Kayıt siliniyor...');

      final action =
          customAction ?? config.defaultActions?['delete'] ?? 'DeleteById';

      if (useQueryParams) {
        final queryParams = <String, dynamic>{};

        if (id != null) queryParams['Id'] = id;
        if (page != null) queryParams['Page'] = page;
        if (size != null) queryParams['Size'] = size;
        if (customerId != null) queryParams['CustomerId'] = customerId;
        if (institutionId != null) queryParams['InstitutionId'] = institutionId;
        if (employeeId != null) queryParams['EmployeeId'] = employeeId;

        if (filters != null) queryParams.addAll(filters);

        if (sort != null) {
          if (sort.containsKey('field'))
            queryParams['SortField'] = sort['field'];
          if (sort.containsKey('direction'))
            queryParams['SortDirection'] = sort['direction'];
        }

        final response = await httpClientService.delete(
          '/${config.controller}/$action',
          queryParameters: queryParams,
        );

        return response.statusCode == 200;
      } else {
        String actionPath = action;
        if (id != null) actionPath += '/$id';
        if (customerId != null) actionPath += '/$customerId';
        if (institutionId != null) actionPath += '/$institutionId';
        if (employeeId != null) actionPath += '/$employeeId';

        final response =
            await httpClientService.delete('/${config.controller}/$actionPath');
        return response.statusCode == 200;
      }
    } catch (e) {
      print('❌ Kayıt silme hatası: $e');
      return false;
    }
  }

  /// ID'ye göre kayıt getirme metodu (Query parametresi ile)
  Future<T?> getQueryById<T>(
    String id, {
    String? customAction,
  }) async {
    try {
      print('🔍 Kayıt getiriliyor - ID: $id');

      final action =
          customAction ?? config.defaultActions?['getQueryById'] ?? 'GetById';

      final response = await httpClientService.get(
        '/${config.controller}/$action',
        queryParameters: {'Id': id},
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Kayıt başarıyla alındı');
        return response.data as T?;
      }

      print('⚠️ Kayıt alınamadı');
      return null;
    } catch (e) {
      print('❌ Kayıt getirme hatası: $e');
      return null;
    }
  }

  /// ID'ye göre kayıt getirme metodu (Path parametresi ile)
  Future<T?> getById<T>(
    String? id, {
    String? customAction,
  }) async {
    try {
      print('🔍 Kayıt getiriliyor - ID: $id');

      final action =
          customAction ?? config.defaultActions?['getById'] ?? 'GetById';

      final response = await httpClientService.get(
        '/${config.controller}/$action${id != null ? '/$id' : ''}',
      );

      if (response.statusCode == 200 && response.data != null) {
        print('✅ Kayıt başarıyla alındı');
        return response.data as T?;
      }

      print('⚠️ Kayıt alınamadı');
      return null;
    } catch (e) {
      print('❌ Kayıt getirme hatası: $e');
      return null;
    }
  }

  /// Onaylama metodu (PUT)
  Future<T?> approve<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('✅ Onaylama işlemi yapılıyor...');

      final action =
          customAction ?? config.defaultActions?['approve'] ?? 'ApproveById';

      final response = await httpClientService.put(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ Onaylama başarılı');
        return response.data as T?;
      }

      print('⚠️ Onaylama işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ Onaylama hatası: $e');
      return null;
    }
  }

  /// Onaylama metodu (POST)
  Future<T?> approvePost<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('✅ Onaylama işlemi yapılıyor (POST)...');

      final action =
          customAction ?? config.defaultActions?['approve'] ?? 'ApproveById';

      final response = await httpClientService.post(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ Onaylama başarılı');
        return response.data as T?;
      }

      print('⚠️ Onaylama işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ Onaylama hatası: $e');
      return null;
    }
  }

  /// Reddetme metodu (PUT)
  Future<T?> reject<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('❌ Reddetme işlemi yapılıyor...');

      final action =
          customAction ?? config.defaultActions?['reject'] ?? 'RejectById';

      final response = await httpClientService.put(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ Reddetme başarılı');
        return response.data as T?;
      }

      print('⚠️ Reddetme işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ Reddetme hatası: $e');
      return null;
    }
  }

  /// Reddetme metodu (POST)
  Future<T?> rejectPost<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('❌ Reddetme işlemi yapılıyor (POST)...');

      final action =
          customAction ?? config.defaultActions?['reject'] ?? 'RejectById';

      final response = await httpClientService.post(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ Reddetme başarılı');
        return response.data as T?;
      }

      print('⚠️ Reddetme işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ Reddetme hatası: $e');
      return null;
    }
  }

  /// Genel POST metodu 1
  Future<T?> post1<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('📤 POST işlemi yapılıyor...');

      final action = customAction ?? config.defaultActions?['post1'] ?? 'post1';

      final response = await httpClientService.post(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ POST işlemi başarılı');
        return response.data as T?;
      }

      print('⚠️ POST işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ POST hatası: $e');
      return null;
    }
  }

  /// Genel POST metodu 2
  Future<T?> post2<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('📤 POST işlemi yapılıyor (2)...');

      final action = customAction ?? config.defaultActions?['post2'] ?? 'post2';

      final response = await httpClientService.post(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ POST işlemi başarılı');
        return response.data as T?;
      }

      print('⚠️ POST işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ POST hatası: $e');
      return null;
    }
  }

  /// Genel PUT metodu 1
  Future<T?> put1<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('📝 PUT işlemi yapılıyor...');

      final action = customAction ?? config.defaultActions?['put1'] ?? 'put1';

      final response = await httpClientService.put(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ PUT işlemi başarılı');
        return response.data as T?;
      }

      print('⚠️ PUT işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ PUT hatası: $e');
      return null;
    }
  }

  /// Genel PUT metodu 2
  Future<T?> put2<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('📝 PUT işlemi yapılıyor (2)...');

      final action = customAction ?? config.defaultActions?['put2'] ?? 'put2';

      final response = await httpClientService.put(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ PUT işlemi başarılı');
        return response.data as T?;
      }

      print('⚠️ PUT işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ PUT hatası: $e');
      return null;
    }
  }

  /// Genel PUT metodu 3
  Future<T?> put3<T>(
    dynamic model, {
    String? customAction,
  }) async {
    try {
      print('📝 PUT işlemi yapılıyor (3)...');

      final action = customAction ?? config.defaultActions?['put3'] ?? 'put3';

      final response = await httpClientService.put(
        '/${config.controller}/$action',
        data: model,
      );

      if (response.statusCode == 200) {
        print('✅ PUT işlemi başarılı');
        return response.data as T?;
      }

      print('⚠️ PUT işlemi başarısız');
      return null;
    } catch (e) {
      print('❌ PUT hatası: $e');
      return null;
    }
  }
}
