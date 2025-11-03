import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'list_permissions.g.dart';

/// İzin listesi - Angular'daki ListPermissions class'ının Flutter karşılığı
@JsonSerializable()
class ListPermissions extends Equatable {
  final List<String>? permissions;

  const ListPermissions({
    this.permissions,
  });

  factory ListPermissions.fromJson(Map<String, dynamic> json) =>
      _$ListPermissionsFromJson(json);

  Map<String, dynamic> toJson() => _$ListPermissionsToJson(this);

  @override
  List<Object?> get props => [permissions];
}

/// Rol izinleri listesi - Angular'daki ListRolePermissions class'ının Flutter karşılığı
@JsonSerializable()
class ListRolePermissions extends Equatable {
  final List<String>? rolePermissions;

  const ListRolePermissions({
    this.rolePermissions,
  });

  factory ListRolePermissions.fromJson(Map<String, dynamic> json) =>
      _$ListRolePermissionsFromJson(json);

  Map<String, dynamic> toJson() => _$ListRolePermissionsToJson(this);

  @override
  List<Object?> get props => [rolePermissions];
}
