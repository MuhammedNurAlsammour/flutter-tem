import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../storage/storage_service.dart';
import '../config/environment.dart' as app_env;

@singleton
class HttpClientServiceShared {
  late final Dio _dio;
  final Logger _logger = Logger();
  final StorageService _storageService;

  HttpClientServiceShared(this._storageService) {
    _dio = Dio(BaseOptions(
      baseUrl: app_env.Environment.sharedApiUrl,
      connectTimeout: app_env.Environment.connectTimeout,
      receiveTimeout: app_env.Environment.receiveTimeout,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    _setupInterceptors();
  }

  void _setupInterceptors() {
    _dio.interceptors.addAll([
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 90,
      ),
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Başlığa token ekle
          final token = await _storageService.getAccessToken();
          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            // Token süresi dolmuş durumunda token'ı temizle
            await _storageService.clearToken();
            _logger.w('Token süresi doldu, depolama temizlendi');
          }
          handler.next(error);
        },
      ),
    ]);
  }

  // GET İsteği
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? baseUrl,
  }) async {
    try {
      final response = await _dio.get<T>(
        baseUrl != null ? '$baseUrl$path' : path,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      _logger.e('GET Hatası: $e');
      rethrow;
    }
  }

  // POST İsteği
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? baseUrl,
  }) async {
    try {
      final response = await _dio.post<T>(
        baseUrl != null ? '$baseUrl$path' : path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      _logger.e('POST Hatası: $e');
      rethrow;
    }
  }

  // PUT İsteği
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? baseUrl,
  }) async {
    try {
      final response = await _dio.put<T>(
        baseUrl != null ? '$baseUrl$path' : path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      _logger.e('PUT Hatası: $e');
      rethrow;
    }
  }

  // DELETE İsteği
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    String? baseUrl,
    String? id,
    String? userId,
  }) async {
    try {
      String finalPath = path;
      if (id != null) {
        finalPath = '$path/$id';
        if (userId != null && userId.trim().isNotEmpty) {
          finalPath = '$finalPath/$userId';
        }
      }

      final response = await _dio.delete<T>(
        baseUrl != null ? '$baseUrl$finalPath' : finalPath,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
      return response;
    } catch (e) {
      _logger.e('DELETE Hatası: $e');
      rethrow;
    }
  }

  // Özel istek - Angular service benzeri
  Future<Response<T>> request<T>(RequestParameters requestParameters) async {
    try {
      final url = requestParameters.buildUrl(app_env.Environment.baseUrl);
      
      final options = Options(
        headers: requestParameters.headers,
      );

      final response = await _dio.get<T>(url, options: options);
      return response;
    } catch (e) {
      _logger.e('İstek Hatası: $e');
      rethrow;
    }
  }
}

class RequestParameters {
  final String? controller;
  final String? action;
  final String? queryString;
  final Map<String, String>? headers;
  final String? baseUrl;
  final String? fullEndPoint;

  RequestParameters({
    this.controller,
    this.action,
    this.queryString,
    this.headers,
    this.baseUrl,
    this.fullEndPoint,
  });

  String buildUrl(String defaultBaseUrl) {
    if (fullEndPoint != null) {
      return fullEndPoint! + (queryString != null ? '?$queryString' : '');
    }
    
    final base = baseUrl ?? defaultBaseUrl;
    final path = controller != null 
        ? (action != null ? '$controller/$action' : controller!)
        : '';
    
    return '$base/$path' + (queryString != null ? '?$queryString' : '');
  }
} 