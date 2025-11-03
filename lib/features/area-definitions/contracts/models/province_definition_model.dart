/// İl Tanımı Modeli
class ProvinceDefinitionModel {
  final String? id;
  final String? provinceName;
  final String? countryId;
  final String? countryName;
  final DateTime? createdAt;
  final int? isActive;
  final String? userId;
  final String? customerId;
  final String? institutionId;
  final String? updateUserId;

  ProvinceDefinitionModel({
    this.id,
    this.provinceName,
    this.countryId,
    this.countryName,
    this.createdAt,
    this.isActive,
    this.userId,
    this.customerId,
    this.institutionId,
    this.updateUserId,
  });

  factory ProvinceDefinitionModel.fromJson(Map<String, dynamic> json) {
    return ProvinceDefinitionModel(
      id: json['id']?.toString(),
      provinceName: json['provinceName']?.toString(),
      countryId: json['countryId']?.toString(),
      countryName: json['countryName']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      isActive: json['isActive'] is int
          ? json['isActive'] as int
          : json['isActive'] is String
              ? int.tryParse(json['isActive'])
              : null,
      userId: json['userId']?.toString(),
      customerId: json['customerId']?.toString(),
      institutionId: json['institutionId']?.toString(),
      updateUserId: json['updateUserId']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'provinceName': provinceName,
      'countryId': countryId,
      'countryName': countryName,
      'createdAt': createdAt?.toIso8601String(),
      'isActive': isActive,
      'userId': userId,
      'customerId': customerId,
      'institutionId': institutionId,
      'updateUserId': updateUserId,
    };
  }
}

/// İl Tanımları Response Modeli
class ProvinceDefinitionsResponse {
  final List<ProvinceDefinitionModel> result;
  final int? refId;
  final int? id;
  final String? mesajBaslik;
  final String? mesajIcerik;
  final String? mesajDetay;

  ProvinceDefinitionsResponse({
    required this.result,
    this.refId,
    this.id,
    this.mesajBaslik,
    this.mesajIcerik,
    this.mesajDetay,
  });

  factory ProvinceDefinitionsResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return ProvinceDefinitionsResponse(
      result: resultList
          .map((item) => ProvinceDefinitionModel.fromJson(
              item is Map<String, dynamic> ? item : {}))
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

/// Ülke Seçimi Modeli (Dropdown için)
class SelectCountryModel {
  final String id;
  final String countryName;

  SelectCountryModel({
    required this.id,
    required this.countryName,
  });

  factory SelectCountryModel.fromJson(Map<String, dynamic> json) {
    return SelectCountryModel(
      id: json['id']?.toString() ?? '',
      countryName: json['countryName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'countryName': countryName,
    };
  }
}

/// Ülke Seçimi Response Modeli
class SelectCountryResponse {
  final List<SelectCountryModel> result;
  final int? refId;

  SelectCountryResponse({
    required this.result,
    this.refId,
  });

  factory SelectCountryResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return SelectCountryResponse(
      result: resultList
          .map((item) => SelectCountryModel.fromJson(
              item is Map<String, dynamic> ? item : {}))
          .toList(),
      refId: json['refId'] is int
          ? json['refId']
          : int.tryParse(json['refId']?.toString() ?? ''),
    );
  }
}
