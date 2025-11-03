// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BannerResult _$BannerResultFromJson(Map<String, dynamic> json) => BannerResult(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      message: json['message'] as String?,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
      totalCount: (json['totalCount'] as num?)?.toInt(),
      banners: (json['banners'] as List<dynamic>)
          .map((e) => BannerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BannerResultToJson(BannerResult instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'message': instance.message,
      'timestamp': instance.timestamp?.toIso8601String(),
      'totalCount': instance.totalCount,
      'banners': instance.banners,
    };

OperationResult _$OperationResultFromJson(Map<String, dynamic> json) =>
    OperationResult(
      referenceId: (json['referenceId'] as num?)?.toInt(),
      messageTitle: json['messageTitle'] as String?,
      messageContent: json['messageContent'] as String?,
      messageDetail: json['messageDetail'] as String?,
      result: (json['result'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OperationResultToJson(OperationResult instance) =>
    <String, dynamic>{
      'referenceId': instance.referenceId,
      'messageTitle': instance.messageTitle,
      'messageContent': instance.messageContent,
      'messageDetail': instance.messageDetail,
      'result': instance.result,
    };

BannerResponse _$BannerResponseFromJson(Map<String, dynamic> json) =>
    BannerResponse(
      result: BannerResult.fromJson(json['result'] as Map<String, dynamic>),
      operationResult: json['operationResult'] == null
          ? null
          : OperationResult.fromJson(
              json['operationResult'] as Map<String, dynamic>),
      refId: json['refId'] as String?,
      operationStatus: json['operationStatus'] as bool?,
      statusCode: (json['statusCode'] as num?)?.toInt(),
    );

Map<String, dynamic> _$BannerResponseToJson(BannerResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
      'operationResult': instance.operationResult,
      'refId': instance.refId,
      'operationStatus': instance.operationStatus,
      'statusCode': instance.statusCode,
    };
