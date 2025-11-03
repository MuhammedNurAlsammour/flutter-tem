import 'package:flutter/material.dart';

import '../../../core/theme/theme_service.dart';
import '../../../features/area-definitions/contracts/models/province_definition_model.dart';

/// CoderProvinceCard - Modern ve yeniden kullanılabilir il kartı widget'ı
/// Bu widget, il bilgilerini modern bir kart formatında gösterir
class CoderProvinceCard extends StatelessWidget {
  /// İl modeli - gerekli parametre
  final ProvinceDefinitionModel province;

  /// Seçili durumu - varsayılan false
  final bool isSelected;

  /// Tıklama fonksiyonu - opsiyonel
  final VoidCallback? onTap;

  /// Icon boyutu - varsayılan 40
  final double iconSize;

  /// Icon container boyutu - varsayılan 56
  final double iconContainerSize;

  /// Border radius - varsayılan 16
  final double borderRadius;

  /// Font boyutu - varsayılan 14
  final double fontSize;

  /// Constructor - final properties ile
  const CoderProvinceCard({
    super.key,
    required this.province,
    this.isSelected = false,
    this.onTap,
    this.iconSize = 40,
    this.iconContainerSize = 56,
    this.borderRadius = 16,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, child) {
        final colors =
            ThemeService().getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();

        final primaryColor = colors.primary;

        return Material(
          color: Colors.transparent,
          elevation: 0,
          borderRadius: BorderRadius.circular(borderRadius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(borderRadius),
            splashColor: primaryColor.withOpacity(0.1),
            highlightColor: primaryColor.withOpacity(0.05),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              decoration: BoxDecoration(
                // Modern flat design - خلفية بيضاء للكروت غير المحددة
                color: isSelected ? primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(
                  color:
                      isSelected ? primaryColor : Colors.grey.withOpacity(0.2),
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: [
                  // ظلال ناعمة وحديثة
                  BoxShadow(
                    color: isSelected
                        ? primaryColor.withOpacity(0.3)
                        : Colors.black.withOpacity(0.06),
                    blurRadius: isSelected ? 12 : 8,
                    offset: const Offset(0, 4),
                    spreadRadius: isSelected ? 2 : 0,
                  ),
                  // ظل داخلي خفيف للعمق
                  if (isSelected)
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                      spreadRadius: -2,
                    ),
                ],
              ),
              child: Stack(
                children: [
                  // Ana içerik - محاذاة في المنتصف
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Icon container - تصميم عصري مع خلفية دائرية
                          Center(
                            child: Container(
                              width: iconContainerSize,
                              height: iconContainerSize,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected
                                    ? Colors.white.withOpacity(0.2)
                                    : primaryColor.withOpacity(0.1),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.location_city_rounded,
                                  size: iconSize,
                                  color:
                                      isSelected ? Colors.white : primaryColor,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          // İl adı - تحسينات الطباعة
                          Center(
                            child: Text(
                              province.provinceName ?? '',
                              textAlign: TextAlign.center,
                              textDirection: TextDirection.rtl,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : colors.onSurface,
                                fontSize: fontSize,
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                letterSpacing: 0.2,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Seçim göstergesi - علامة اختيار حديثة
                  if (isSelected)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                              spreadRadius: 0,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: primaryColor,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
