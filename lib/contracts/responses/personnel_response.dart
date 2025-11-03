import 'package:json_annotation/json_annotation.dart';
import 'package:equatable/equatable.dart';
import '../models/personnel_model.dart';
import '../models/base_response.dart';

part 'personnel_response.g.dart';

@JsonSerializable()
class PersonnelResponse extends Equatable {
  final bool success;
  final String? message;
  final PersonnelModel? result;
  final List<String>? errors;
  final int? statusCode;

  const PersonnelResponse({
    required this.success,
    this.message,
    this.result,
    this.errors,
    this.statusCode,
  });

  factory PersonnelResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonnelResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersonnelResponseToJson(this);

  @override
  List<Object?> get props => [success, message, result, errors, statusCode];
}

@JsonSerializable()
class PersonnelListResponse extends Equatable {
  final bool success;
  final String? message;
  final List<PersonnelModel>? result;
  final List<String>? errors;
  final int? statusCode;
  final int? totalCount;
  final int? currentPage;
  final int? totalPages;
  final bool? hasNext;
  final bool? hasPrevious;

  const PersonnelListResponse({
    required this.success,
    this.message,
    this.result,
    this.errors,
    this.statusCode,
    this.totalCount,
    this.currentPage,
    this.totalPages,
    this.hasNext,
    this.hasPrevious,
  });

  factory PersonnelListResponse.fromJson(Map<String, dynamic> json) =>
      _$PersonnelListResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PersonnelListResponseToJson(this);

  @override
  List<Object?> get props => [
        success,
        message,
        result,
        errors,
        statusCode,
        totalCount,
        currentPage,
        totalPages,
        hasNext,
        hasPrevious,
      ];
} 