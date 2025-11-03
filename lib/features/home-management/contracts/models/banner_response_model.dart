import 'package:json_annotation/json_annotation.dart';

import 'banner_model.dart';

part 'banner_response_model.g.dart';

@JsonSerializable()
class BannerResult {
  final int? statusCode;
  final String? message;
  final DateTime? timestamp;
  final int? totalCount;
  final List<BannerModel> banners;

  const BannerResult({
    this.statusCode,
    this.message,
    this.timestamp,
    this.totalCount,
    required this.banners,
  });

  factory BannerResult.fromJson(Map<String, dynamic> json) =>
      _$BannerResultFromJson(json);

  Map<String, dynamic> toJson() => _$BannerResultToJson(this);

  // Helper methods
  bool get isSuccess => statusCode == 0;
  List<BannerDisplayModel> get activeBanners {
    return banners
        .where((banner) => banner.isCurrentlyActive)
        .map((banner) => banner.toDisplayModel())
        .toList()
      ..sort((a, b) => a.orderIndex.compareTo(b.orderIndex));
  }
}

@JsonSerializable()
class OperationResult {
  final int? referenceId;
  final String? messageTitle;
  final String? messageContent;
  final String? messageDetail;
  final int? result;

  const OperationResult({
    this.referenceId,
    this.messageTitle,
    this.messageContent,
    this.messageDetail,
    this.result,
  });

  factory OperationResult.fromJson(Map<String, dynamic> json) =>
      _$OperationResultFromJson(json);

  Map<String, dynamic> toJson() => _$OperationResultToJson(this);
}

@JsonSerializable()
class BannerResponse {
  final BannerResult result;
  final OperationResult? operationResult;
  final String? refId;
  final bool? operationStatus;
  final int? statusCode;

  const BannerResponse({
    required this.result,
    this.operationResult,
    this.refId,
    this.operationStatus,
    this.statusCode,
  });

  factory BannerResponse.fromJson(Map<String, dynamic> json) =>
      _$BannerResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BannerResponseToJson(this);

  // Helper methods
  bool get isSuccess => operationStatus == true && statusCode == 0;
  List<BannerDisplayModel> get activeBanners => result.activeBanners;
}
