class UserDefinitionModel {
  final String? id;
  final String? employeeId;
  final String? userName;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? nameSurname;
  final String? institutionId;
  final String? titleName;
  final String? customerId;
  final bool? isActive;
  final bool? isFirstLogin;
  final DateTime? createdDate;
  final DateTime? updatedDate;
  final String? createdBy;
  final String? updatedBy;
  final List<String>? roles;
  final List<String>? permissions;
  
  // Additional fields
  final String? phone;
  final String? registrationNumber;
  final String? identityNumber;
  final String? address;
  final String? birthDate;
  final String? hireDate;
  final String? leaveDate;
  final String? departmentName;
  final String? positionName;
  final String? companyName;
  final String? branchName;
  final String? directManagerName;
  final String? notes;

  UserDefinitionModel({
    this.id,
    this.employeeId,
    this.userName,
    this.email,
    this.firstName,
    this.lastName,
    this.nameSurname,
    this.institutionId,
    this.titleName,
    this.customerId,
    this.isActive,
    this.isFirstLogin,
    this.createdDate,
    this.updatedDate,
    this.createdBy,
    this.updatedBy,
    this.roles,
    this.permissions,
    this.phone,
    this.registrationNumber,
    this.identityNumber,
    this.address,
    this.birthDate,
    this.hireDate,
    this.leaveDate,
    this.departmentName,
    this.positionName,
    this.companyName,
    this.branchName,
    this.directManagerName,
    this.notes,
  });

  factory UserDefinitionModel.fromJson(Map<String, dynamic> json) {
    return UserDefinitionModel(
      id: json['id']?.toString(),
      employeeId: json['employeeId']?.toString(),
      userName: json['userName']?.toString(),
      email: json['email']?.toString(),
      firstName: json['firstName']?.toString(),
      lastName: json['lastName']?.toString(),
      nameSurname: json['nameSurname']?.toString(),
      institutionId: json['institutionId']?.toString(),
      titleName: json['titleName']?.toString(),
      customerId: json['customerId']?.toString(),
      isActive: json['isActive'] as bool?,
      isFirstLogin: json['isFirstLogin'] as bool?,
      createdDate: json['createdDate'] != null 
          ? DateTime.tryParse(json['createdDate']) 
          : null,
      updatedDate: json['updatedDate'] != null 
          ? DateTime.tryParse(json['updatedDate']) 
          : null,
      createdBy: json['createdBy']?.toString(),
      updatedBy: json['updatedBy']?.toString(),
      roles: json['roles'] != null 
          ? List<String>.from(json['roles']) 
          : null,
      permissions: json['permissions'] != null 
          ? List<String>.from(json['permissions']) 
          : null,
      phone: json['phone']?.toString(),
      registrationNumber: json['registrationNumber']?.toString(),
      identityNumber: json['identityNumber']?.toString(),
      address: json['address']?.toString(),
      birthDate: json['birthDate']?.toString(),
      hireDate: json['hireDate']?.toString(),
      leaveDate: json['leaveDate']?.toString(),
      departmentName: json['departmentName']?.toString(),
      positionName: json['positionName']?.toString(),
      companyName: json['companyName']?.toString(),
      branchName: json['branchName']?.toString(),
      directManagerName: json['directManagerName']?.toString(),
      notes: json['notes']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'employeeId': employeeId,
      'userName': userName,
      'email': email,
      'firstName': firstName,
      'lastName': lastName,
      'nameSurname': nameSurname,
      'institutionId': institutionId,
      'titleName': titleName,
      'customerId': customerId,
      'isActive': isActive,
      'isFirstLogin': isFirstLogin,
      'createdDate': createdDate?.toIso8601String(),
      'updatedDate': updatedDate?.toIso8601String(),
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'roles': roles,
      'permissions': permissions,
      'phone': phone,
      'registrationNumber': registrationNumber,
      'identityNumber': identityNumber,
      'address': address,
      'birthDate': birthDate,
      'hireDate': hireDate,
      'leaveDate': leaveDate,
      'departmentName': departmentName,
      'positionName': positionName,
      'companyName': companyName,
      'branchName': branchName,
      'directManagerName': directManagerName,
      'notes': notes,
    };
  }

  UserDefinitionModel copyWith({
    String? id,
    String? employeeId,
    String? userName,
    String? email,
    String? firstName,
    String? lastName,
    String? nameSurname,
    String? institutionId,
    String? titleName,
    String? customerId,
    bool? isActive,
    bool? isFirstLogin,
    DateTime? createdDate,
    DateTime? updatedDate,
    String? createdBy,
    String? updatedBy,
    List<String>? roles,
    List<String>? permissions,
    String? phone,
    String? registrationNumber,
    String? identityNumber,
    String? address,
    String? birthDate,
    String? hireDate,
    String? leaveDate,
    String? departmentName,
    String? positionName,
    String? companyName,
    String? branchName,
    String? directManagerName,
    String? notes,
  }) {
    return UserDefinitionModel(
      id: id ?? this.id,
      employeeId: employeeId ?? this.employeeId,
      userName: userName ?? this.userName,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      nameSurname: nameSurname ?? this.nameSurname,
      institutionId: institutionId ?? this.institutionId,
      titleName: titleName ?? this.titleName,
      customerId: customerId ?? this.customerId,
      isActive: isActive ?? this.isActive,
      isFirstLogin: isFirstLogin ?? this.isFirstLogin,
      createdDate: createdDate ?? this.createdDate,
      updatedDate: updatedDate ?? this.updatedDate,
      createdBy: createdBy ?? this.createdBy,
      updatedBy: updatedBy ?? this.updatedBy,
      roles: roles ?? this.roles,
      permissions: permissions ?? this.permissions,
      phone: phone ?? this.phone,
      registrationNumber: registrationNumber ?? this.registrationNumber,
      identityNumber: identityNumber ?? this.identityNumber,
      address: address ?? this.address,
      birthDate: birthDate ?? this.birthDate,
      hireDate: hireDate ?? this.hireDate,
      leaveDate: leaveDate ?? this.leaveDate,
      departmentName: departmentName ?? this.departmentName,
      positionName: positionName ?? this.positionName,
      companyName: companyName ?? this.companyName,
      branchName: branchName ?? this.branchName,
      directManagerName: directManagerName ?? this.directManagerName,
      notes: notes ?? this.notes,
    );
  }

  @override
  String toString() {
    return 'UserDefinitionModel(id: $id, userName: $userName, email: $email, nameSurname: $nameSurname, isActive: $isActive)';
  }
} 