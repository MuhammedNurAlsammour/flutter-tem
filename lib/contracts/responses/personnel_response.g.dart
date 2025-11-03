// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personnel_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonnelResponse _$PersonnelResponseFromJson(Map<String, dynamic> json) =>
    PersonnelResponse(
      success: json['success'] as bool,
      message: json['message'] as String?,
      result: json['result'] == null
          ? null
          : PersonnelModel.fromJson(json['result'] as Map<String, dynamic>),
      errors:
          (json['errors'] as List<dynamic>?)?.map((e) => e as String).toList(),
      statusCode: (json['statusCode'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PersonnelResponseToJson(PersonnelResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'result': instance.result,
      'errors': instance.errors,
      'statusCode': instance.statusCode,
    };

PersonnelListResponse _$PersonnelListResponseFromJson(
        Map<String, dynamic> json) =>
    PersonnelListResponse(
      success: json['success'] as bool,
      message: json['message'] as String?,
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => PersonnelModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      errors:
          (json['errors'] as List<dynamic>?)?.map((e) => e as String).toList(),
      statusCode: (json['statusCode'] as num?)?.toInt(),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      currentPage: (json['currentPage'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
      hasNext: json['hasNext'] as bool?,
      hasPrevious: json['hasPrevious'] as bool?,
    );

Map<String, dynamic> _$PersonnelListResponseToJson(
        PersonnelListResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
      'result': instance.result,
      'errors': instance.errors,
      'statusCode': instance.statusCode,
      'totalCount': instance.totalCount,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'hasNext': instance.hasNext,
      'hasPrevious': instance.hasPrevious,
    };
