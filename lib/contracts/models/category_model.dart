import 'package:flutter/material.dart';

import '../../shared/helpers/dynamic_icon_helper.dart';

/// Kategori modeli - Farklı projelerde kullanılabilir
class CategoryModel {
  final String id;
  final String name;
  final IconData icon;
  final Color iconColor;
  final String? description;
  final VoidCallback? onTap;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.iconColor,
    this.description,
    this.onTap,
  });

  /// Kopya oluşturma metodu
  CategoryModel copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? iconColor,
    String? description,
    VoidCallback? onTap,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      description: description ?? this.description,
      onTap: onTap ?? this.onTap,
    );
  }

  /// JSON'dan model oluşturma
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as String,
      name: json['name'] as String,
      icon: iconFromString(json['icon'] as String),
      iconColor: Color(json['iconColor'] as int),
      description: json['description'] as String?,
    );
  }

  /// Model'i JSON'a çevirme
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': _iconToString(icon),
      'iconColor': iconColor.value,
      'description': description,
    };
  }

  /// String'den IconData'ya çevirme - يستخدم النظام الديناميكي الجديد
  static IconData iconFromString(String iconString) {
    return DynamicIconHelper.getIconFromString(iconString);
  }

  /// النظام القديم للأيقونات - محفوظ للتوافق مع الإصدارات السابقة
  static IconData _legacyIconFromString(String iconString) {
    switch (iconString) {
      // Mevcut ikonlar
      case 'saw':
        return Icons.content_cut;
      case 'compass':
        return Icons.explore;
      case 'flag':
        return Icons.flag;
      case 'paw':
      case 'pets':
        return Icons.pets;
      case 'hammer':
        return Icons.build;
      case 'paint':
        return Icons.format_paint;
      case 'building':
        return Icons.account_balance;
      case 'solar':
        return Icons.solar_power;

      // Yeni ikonlar - API'den gelen veriler için
      case 'favorite':
        return Icons.favorite;
      case 'assignment':
        return Icons.assignment;
      case 'gavel':
        return Icons.gavel;
      case 'inventory_2':
        return Icons.inventory_2;
      case 'local_shipping':
        return Icons.local_shipping;
      case 'biotech':
        return Icons.biotech;
      case 'car_rental':
        return Icons.car_rental;
      case 'hotel':
        return Icons.hotel;
      case 'celebration':
        return Icons.celebration;
      case 'sports_esports':
        return Icons.sports_esports;

      // Ek yaygın ikonlar
      case 'medical_services':
        return Icons.medical_services;
      case 'restaurant':
        return Icons.restaurant;
      case 'shopping_cart':
        return Icons.shopping_cart;
      case 'school':
        return Icons.school;
      case 'work':
        return Icons.work;
      case 'home':
        return Icons.home;
      case 'business':
        return Icons.business;
      case 'local_hospital':
        return Icons.local_hospital;
      case 'fitness_center':
        return Icons.fitness_center;
      case 'spa':
        return Icons.spa;
      case 'local_pharmacy':
        return Icons.local_pharmacy;
      case 'construction':
        return Icons.construction;
      case 'electrical_services':
        return Icons.electrical_services;
      case 'plumbing':
        return Icons.plumbing;
      case 'cleaning_services':
        return Icons.cleaning_services;
      case 'design_services':
        return Icons.design_services;
      case 'computer':
        return Icons.computer;
      case 'phone':
        return Icons.phone;
      case 'camera_alt':
        return Icons.camera_alt;
      case 'music_note':
        return Icons.music_note;
      case 'book':
        return Icons.book;
      case 'sports':
        return Icons.sports;
      case 'directions_car':
        return Icons.directions_car;
      case 'flight':
        return Icons.flight;
      case 'train':
        return Icons.train;
      case 'directions_bus':
        return Icons.directions_bus;

      default:
        return Icons.category;
    }
  }

  /// IconData'dan String'e çevirme
  static String _iconToString(IconData icon) {
    // Mevcut ikonlar
    if (icon == Icons.content_cut) return 'saw';
    if (icon == Icons.explore) return 'compass';
    if (icon == Icons.flag) return 'flag';
    if (icon == Icons.pets) return 'pets';
    if (icon == Icons.build) return 'hammer';
    if (icon == Icons.format_paint) return 'paint';
    if (icon == Icons.account_balance) return 'building';
    if (icon == Icons.solar_power) return 'solar';

    // Yeni ikonlar
    if (icon == Icons.favorite) return 'favorite';
    if (icon == Icons.assignment) return 'assignment';
    if (icon == Icons.gavel) return 'gavel';
    if (icon == Icons.inventory_2) return 'inventory_2';
    if (icon == Icons.local_shipping) return 'local_shipping';
    if (icon == Icons.biotech) return 'biotech';
    if (icon == Icons.car_rental) return 'car_rental';
    if (icon == Icons.hotel) return 'hotel';
    if (icon == Icons.celebration) return 'celebration';
    if (icon == Icons.sports_esports) return 'sports_esports';

    // Ek ikonlar
    if (icon == Icons.medical_services) return 'medical_services';
    if (icon == Icons.restaurant) return 'restaurant';
    if (icon == Icons.shopping_cart) return 'shopping_cart';
    if (icon == Icons.school) return 'school';
    if (icon == Icons.work) return 'work';
    if (icon == Icons.home) return 'home';
    if (icon == Icons.business) return 'business';
    if (icon == Icons.local_hospital) return 'local_hospital';
    if (icon == Icons.fitness_center) return 'fitness_center';
    if (icon == Icons.spa) return 'spa';
    if (icon == Icons.local_pharmacy) return 'local_pharmacy';
    if (icon == Icons.construction) return 'construction';
    if (icon == Icons.electrical_services) return 'electrical_services';
    if (icon == Icons.plumbing) return 'plumbing';
    if (icon == Icons.cleaning_services) return 'cleaning_services';
    if (icon == Icons.design_services) return 'design_services';
    if (icon == Icons.computer) return 'computer';
    if (icon == Icons.phone) return 'phone';
    if (icon == Icons.camera_alt) return 'camera_alt';
    if (icon == Icons.music_note) return 'music_note';
    if (icon == Icons.book) return 'book';
    if (icon == Icons.sports) return 'sports';
    if (icon == Icons.directions_car) return 'directions_car';
    if (icon == Icons.flight) return 'flight';
    if (icon == Icons.train) return 'train';
    if (icon == Icons.directions_bus) return 'directions_bus';

    return 'category';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CategoryModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'CategoryModel(id: $id, name: $name, icon: $icon, iconColor: $iconColor)';
  }
}
