import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_response.g.dart';

@JsonSerializable()
class AuthResponse extends Equatable {
  final TokenData token;
  final String userId;
  final String customerId;
  final String? id;
  final String? email;
  final String? phoneNumber;
  final String? nameSurname;
  final String? userName;
  final String? userRole;
  final String? customerName;
  final bool? twoFactorEnabled;
  final bool? isActive;

  const AuthResponse({
    required this.token,
    required this.userId,
    required this.customerId,
    this.id,
    this.email,
    this.phoneNumber,
    this.nameSurname,
    this.userName,
    this.userRole,
    this.customerName,
    this.twoFactorEnabled,
    this.isActive,
  });

  // Helper getters for compatibility
  bool get isFirstLogin =>
      false; // Default to false since API doesn't provide this
  bool get isSuperUser =>
      userRole == 'SuperAdmin'; // Check if user is SuperAdmin

  factory AuthResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);

  @override
  List<Object?> get props => [
        token,
        userId,
        customerId,
        id,
        email,
        phoneNumber,
        nameSurname,
        userName,
        userRole,
        customerName,
        twoFactorEnabled,
        isActive,
      ];
}

@JsonSerializable()
class TokenData extends Equatable {
  final String accessToken;
  final String expiration;
  final String refreshToken;

  const TokenData({
    required this.accessToken,
    required this.expiration,
    required this.refreshToken,
  });

  factory TokenData.fromJson(Map<String, dynamic> json) =>
      _$TokenDataFromJson(json);

  Map<String, dynamic> toJson() => _$TokenDataToJson(this);

  DateTime get expiryDate => DateTime.parse(expiration);
  bool get isExpired => DateTime.now().isAfter(expiryDate);
  String get authorizationHeader => 'Bearer $accessToken';

  @override
  List<Object?> get props => [
        accessToken,
        expiration,
        refreshToken,
      ];
}

@JsonSerializable()
class LogoutResponse extends Equatable {
  final bool success;
  final String? message;

  const LogoutResponse({
    this.success = true,
    this.message,
  });

  factory LogoutResponse.fromJson(Map<String, dynamic> json) =>
      _$LogoutResponseFromJson(json);

  Map<String, dynamic> toJson() => _$LogoutResponseToJson(this);

  @override
  List<Object?> get props => [success, message];
}
