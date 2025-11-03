// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_permissions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListPermissions _$ListPermissionsFromJson(Map<String, dynamic> json) =>
    ListPermissions(
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ListPermissionsToJson(ListPermissions instance) =>
    <String, dynamic>{
      'permissions': instance.permissions,
    };

ListRolePermissions _$ListRolePermissionsFromJson(Map<String, dynamic> json) =>
    ListRolePermissions(
      rolePermissions: (json['rolePermissions'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ListRolePermissionsToJson(
        ListRolePermissions instance) =>
    <String, dynamic>{
      'rolePermissions': instance.rolePermissions,
    };
