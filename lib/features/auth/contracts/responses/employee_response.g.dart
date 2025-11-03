// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EmployeeResponse _$EmployeeResponseFromJson(Map<String, dynamic> json) =>
    EmployeeResponse(
      institutionId: json['institutionId'] as String?,
      idNumber: json['idNumber'] as String?,
      employeeId: json['employeeId'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      unitId: json['unitId'] as String?,
      provinceId: json['provinceId'] as String?,
      titleName: json['titleName'] as String?,
    );

Map<String, dynamic> _$EmployeeResponseToJson(EmployeeResponse instance) =>
    <String, dynamic>{
      'institutionId': instance.institutionId,
      'idNumber': instance.idNumber,
      'employeeId': instance.employeeId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'unitId': instance.unitId,
      'provinceId': instance.provinceId,
      'titleName': instance.titleName,
    };

PersonnelListResponse _$PersonnelListResponseFromJson(
        Map<String, dynamic> json) =>
    PersonnelListResponse(
      result: (json['result'] as List<dynamic>?)
          ?.map((e) => EmployeeResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      success: json['success'] as bool?,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$PersonnelListResponseToJson(
        PersonnelListResponse instance) =>
    <String, dynamic>{
      'result': instance.result,
      'success': instance.success,
      'message': instance.message,
    };
