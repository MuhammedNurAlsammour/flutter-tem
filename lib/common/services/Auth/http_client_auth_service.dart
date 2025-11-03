import 'package:dio/dio.dart';

import 'http_client_service.dart';

/// HTTP Client Auth servisi - Authentication API istekleri için kullanılır
class HttpClientAuthService {
  final Dio _dio;
  final String _authApiUrl;

  HttpClientAuthService({
    required Dio dio,
    required String authApiUrl,
  })  : _dio = dio,
        _authApiUrl = authApiUrl;

  /// URL oluşturma metodu
  String _buildUrl(RequestParameters requestParameter) {
    final baseUrl = requestParameter.baseUrl ?? _authApiUrl;
    final controller = requestParameter.controller ?? '';
    final action =
        requestParameter.action != null ? '/${requestParameter.action}' : '';
    return '$baseUrl/$controller$action';
  }

  /// GET isteği
  Future<T> get<T>({
    required RequestParameters requestParameter,
    String? id,
  }) async {
    String url;

    if (requestParameter.fullEndPoint != null) {
      url = requestParameter.fullEndPoint!;
    } else {
      url = _buildUrl(requestParameter);
      if (id != null) {
        url += '/$id';
      }
      if (requestParameter.queryString != null) {
        url += '?${requestParameter.queryString}';
      }
    }

    final response = await _dio.get<T>(
      url,
      options: Options(
        headers: requestParameter.headers,
      ),
    );

    return response.data as T;
  }

  /// POST isteği
  Future<TRes> post<TReq, TRes>({
    required RequestParameters requestParameter,
    required TReq body,
  }) async {
    String url;

    if (requestParameter.fullEndPoint != null) {
      url = requestParameter.fullEndPoint!;
    } else {
      url = _buildUrl(requestParameter);
      if (requestParameter.queryString != null) {
        url += '?${requestParameter.queryString}';
      }
    }

    final response = await _dio.post<TRes>(
      url,
      data: body,
      options: Options(
        headers: requestParameter.headers,
      ),
    );

    return response.data as TRes;
  }

  /// PUT isteği
  Future<TRes> put<TReq, TRes>({
    required RequestParameters requestParameter,
    required TReq body,
    String? id,
  }) async {
    String url;

    if (requestParameter.fullEndPoint != null) {
      url = requestParameter.fullEndPoint!;
    } else {
      url = _buildUrl(requestParameter);
      if (id != null) {
        url += '/$id';
      }
      if (requestParameter.queryString != null) {
        url += '?${requestParameter.queryString}';
      }
    }

    final response = await _dio.put<TRes>(
      url,
      data: body,
      options: Options(
        headers: requestParameter.headers,
      ),
    );

    return response.data as TRes;
  }

  /// DELETE isteği
  Future<T> delete<T>({
    required RequestParameters requestParameter,
    String? id,
    String? userId,
  }) async {
    String url;

    if (requestParameter.fullEndPoint != null) {
      url = requestParameter.fullEndPoint!;
    } else {
      url = _buildUrl(requestParameter);

      if (id != null) {
        url += '/$id';
        if (userId != null && userId.trim().isNotEmpty) {
          url += '/$userId';
        }
      }

      if (requestParameter.queryString != null) {
        url += '?${requestParameter.queryString}';
      }
    }

    final response = await _dio.delete<T>(
      url,
      options: Options(
        headers: requestParameter.headers,
      ),
    );

    return response.data as T;
  }
}
