// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_user_roles.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListUserRoles _$ListUserRolesFromJson(Map<String, dynamic> json) =>
    ListUserRoles(
      userRoles:
          (json['userRoles'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ListUserRolesToJson(ListUserRoles instance) =>
    <String, dynamic>{
      'userRoles': instance.userRoles,
    };
