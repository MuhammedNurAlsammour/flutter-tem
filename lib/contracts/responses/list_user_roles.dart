import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'list_user_roles.g.dart';

/// Kullanıcı roller listesi - Angular'daki ListUserRoles interface'inin Flutter karşılığı
@JsonSerializable()
class ListUserRoles extends Equatable {
  final List<String> userRoles;

  const ListUserRoles({
    required this.userRoles,
  });

  factory ListUserRoles.fromJson(Map<String, dynamic> json) =>
      _$ListUserRolesFromJson(json);

  Map<String, dynamic> toJson() => _$ListUserRolesToJson(this);

  @override
  List<Object?> get props => [userRoles];
}
