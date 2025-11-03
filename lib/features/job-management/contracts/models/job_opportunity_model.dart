/// İş İlanı Modeli
class JobOpportunityModel {
  final String? id;
  final String? title;
  final String? description;
  final String? phoneNumber;
  final String? cityId;
  final String? cityName;
  final String? adDurationId;
  final String? adDurationName;
  final String? status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? isActive;
  final String? userId;
  final String? customerId;
  final String? institutionId;
  final String? updateUserId;

  JobOpportunityModel({
    this.id,
    this.title,
    this.description,
    this.phoneNumber,
    this.cityId,
    this.cityName,
    this.adDurationId,
    this.adDurationName,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.isActive,
    this.userId,
    this.customerId,
    this.institutionId,
    this.updateUserId,
  });

  factory JobOpportunityModel.fromJson(Map<String, dynamic> json) {
    return JobOpportunityModel(
      id: json['id']?.toString(),
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      phoneNumber: json['phoneNumber']?.toString(),
      cityId: json['cityId']?.toString(),
      cityName: json['cityName']?.toString(),
      adDurationId: json['adDurationId']?.toString(),
      adDurationName: json['adDurationName']?.toString(),
      status: json['status']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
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
      'title': title,
      'description': description,
      'phoneNumber': phoneNumber,
      'cityId': cityId,
      'cityName': cityName,
      'adDurationId': adDurationId,
      'adDurationName': adDurationName,
      'status': status,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
      'userId': userId,
      'customerId': customerId,
      'institutionId': institutionId,
      'updateUserId': updateUserId,
    };
  }
}

/// İş İlanları Response Modeli
class JobOpportunitiesResponse {
  final List<JobOpportunityModel> result;
  final int? refId;
  final int? id;
  final String? mesajBaslik;
  final String? mesajIcerik;
  final String? mesajDetay;

  JobOpportunitiesResponse({
    required this.result,
    this.refId,
    this.id,
    this.mesajBaslik,
    this.mesajIcerik,
    this.mesajDetay,
  });

  factory JobOpportunitiesResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return JobOpportunitiesResponse(
      result: resultList
          .map((item) => JobOpportunityModel.fromJson(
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

/// Şehir Seçimi Modeli (Dropdown için)
class SelectCityModel {
  final String id;
  final String cityName;

  SelectCityModel({
    required this.id,
    required this.cityName,
  });

  factory SelectCityModel.fromJson(Map<String, dynamic> json) {
    return SelectCityModel(
      id: json['id']?.toString() ?? '',
      cityName: json['cityName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'cityName': cityName,
    };
  }
}

/// Şehir Seçimi Response Modeli
class SelectCityResponse {
  final List<SelectCityModel> result;
  final int? refId;

  SelectCityResponse({
    required this.result,
    this.refId,
  });

  factory SelectCityResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return SelectCityResponse(
      result: resultList
          .map((item) => SelectCityModel.fromJson(
              item is Map<String, dynamic> ? item : {}))
          .toList(),
      refId: json['refId'] is int
          ? json['refId']
          : int.tryParse(json['refId']?.toString() ?? ''),
    );
  }
}

/// İlan Süresi Seçimi Modeli (Dropdown için)
class SelectAdDurationModel {
  final String id;
  final String durationName;

  SelectAdDurationModel({
    required this.id,
    required this.durationName,
  });

  factory SelectAdDurationModel.fromJson(Map<String, dynamic> json) {
    return SelectAdDurationModel(
      id: json['id']?.toString() ?? '',
      durationName: json['durationName']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'durationName': durationName,
    };
  }
}

/// İlan Süresi Seçimi Response Modeli
class SelectAdDurationResponse {
  final List<SelectAdDurationModel> result;
  final int? refId;

  SelectAdDurationResponse({
    required this.result,
    this.refId,
  });

  factory SelectAdDurationResponse.fromJson(Map<String, dynamic> json) {
    final resultList = json['result'] as List<dynamic>? ?? [];
    return SelectAdDurationResponse(
      result: resultList
          .map((item) => SelectAdDurationModel.fromJson(
              item is Map<String, dynamic> ? item : {}))
          .toList(),
      refId: json['refId'] is int
          ? json['refId']
          : int.tryParse(json['refId']?.toString() ?? ''),
    );
  }
}
