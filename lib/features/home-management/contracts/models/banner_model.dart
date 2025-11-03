import 'package:json_annotation/json_annotation.dart';

part 'banner_model.g.dart';

@JsonSerializable()
class BannerModel {
  final String? id;
  final String? customerId;
  final String? authCustomerId;
  final String? authCustomerName;
  final String? authUserId;
  final String? authUserName;
  final String? createUserId;
  final String? createUserName;
  final String? updateUserId;
  final String? updateUserName;
  @JsonKey(name: 'rowCreatedDate')
  final DateTime? rowCreatedDate;
  @JsonKey(name: 'rowUpdatedDate')
  final DateTime? rowUpdatedDate;
  final bool? rowIsActive;
  final bool? rowIsDeleted;
  final String? title;
  final String? businessId;
  final String? businessName;
  final String? provinceId;
  final String? description;
  final String? photo;
  final String? thumbnail;
  @JsonKey(name: 'photoUrl')
  final String? photoUrl;
  @JsonKey(name: 'thumbnailUrl')
  final String? thumbnailUrl;
  final String? photoContentType;
  final String? linkUrl;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool? isActive;
  final int? orderIndex;
  final String? icon;

  const BannerModel({
    this.id,
    this.customerId,
    this.authCustomerId,
    this.authCustomerName,
    this.authUserId,
    this.authUserName,
    this.createUserId,
    this.createUserName,
    this.updateUserId,
    this.updateUserName,
    this.rowCreatedDate,
    this.rowUpdatedDate,
    this.rowIsActive,
    this.rowIsDeleted,
    this.title,
    this.businessId,
    this.businessName,
    this.provinceId,
    this.description,
    this.photo,
    this.thumbnail,
    this.photoUrl,
    this.thumbnailUrl,
    this.photoContentType,
    this.linkUrl,
    this.startDate,
    this.endDate,
    this.isActive,
    this.orderIndex,
    this.icon,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) =>
      _$BannerModelFromJson(json);

  Map<String, dynamic> toJson() => _$BannerModelToJson(this);

  // Helper methods
  String get displayTitle => title ?? 'بدون عنوان';
  String get displayDescription => description ?? '';
  String get imageUrl => photoUrl ?? thumbnailUrl ?? photo ?? '';
  bool get isCurrentlyActive {
    print('Checking banner active status:'); // Debug print
    print('  isActive: $isActive'); // Debug print
    print('  startDate: $startDate'); // Debug print
    print('  endDate: $endDate'); // Debug print

    // isActive false ise banner'ı pasif yap
    if (isActive == false) {
      print('  Banner is inactive (isActive = false)'); // Debug print
      return false;
    }

    final now = DateTime.now();
    print('  Current date: $now'); // Debug print

    // Gelecekteki banner'ları geçici olarak test için izin ver
    // if (startDate != null && now.isBefore(startDate!)) return false;

    // Test için endDate kontrolünü geçici olarak devre dışı bırak
    // Sadece geçmiş endDate'leri filtrele, gelecekteki banner'ları göster
    // if (endDate != null && now.isAfter(endDate!)) {
    //   print('  Banner expired (current date after endDate)'); // Debug print
    //   return false;
    // }

    // PhotoUrl varsa aktif olarak kabul et
    if (photoUrl != null && photoUrl!.isNotEmpty) {
      print('  Banner is active (has photoUrl)'); // Debug print
      return true;
    }

    // Test için tüm banner'ları aktif kabul et
    print('  Banner is active (default)'); // Debug print
    return true;
  }

  // Convert to display model
  BannerDisplayModel toDisplayModel() {
    return BannerDisplayModel(
      id: id ?? '',
      title: displayTitle,
      description: displayDescription,
      imageUrl: imageUrl,
      linkUrl: linkUrl,
      isActive: isCurrentlyActive,
      orderIndex: orderIndex ?? 0,
    );
  }
}

@JsonSerializable()
class BannerDisplayModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String? linkUrl;
  final bool isActive;
  final int orderIndex;

  const BannerDisplayModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    this.linkUrl,
    required this.isActive,
    required this.orderIndex,
  });

  factory BannerDisplayModel.fromJson(Map<String, dynamic> json) =>
      _$BannerDisplayModelFromJson(json);

  Map<String, dynamic> toJson() => _$BannerDisplayModelToJson(this);
}
