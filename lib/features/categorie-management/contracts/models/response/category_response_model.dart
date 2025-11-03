import 'package:flutter/material.dart';

import '../../../../../contracts/models/category_model.dart';
import '../../../../../shared/helpers/dynamic_icon_helper.dart';

/// API'den gelen kategori verilerini temsil eden model - Sadece GET için
class CategoryResponseModel {
  final String id;
  final String name;
  final String description;
  final String? parentId;
  final String? parentName;
  final String icon;
  final int sortOrder;
  final int childrenCount;
  final String fullPath;
  final List<dynamic> children;
  final String? customerId;
  final String authCustomerId;
  final String authCustomerName;
  final String authUserId;
  final String authUserName;
  final String createUserId;
  final String? createUserName;
  final String? updateUserId;
  final String? updateUserName;
  final DateTime rowCreatedDate;
  final DateTime rowUpdatedDate;
  final bool rowIsActive;
  final bool rowIsDeleted;

  const CategoryResponseModel({
    required this.id,
    required this.name,
    required this.description,
    this.parentId,
    this.parentName,
    required this.icon,
    required this.sortOrder,
    required this.childrenCount,
    required this.fullPath,
    required this.children,
    this.customerId,
    required this.authCustomerId,
    required this.authCustomerName,
    required this.authUserId,
    required this.authUserName,
    required this.createUserId,
    this.createUserName,
    this.updateUserId,
    this.updateUserName,
    required this.rowCreatedDate,
    required this.rowUpdatedDate,
    required this.rowIsActive,
    required this.rowIsDeleted,
  });

  /// JSON'dan model oluşturma - Manuel parsing
  factory CategoryResponseModel.fromJson(Map<String, dynamic> json) {
    return CategoryResponseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      parentId: json['parentId'] as String?,
      parentName: json['parentName'] as String?,
      icon: json['icon'] as String,
      sortOrder: json['sortOrder'] as int,
      childrenCount: json['childrenCount'] as int,
      fullPath: json['fullPath'] as String,
      children: json['children'] as List<dynamic>,
      customerId: json['customerId'] as String?,
      authCustomerId: json['authCustomerId'] as String,
      authCustomerName: json['authCustomerName'] as String,
      authUserId: json['authUserId'] as String,
      authUserName: json['authUserName'] as String,
      createUserId: json['createUserId'] as String,
      createUserName: json['createUserName'] as String?,
      updateUserId: json['updateUserId'] as String?,
      updateUserName: json['updateUserName'] as String?,
      rowCreatedDate: DateTime.parse(json['rowCreatedDate'] as String),
      rowUpdatedDate: DateTime.parse(json['rowUpdatedDate'] as String),
      rowIsActive: json['rowIsActive'] as bool,
      rowIsDeleted: json['rowIsDeleted'] as bool,
    );
  }

  /// Model'i JSON'a çevirme - Manuel parsing
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'parentId': parentId,
      'parentName': parentName,
      'icon': icon,
      'sortOrder': sortOrder,
      'childrenCount': childrenCount,
      'fullPath': fullPath,
      'children': children,
      'customerId': customerId,
      'authCustomerId': authCustomerId,
      'authCustomerName': authCustomerName,
      'authUserId': authUserId,
      'authUserName': authUserName,
      'createUserId': createUserId,
      'createUserName': createUserName,
      'updateUserId': updateUserId,
      'updateUserName': updateUserName,
      'rowCreatedDate': rowCreatedDate.toIso8601String(),
      'rowUpdatedDate': rowUpdatedDate.toIso8601String(),
      'rowIsActive': rowIsActive,
      'rowIsDeleted': rowIsDeleted,
    };
  }

  /// CategoryModel'e dönüştürme - Sadece görüntüleme için
  CategoryModel toCategoryModel() {
    return CategoryModel(
      id: id,
      name: name,
      icon: _getIconFromString(icon),
      iconColor: _getIconColorFromString(icon),
      description: description,
      onTap: () => print('$name seçildi - ID: $id'),
    );
  }

  /// Icon string'ini IconData'ya çevirme - Yeni dinamik sistem
  IconData _getIconFromString(String iconString) {
    return DynamicIconHelper.getIconFromString(iconString);
  }

  /// Icon string'ine göre renk belirleme - Yeni dinamik sistem
  Color _getIconColorFromString(String iconString) {
    return DynamicIconHelper.getIconColor(iconString);
  }
}

/// API yanıt wrapper modeli - Sadece GET için
class CategoriesApiResponse {
  final CategoriesResult result;
  final OperationResult operationResult;
  final dynamic refId;
  final bool operationStatus;
  final int statusCode;

  const CategoriesApiResponse({
    required this.result,
    required this.operationResult,
    this.refId,
    required this.operationStatus,
    required this.statusCode,
  });

  factory CategoriesApiResponse.fromJson(Map<String, dynamic> json) {
    return CategoriesApiResponse(
      result: CategoriesResult.fromJson(json['result'] as Map<String, dynamic>),
      operationResult: OperationResult.fromJson(
          json['operationResult'] as Map<String, dynamic>),
      refId: json['refId'],
      operationStatus: json['operationStatus'] as bool,
      statusCode: json['statusCode'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'result': result.toJson(),
      'operationResult': operationResult.toJson(),
      'refId': refId,
      'operationStatus': operationStatus,
      'statusCode': statusCode,
    };
  }
}

/// Kategoriler sonucu modeli
class CategoriesResult {
  final int totalCount;
  final List<CategoryResponseModel> categories;
  final int statusCode;
  final String? message;
  final String timestamp;

  const CategoriesResult({
    required this.totalCount,
    required this.categories,
    required this.statusCode,
    this.message,
    required this.timestamp,
  });

  factory CategoriesResult.fromJson(Map<String, dynamic> json) {
    return CategoriesResult(
      totalCount: json['totalCount'] as int,
      categories: (json['categories'] as List<dynamic>)
          .map((categoryJson) => CategoryResponseModel.fromJson(
              categoryJson as Map<String, dynamic>))
          .toList(),
      statusCode: json['statusCode'] as int,
      message: json['message'] as String?,
      timestamp: json['timestamp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'totalCount': totalCount,
      'categories': categories.map((category) => category.toJson()).toList(),
      'statusCode': statusCode,
      'message': message,
      'timestamp': timestamp,
    };
  }
}

/// Operasyon sonucu modeli
class OperationResult {
  final int referenceId;
  final String messageTitle;
  final String messageContent;
  final String messageDetail;
  final int result;

  const OperationResult({
    required this.referenceId,
    required this.messageTitle,
    required this.messageContent,
    required this.messageDetail,
    required this.result,
  });

  factory OperationResult.fromJson(Map<String, dynamic> json) {
    return OperationResult(
      referenceId: json['referenceId'] as int,
      messageTitle: json['messageTitle'] as String,
      messageContent: json['messageContent'] as String,
      messageDetail: json['messageDetail'] as String,
      result: json['result'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'referenceId': referenceId,
      'messageTitle': messageTitle,
      'messageContent': messageContent,
      'messageDetail': messageDetail,
      'result': result,
    };
  }
}
