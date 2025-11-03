class RoleDefinitionModel {
  final String? id;
  final String? name;
  final String? description;
  final String? normalizedName;
  final bool? isActive;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  final String? createdBy;
  final String? updatedBy;
  final List<String>? permissions;
  final List<String>? users;

  RoleDefinitionModel({
    this.id,
    this.name,
    this.description,
    this.normalizedName,
    this.isActive,
    this.createdDate,
    this.updatedDate,
    this.createdBy,
    this.updatedBy,
    this.permissions,
    this.users,
  });

  factory RoleDefinitionModel.fromJson(Map<String, dynamic> json) {
    return RoleDefinitionModel(
      id: json['id']?.toString(),
      name: json['name']?.toString(),
      description: json['description']?.toString(),
      normalizedName: json['normalizedName']?.toString(),
      isActive: json['isActive'] as bool?,
      createdDate: json['createdDate'] != null 
          ? DateTime.tryParse(json['createdDate']) 
          : null,
      updatedDate: json['updatedDate'] != null 
          ? DateTime.tryParse(json['updatedDate']) 
          : null,
      createdBy: json['createdBy']?.toString(),
      updatedBy: json['updatedBy']?.toString(),
      permissions: json['permissions'] != null 
          ? List<String>.from(json['permissions']) 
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
      'normalizedName': normalizedName,
      'isActive': isActive,
      'createdDate': createdDate?.toIso8601String(),
      'updatedDate': updatedDate?.toIso8601String(),
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'permissions': permissions,
      'users': users,
    };
  }

  RoleDefinitionModel copyWith({
    String? id,
    String? name,
    String? description,
    String? normalizedName,
    bool? isActive,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? createdBy,
    String? updatedBy,
    List<String>? permissions,
    List<String>? users,
  }) {
    return RoleDefinitionModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      normalizedName: normalizedName ?? this.normalizedName,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      permissions: permissions ?? this.permissions,
      users: users ?? this.users,
    );
  }

  @override
  String toString() {
    return 'RoleDefinitionModel(id: $id, name: $name, description: $description, isActive: $isActive)';
  }
}

class RolePermissionModel {
  final String? roleId;
  final String? roleName;
  final String? permissionId;
  final String? permissionName;
  final String? permissionDescription;
  final String? controller;
  final String? action;
  final String? httpMethod;
  final bool? isGranted;

  RolePermissionModel({
    this.roleId,
    this.roleName,
    this.permissionId,
    this.permissionName,
    this.permissionDescription,
    this.controller,
    this.action,
    this.httpMethod,
    this.isGranted,
  });

  factory RolePermissionModel.fromJson(Map<String, dynamic> json) {
    return RolePermissionModel(
      roleId: json['roleId']?.toString(),
      roleName: json['roleName']?.toString(),
      permissionId: json['permissionId']?.toString(),
      permissionName: json['permissionName']?.toString(),
      permissionDescription: json['permissionDescription']?.toString(),
      controller: json['controller']?.toString(),
      action: json['action']?.toString(),
      httpMethod: json['httpMethod']?.toString(),
      isGranted: json['isGranted'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'roleId': roleId,
      'roleName': roleName,
      'permissionId': permissionId,
      'permissionName': permissionName,
      'permissionDescription': permissionDescription,
      'controller': controller,
      'action': action,
      'httpMethod': httpMethod,
      'isGranted': isGranted,
    };
  }

  @override
  String toString() {
    return 'RolePermissionModel(roleId: $roleId, permissionName: $permissionName, isGranted: $isGranted)';
  }
} 