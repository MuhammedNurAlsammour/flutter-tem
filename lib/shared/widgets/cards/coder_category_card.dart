import 'package:flutter/material.dart';

import '../../../contracts/models/category_model.dart';

/// CoderCategoryCard - Yeniden kullanılabilir kategori kartı widget'ı
/// Bu widget, kategori bilgilerini güzel bir kart formatında gösterir
class CoderCategoryCard extends StatelessWidget {
  /// Kategori modeli - gerekli parametre
  final CategoryModel category;

  /// Tıklama fonksiyonu - opsiyonel
  final VoidCallback? onTap;

  /// Kart genişliği - varsayılan 100
  final double width;

  /// Kart yüksekliği - opsiyonel, otomatik hesaplanır
  final double? height;

  /// Margin değeri - varsayılan EdgeInsets.only(right: 12)
  final EdgeInsets margin;

  /// Padding değeri - varsayılan EdgeInsets.all(12)
  final EdgeInsets padding;

  /// Border radius - varsayılan 16
  final double borderRadius;

  /// Shadow blur radius - varsayılan 6
  final double shadowBlurRadius;

  /// Shadow opacity - varsayılan 0.08
  final double shadowOpacity;

  /// İkon boyutu - varsayılan 20
  final double iconSize;

  /// İkon container boyutu - varsayılan 40x40
  final double iconContainerSize;

  /// Metin boyutu - varsayılan 11
  final double fontSize;

  /// Maksimum satır sayısı - varsayılan 2
  final int maxLines;

  /// Text color - opsiyonel, varsayılan null (otomatik)
  final Color? textColor;

  /// Background color - opsiyonel, varsayılan Colors.white
  final Color? backgroundColor;

  /// Constructor - final properties ile
  const CoderCategoryCard({
    super.key,
    required this.category,
    this.onTap,
    this.width = 100,
    this.height,
    this.margin = const EdgeInsets.only(right: 12),
    this.padding = const EdgeInsets.all(12),
    this.borderRadius = 16,
    this.shadowBlurRadius = 6,
    this.shadowOpacity = 0.08,
    this.iconSize = 20,
    this.iconContainerSize = 40,
    this.fontSize = 11,
    this.maxLines = 2,
    this.textColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        margin: margin,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.white,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(shadowOpacity),
              blurRadius: shadowBlurRadius,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Padding(
          padding: padding,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // İkon container - daha büyük ve belirgin
              Container(
                width: iconContainerSize,
                height: iconContainerSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: category.iconColor.withOpacity(0.15),
                ),
                child: Icon(
                  category.icon,
                  size: iconSize,
                  color: category.iconColor,
                ),
              ),

              const SizedBox(height: 8),

              // Kategori adı - daha iyi tipografi
              Flexible(
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: textColor ??
                            const Color(0xFF2E7D32), // Dark green text
                        fontSize: fontSize,
                      ),
                  textAlign: TextAlign.center,
                  maxLines: maxLines,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
