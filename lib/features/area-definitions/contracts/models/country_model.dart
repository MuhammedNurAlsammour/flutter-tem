/// Ülke Modeli
class CountryModel {
  final String? id;
  final String? countryName;
  final int? countryCode;
  final DateTime? createdAt;
  final int? isActive;

  CountryModel({
    this.id,
    this.countryName,
    this.countryCode,
    this.createdAt,
    this.isActive,
  });

  factory CountryModel.fromJson(Map<String, dynamic> json) {
    return CountryModel(
      id: json['id']?.toString(),
      countryName: json['countryName']?.toString(),
      countryCode: json['countryCode'] is int
          ? json['countryCode'] as int
          : json['countryCode'] is String
              ? int.tryParse(json['countryCode'])
              : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      isActive: json['isActive'] is int
          ? json['isActive'] as int
          : json['isActive'] is String
              ? int.tryParse(json['isActive'])
              : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'countryName': countryName,
      'countryCode': countryCode,
      'createdAt': createdAt?.toIso8601String(),
      'isActive': isActive,
    };
  }
}

/// Ülke Listesi Response Modeli
class CountryListResponse {
  final List<CountryModel> result;
  final int? refId;
  final int? id;
  final String? mesajBaslik;
  final String? mesajIcerik;
  final String? mesajDetay;

  CountryListResponse({
    required this.result,
    this.refId,
    this.id,
    this.mesajBaslik,
    this.mesajIcerik,
    this.mesajDetay,
  });

  factory CountryListResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return CountryListResponse(
      result: resultList
          .map((item) =>
              CountryModel.fromJson(item is Map<String, dynamic> ? item : {}))
          .toList(),
      refId: json['refId'] is int
          ? json['refId']
          : int.tryParse(json['refId']?.toString() ?? ''),
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id']?.toString() ?? ''),
      mesajBaslik: json['mesajBaslik']?.toString(),
      mesajIcerik: json['mesajIcerik']?.toString(),
      mesajDetay: json['mesajDetay']?.toString(),
    );
  }
}
