// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banner_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BannerModel _$BannerModelFromJson(Map<String, dynamic> json) => BannerModel(
      id: json['id'] as String?,
      customerId: json['customerId'] as String?,
      authCustomerId: json['authCustomerId'] as String?,
      authCustomerName: json['authCustomerName'] as String?,
      authUserId: json['authUserId'] as String?,
      authUserName: json['authUserName'] as String?,
      createUserId: json['createUserId'] as String?,
      createUserName: json['createUserName'] as String?,
      updateUserId: json['updateUserId'] as String?,
      updateUserName: json['updateUserName'] as String?,
      rowCreatedDate: json['rowCreatedDate'] == null
          ? null
          : DateTime.parse(json['rowCreatedDate'] as String),
      rowUpdatedDate: json['rowUpdatedDate'] == null
          ? null
          : DateTime.parse(json['rowUpdatedDate'] as String),
      rowIsActive: json['rowIsActive'] as bool?,
      rowIsDeleted: json['rowIsDeleted'] as bool?,
      title: json['title'] as String?,
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      provinceId: json['provinceId'] as String?,
      description: json['description'] as String?,
      photo: json['photo'] as String?,
      thumbnail: json['thumbnail'] as String?,
      photoUrl: json['photoUrl'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      photoContentType: json['photoContentType'] as String?,
      linkUrl: json['linkUrl'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      isActive: json['isActive'] as bool?,
      orderIndex: (json['orderIndex'] as num?)?.toInt(),
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$BannerModelToJson(BannerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'authCustomerId': instance.authCustomerId,
      'authCustomerName': instance.authCustomerName,
      'authUserId': instance.authUserId,
      'authUserName': instance.authUserName,
      'createUserId': instance.createUserId,
      'createUserName': instance.createUserName,
      'updateUserId': instance.updateUserId,
      'updateUserName': instance.updateUserName,
      'rowCreatedDate': instance.rowCreatedDate?.toIso8601String(),
      'rowUpdatedDate': instance.rowUpdatedDate?.toIso8601String(),
      'rowIsActive': instance.rowIsActive,
      'rowIsDeleted': instance.rowIsDeleted,
      'title': instance.title,
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'provinceId': instance.provinceId,
      'description': instance.description,
      'photo': instance.photo,
      'thumbnail': instance.thumbnail,
      'photoUrl': instance.photoUrl,
      'thumbnailUrl': instance.thumbnailUrl,
      'photoContentType': instance.photoContentType,
      'linkUrl': instance.linkUrl,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'isActive': instance.isActive,
      'orderIndex': instance.orderIndex,
      'icon': instance.icon,
    };

BannerDisplayModel _$BannerDisplayModelFromJson(Map<String, dynamic> json) =>
    BannerDisplayModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      imageUrl: json['imageUrl'] as String,
      linkUrl: json['linkUrl'] as String?,
      isActive: json['isActive'] as bool,
      orderIndex: (json['orderIndex'] as num).toInt(),
    );

Map<String, dynamic> _$BannerDisplayModelToJson(BannerDisplayModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'linkUrl': instance.linkUrl,
      'isActive': instance.isActive,
      'orderIndex': instance.orderIndex,
    };
