// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthResponse _$AuthResponseFromJson(Map<String, dynamic> json) => AuthResponse(
      token: TokenData.fromJson(json['token'] as Map<String, dynamic>),
      userId: json['userId'] as String,
      customerId: json['customerId'] as String,
      id: json['id'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      nameSurname: json['nameSurname'] as String?,
      userName: json['userName'] as String?,
      userRole: json['userRole'] as String?,
      customerName: json['customerName'] as String?,
      twoFactorEnabled: json['twoFactorEnabled'] as bool?,
      isActive: json['isActive'] as bool?,
    );

Map<String, dynamic> _$AuthResponseToJson(AuthResponse instance) =>
    <String, dynamic>{
      'token': instance.token,
      'userId': instance.userId,
      'customerId': instance.customerId,
      'id': instance.id,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'nameSurname': instance.nameSurname,
      'userName': instance.userName,
      'userRole': instance.userRole,
      'customerName': instance.customerName,
      'twoFactorEnabled': instance.twoFactorEnabled,
      'isActive': instance.isActive,
    };

TokenData _$TokenDataFromJson(Map<String, dynamic> json) => TokenData(
      accessToken: json['accessToken'] as String,
      expiration: json['expiration'] as String,
      refreshToken: json['refreshToken'] as String,
    );

Map<String, dynamic> _$TokenDataToJson(TokenData instance) => <String, dynamic>{
      'accessToken': instance.accessToken,
      'expiration': instance.expiration,
      'refreshToken': instance.refreshToken,
    };

LogoutResponse _$LogoutResponseFromJson(Map<String, dynamic> json) =>
    LogoutResponse(
      success: json['success'] as bool? ?? true,
      message: json['message'] as String?,
    );

Map<String, dynamic> _$LogoutResponseToJson(LogoutResponse instance) =>
    <String, dynamic>{
      'success': instance.success,
      'message': instance.message,
    };
