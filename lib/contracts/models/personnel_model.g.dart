// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personnel_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonnelModel _$PersonnelModelFromJson(Map<String, dynamic> json) =>
    PersonnelModel(
      employeeId: json['employeeId'] as String?,
      institutionId: json['institutionId'] as String?,
      idNumber: json['idNumber'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      unitId: json['unitId'] as String?,
      provinceId: json['provinceId'] as String?,
      titleName: json['titleName'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      birthDate: json['birthDate'] == null
          ? null
          : DateTime.parse(json['birthDate'] as String),
      hireDate: json['hireDate'] == null
          ? null
          : DateTime.parse(json['hireDate'] as String),
      gender: json['gender'] as String?,
      address: json['address'] as String?,
      department: json['department'] as String?,
      position: json['position'] as String?,
      isActive: json['isActive'] as bool? ?? true,
      profileImageUrl: json['profileImageUrl'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PersonnelModelToJson(PersonnelModel instance) =>
    <String, dynamic>{
      'employeeId': instance.employeeId,
      'institutionId': instance.institutionId,
      'idNumber': instance.idNumber,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'unitId': instance.unitId,
      'provinceId': instance.provinceId,
      'titleName': instance.titleName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'birthDate': instance.birthDate?.toIso8601String(),
      'hireDate': instance.hireDate?.toIso8601String(),
      'gender': instance.gender,
      'address': instance.address,
      'department': instance.department,
      'position': instance.position,
      'isActive': instance.isActive,
      'profileImageUrl': instance.profileImageUrl,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
