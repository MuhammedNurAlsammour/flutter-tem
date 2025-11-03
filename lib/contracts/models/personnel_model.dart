import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';

part 'personnel_model.g.dart';

@JsonSerializable()
class PersonnelModel extends Equatable {
  final String? employeeId;
  final String? institutionId;
  final String? idNumber;
  final String? firstName;
  final String? lastName;
  final String? unitId;
  final String? provinceId;
  final String? titleName;
  final String? email;
  final String? phoneNumber;
  final DateTime? birthDate;
  final DateTime? hireDate;
  final String? gender;
  final String? address;
  final String? department;
  final String? position;
  final bool? isActive;
  final String? profileImageUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PersonnelModel({
    this.employeeId,
    this.institutionId,
    this.idNumber,
    this.firstName,
    this.lastName,
    this.unitId,
    this.provinceId,
    this.titleName,
    this.email,
    this.phoneNumber,
    this.birthDate,
    this.hireDate,
    this.gender,
    this.address,
    this.department,
    this.position,
    this.isActive = true,
    this.profileImageUrl,
    this.createdAt,
    this.updatedAt,
  });

  /// الاسم الكامل
  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  /// الاسم المختصر
  String get displayName => firstName ?? '';

  /// حالة النشاط كنص
  String get statusText => isActive == true ? 'نشط' : 'غير نشط';

  factory PersonnelModel.fromJson(Map<String, dynamic> json) =>
      _$PersonnelModelFromJson(json);

  Map<String, dynamic> toJson() => _$PersonnelModelToJson(this);

  PersonnelModel copyWith({
    String? employeeId,
    String? institutionId,
    String? idNumber,
    String? firstName,
    String? lastName,
    String? unitId,
    String? provinceId,
    String? titleName,
    String? email,
    String? phoneNumber,
    DateTime? birthDate,
    DateTime? hireDate,
    String? gender,
    String? address,
    String? department,
    String? position,
    bool? isActive,
    String? profileImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonnelModel(
      employeeId: employeeId ?? this.employeeId,
      institutionId: institutionId ?? this.institutionId,
      idNumber: idNumber ?? this.idNumber,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      unitId: unitId ?? this.unitId,
      provinceId: provinceId ?? this.provinceId,
      titleName: titleName ?? this.titleName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      birthDate: birthDate ?? this.birthDate,
      hireDate: hireDate ?? this.hireDate,
      gender: gender ?? this.gender,
      address: address ?? this.address,
      department: department ?? this.department,
      position: position ?? this.position,
      isActive: isActive ?? this.isActive,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        employeeId,
        institutionId,
        idNumber,
        firstName,
        lastName,
        unitId,
        provinceId,
        titleName,
        email,
        phoneNumber,
        birthDate,
        hireDate,
        gender,
        address,
        department,
        position,
        isActive,
        profileImageUrl,
        createdAt,
        updatedAt,
      ];
} 