import 'package:json_annotation/json_annotation.dart';

part 'base_response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class BaseResponse<T> {
  final bool success;
  final String? message;
  final T? data;
  final List<String>? errors;
  final int? totalCount;
  final int? currentPage;
  final int? pageSize;

  BaseResponse({
    required this.success,
    this.message,
    this.data,
    this.errors,
    this.totalCount,
    this.currentPage,
    this.pageSize,
  });

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) =>
      _$BaseResponseFromJson(json, fromJsonT);

  Map<String, dynamic> toJson(Object Function(T value) toJsonT) =>
      _$BaseResponseToJson(this, toJsonT);

  // Helper methods
  bool get isSuccess => success;
  bool get hasData => data != null;
  bool get hasErrors => errors != null && errors!.isNotEmpty;
  String get errorMessage => hasErrors ? errors!.join(', ') : '';
}

@JsonSerializable()
class ApiResponse {
  final bool success;
  final String? message;
  final dynamic data;
  final List<String>? errors;

  ApiResponse({
    required this.success,
    this.message,
    this.data,
    this.errors,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApiResponseToJson(this);

  factory ApiResponse.success({
    String? message,
    dynamic data,
  }) =>
      ApiResponse(
        success: true,
        message: message,
        data: data,
      );

  factory ApiResponse.error({
    required String message,
    List<String>? errors,
  }) =>
      ApiResponse(
        success: false,
        message: message,
        errors: errors,
      );
} 