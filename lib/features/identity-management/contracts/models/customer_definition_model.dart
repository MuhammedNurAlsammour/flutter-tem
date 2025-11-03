class CustomerDefinitionModel {
  final String? id;
  final String? name;
  final String? description;
  final String? contactPerson;
  final String? contactEmail;
  final String? contactPhone;
  final String? address;
  final String? city;
  final String? province;
  final String? country;
  final String? postalCode;
  final String? taxNumber;
  final String? taxOffice;
  final bool? isActive;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  final String? createdBy;
  final String? updatedBy;
  final List<String>? institutions;
  final List<String>? users;

  CustomerDefinitionModel({
    this.id,
    this.name,
    this.description,
    this.contactPerson,
    this.contactEmail,
    this.contactPhone,
    this.address,
    this.city,
    this.province,
    this.country,
    this.postalCode,
    this.taxNumber,
    this.taxOffice,
    this.isActive,
    this.createdDate,
    this.updatedDate,
    this.createdBy,
    this.updatedBy,
    this.institutions,
    this.users,
  });

  factory CustomerDefinitionModel.fromJson(Map<String, dynamic> json) {
    return CustomerDefinitionModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      description: json['description']?.toString(),
      contactPerson: json['contactPerson']?.toString(),
      contactEmail: json['contactEmail']?.toString(),
      contactPhone: json['contactPhone']?.toString(),
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      province: json['province']?.toString(),
      country: json['country']?.toString(),
      postalCode: json['postalCode']?.toString(),
      taxNumber: json['taxNumber']?.toString(),
      taxOffice: json['taxOffice']?.toString(),
      isActive: json['isActive'] as bool?,
      createdDate: json['createdDate'] != null 
          ? DateTime.tryParse(json['createdDate']) 
          : null,
      updatedDate: json['updatedDate'] != null 
          ? DateTime.tryParse(json['updatedDate']) 
          : null,
      createdBy: json['createdBy']?.toString(),
      updatedBy: json['updatedBy']?.toString(),
      institutions: json['institutions'] != null 
          ? List<String>.from(json['institutions']) 
          : null,
      users: json['users'] != null 
          ? List<String>.from(json['users']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'contactPerson': contactPerson,
      'contactEmail': contactEmail,
      'contactPhone': contactPhone,
      'address': address,
      'city': city,
      'province': province,
      'country': country,
      'postalCode': postalCode,
      'taxNumber': taxNumber,
      'taxOffice': taxOffice,
      'isActive': isActive,
      'createdDate': createdDate?.toIso8601String(),
      'updatedDate': updatedDate?.toIso8601String(),
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'institutions': institutions,
      'users': users,
    };
  }

  CustomerDefinitionModel copyWith({
    String? id,
    String? name,
    String? description,
    String? contactPerson,
    String? contactEmail,
    String? contactPhone,
    String? address,
    String? city,
    String? province,
    String? country,
    String? postalCode,
    String? taxNumber,
    String? taxOffice,
    bool? isActive,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? createdBy,
    String? updatedBy,
    List<String>? institutions,
    List<String>? users,
  }) {
    return CustomerDefinitionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      contactPerson: contactPerson ?? this.contactPerson,
      contactEmail: contactEmail ?? this.contactEmail,
      contactPhone: contactPhone ?? this.contactPhone,
      address: address ?? this.address,
      city: city ?? this.city,
      province: province ?? this.province,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      taxNumber: taxNumber ?? this.taxNumber,
      taxOffice: taxOffice ?? this.taxOffice,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      institutions: institutions ?? this.institutions,
      users: users ?? this.users,
    );
  }

  @override
  String toString() {
    return 'CustomerDefinitionModel(id: $id, name: $name, contactPerson: $contactPerson, isActive: $isActive)';
  }
} 