import 'package:flutter/material.dart';

/// CoderTextImageCard - Yeniden kullanılabilir metin ve resim kartı widget'ı
/// Bu widget, metin ve resim bilgilerini güzel bir kart formatında gösterir
class CoderTextImageCard extends StatelessWidget {
  /// Kart metni - gerekli parametre
  final String text;

  /// Resim kaynağı - gerekli parametre (asset path veya network URL)
  final String? imageSrc;

  /// Icon - opsiyonel (eğer icon kullanılacaksa)
  final IconData? icon;

  /// Icon color - opsiyonel
  final Color? iconColor;

  /// Tıklama fonksiyonu - opsiyonel
  final VoidCallback? onTap;

  /// Kart genişliği - varsayılan 120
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

  /// Resim boyutu - varsayılan 60x60
  final double imageSize;

  /// Metin boyutu - varsayılan 12
  final double fontSize;

  /// Maksimum satır sayısı - varsayılan 2
  final int maxLines;

  /// Text color - opsiyonel, varsayılan null (otomatik)
  final Color? textColor;

  /// Background color - opsiyonel, varsayılan Colors.white
  final Color? backgroundColor;

  /// Resim tipi - varsayılan asset
  final ImageType imageType;

  /// Constructor - final properties ile
  const CoderTextImageCard({
    super.key,
    required this.text,
    this.imageSrc,
    this.icon,
    this.iconColor,
    this.onTap,
    this.width = 120,
    this.height,
    this.margin = const EdgeInsets.only(right: 12),
    this.padding = const EdgeInsets.all(12),
    this.borderRadius = 16,
    this.shadowBlurRadius = 6,
    this.shadowOpacity = 0.08,
    this.imageSize = 60,
    this.fontSize = 12,
    this.maxLines = 2,
    this.imageType = ImageType.asset,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: [
              // Resim veya Icon container - في الأعلى
              Container(
                width: imageSize,
                height: imageSize,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.withOpacity(0.1),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: _buildContent(),
                ),
              ),

              const SizedBox(height: 8),

              // Metin - في الأسفل
              Expanded(
                child: Text(
                  text,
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

  /// İçerik widget'ını oluşturur (resim veya icon)
  Widget _buildContent() {
    // Eğer icon varsa, icon göster (بدون خلفية دائرية)
    if (icon != null) {
      return Icon(
        icon,
        size: imageSize * 0.6,
        color: iconColor ?? Colors.grey,
      );
    }

    // Eğer imageSrc varsa, resim göster
    if (imageSrc != null && imageSrc!.isNotEmpty) {
      return _buildImage();
    }

    // Varsayılan placeholder
    return Container(
      width: imageSize,
      height: imageSize,
      color: Colors.grey.withOpacity(0.3),
      child: Icon(
        Icons.image,
        size: imageSize * 0.5,
        color: Colors.grey,
      ),
    );
  }

  /// Resim widget'ını oluşturur
  Widget _buildImage() {
    switch (imageType) {
      case ImageType.asset:
        return Image.asset(
          imageSrc!,
          width: imageSize,
          height: imageSize,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: imageSize,
              height: imageSize,
              color: Colors.grey.withOpacity(0.3),
              child: Icon(
                Icons.image_not_supported,
                size: imageSize * 0.5,
                color: Colors.grey,
              ),
            );
          },
        );
      case ImageType.network:
        return Image.network(
          imageSrc!,
          width: imageSize,
          height: imageSize,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              width: imageSize,
              height: imageSize,
              color: Colors.grey.withOpacity(0.3),
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                          loadingProgress.expectedTotalBytes!
                      : null,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              width: imageSize,
              height: imageSize,
              color: Colors.grey.withOpacity(0.3),
              child: Icon(
                Icons.image_not_supported,
                size: imageSize * 0.5,
                color: Colors.grey,
              ),
            );
          },
        );
      case ImageType.memory:
        // For memory images, you would need to pass the Uint8List
        // This is a placeholder implementation
        return Container(
          width: imageSize,
          height: imageSize,
          color: Colors.grey.withOpacity(0.3),
          child: Icon(
            Icons.image,
            size: imageSize * 0.5,
            color: Colors.grey,
          ),
        );
    }
  }
}

/// Resim tipi enum'u
enum ImageType {
  asset,
  network,
  memory,
}
