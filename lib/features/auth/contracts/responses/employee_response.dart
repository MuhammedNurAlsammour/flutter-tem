import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'employee_response.g.dart';

/// Personel yanıt modeli - Angular'daki EmployeeResponse gibi
@JsonSerializable()
class EmployeeResponse extends Equatable {
  final String? institutionId;
  final String? idNumber;
  final String? employeeId;
  final String? firstName;
  final String? lastName;
  final String? unitId;
  final String? provinceId;
  final String? titleName;

  const EmployeeResponse({
    this.institutionId,
    this.idNumber,
    this.employeeId,
    this.firstName,
    this.lastName,
    this.unitId,
    this.provinceId,
    this.titleName,
  });

  factory EmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeeResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EmployeeResponseToJson(this);

  /// Tam adı döndür
  String get fullName => '${firstName ?? ''} ${lastName ?? ''}'.trim();

  /// Personel bilgilerinin geçerli olup olmadığını kontrol et
  bool get isValid =>
      firstName != null &&
      firstName!.isNotEmpty &&
      lastName != null &&
      lastName!.isNotEmpty;

  @override
  List<Object?> get props => [
        institutionId,
        idNumber,
        employeeId,
        firstName,
        lastName,
        unitId,
        provinceId,
        titleName,
      ];
}

/// Personel listesi yanıt modeli
@JsonSerializable()
class PersonnelListResponse extends Equatable {
  final List<EmployeeResponse>? result;
  final bool? success;
  final String? message;

  const PersonnelListResponse({
    this.result,
    this.success,
    this.message,
  });

  factory PersonnelListResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonnelListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersonnelListResponseToJson(this);

  @override
  List<Object?> get props => [result, success, message];
}
