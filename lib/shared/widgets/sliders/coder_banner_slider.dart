import 'dart:async';

import 'package:flutter/material.dart';

import '../../../features/home-management/contracts/models/banner_model.dart';

/// CoderBannerSlider - Yeniden kullanılabilir banner slider widget'ı
/// Bu widget, banner'ları otomatik kaydırmalı slider formatında gösterir
class CoderBannerSlider extends StatefulWidget {
  /// Banner listesi - gerekli parametre
  final List<BannerDisplayModel> banners;

  /// Tıklama fonksiyonu - opsiyonel
  final Function(BannerDisplayModel banner)? onBannerTap;

  /// Slider yüksekliği - varsayılan 180
  final double height;

  /// Border radius - varsayılan 16
  final double borderRadius;

  /// Margin değeri - varsayılan EdgeInsets.all(16)
  final EdgeInsets margin;

  /// Padding değeri - varsayılan EdgeInsets.zero
  final EdgeInsets padding;

  /// Otomatik kaydırma - varsayılan true
  final bool autoPlay;

  /// Kaydırma süresi - varsayılan 3 saniye
  final Duration autoPlayDuration;

  /// Sayfa göstergeleri - varsayılan true
  final bool showIndicators;

  /// Gösterge boyutu - varsayılan 8
  final double indicatorSize;

  /// Gösterge aralığı - varsayılan 4
  final double indicatorSpacing;

  /// Gösterge aktif rengi - varsayılan Colors.white
  final Color activeIndicatorColor;

  /// Gösterge pasif rengi - varsayılan Colors.white.withOpacity(0.3)
  final Color inactiveIndicatorColor;

  /// Constructor - final properties ile
  const CoderBannerSlider({
    super.key,
    required this.banners,
    this.onBannerTap,
    this.height = 180,
    this.borderRadius = 16,
    this.margin = const EdgeInsets.all(16),
    this.padding = EdgeInsets.zero,
    this.autoPlay = true,
    this.autoPlayDuration = const Duration(seconds: 3),
    this.showIndicators = true,
    this.indicatorSize = 8,
    this.indicatorSpacing = 4,
    this.activeIndicatorColor = Colors.white,
    this.inactiveIndicatorColor = const Color(0x4DFFFFFF),
  });

  @override
  State<CoderBannerSlider> createState() => _CoderBannerSliderState();
}

class _CoderBannerSliderState extends State<CoderBannerSlider> {
  late PageController _pageController;
  late Timer _autoPlayTimer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoPlay();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _autoPlayTimer.cancel();
    super.dispose();
  }

  /// Otomatik kaydırmayı başlat
  void _startAutoPlay() {
    if (widget.autoPlay && widget.banners.length > 1) {
      _autoPlayTimer = Timer.periodic(widget.autoPlayDuration, (timer) {
        if (_pageController.hasClients) {
          _currentIndex = (_currentIndex + 1) % widget.banners.length;
          _pageController.animateToPage(
            _currentIndex,
            duration: const Duration(milliseconds: 500),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  /// Otomatik kaydırmayı durdur
  void _stopAutoPlay() {
    _autoPlayTimer.cancel();
  }

  /// Otomatik kaydırmayı yeniden başlat
  void _restartAutoPlay() {
    _stopAutoPlay();
    _startAutoPlay();
  }

  @override
  Widget build(BuildContext context) {
    print(
        'CoderBannerSlider build called with ${widget.banners.length} banners'); // Debug print

    if (widget.banners.isEmpty) {
      print('No banners available, showing empty state'); // Debug print
      return _buildEmptyState();
    }

    print('Building banner slider with banners:'); // Debug print
    for (int i = 0; i < widget.banners.length; i++) {
      print(
          'Banner $i: ${widget.banners[i].title} - ${widget.banners[i].imageUrl}'); // Debug print
    }

    return Container(
      margin: widget.margin,
      height: widget.height,
      child: Column(
        children: [
          // Banner Slider
          Expanded(
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: _buildBannerSlider(),
            ),
          ),

          // Indicators
          if (widget.showIndicators && widget.banners.length > 1) ...[
            const SizedBox(height: 12),
            _buildIndicators(),
          ],
        ],
      ),
    );
  }

  /// Banner slider widget'ını oluşturur
  Widget _buildBannerSlider() {
    return PageView.builder(
      controller: _pageController,
      itemCount: widget.banners.length,
      // Kullanıcı etkileşiminde otomatik kaydırmayı yeniden başlat
      onPageChanged: (index) {
        setState(() {
          _currentIndex = index;
        });
        if (widget.autoPlay) {
          _restartAutoPlay();
        }
      },
      itemBuilder: (context, index) {
        final banner = widget.banners[index];
        return SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: _buildBannerCard(banner),
        );
      },
    );
  }

  /// Tek banner kartı oluşturur
  Widget _buildBannerCard(BannerDisplayModel banner) {
    return Container(
      margin: widget.padding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: GestureDetector(
          onTap: () => widget.onBannerTap?.call(banner),
          child: SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              children: [
                // Background Image
                _buildBackgroundImage(banner),

                // Gradient Overlay
                _buildGradientOverlay(),

                // Content
                _buildBannerContent(banner),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Arka plan resmini oluşturur
  Widget _buildBackgroundImage(BannerDisplayModel banner) {
    print('Banner Image URL: ${banner.imageUrl}'); // Debug print

    // URL boş mu kontrol et
    if (banner.imageUrl.isEmpty || banner.imageUrl == 'null') {
      print('Banner image URL is empty or null'); // Debug print
      return Container(
        color: Colors.grey.withOpacity(0.3),
        child: const Center(
          child: Icon(
            Icons.image_not_supported,
            size: 60,
            color: Colors.grey,
          ),
        ),
      );
    }

    // Network URL mi asset mi kontrol et
    if (banner.imageUrl.startsWith('http')) {
      // URL'yi temizle - boşluk ve yeni satır karakterlerini kaldır
      final cleanUrl = banner.imageUrl.trim().replaceAll(RegExp(r'\s+'), '');
      print(
          'Loading network image (original): ${banner.imageUrl}'); // Debug print
      print('Loading network image (cleaned): $cleanUrl'); // Debug print

      return Container(
        width: double.infinity,
        height: double.infinity,
        child: Image.network(
          cleanUrl,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit
              .cover, // Cover mode - resmi tüm alanı kaplayacak şekilde boyutlandır
          alignment: Alignment.center, // Merkez hizalama
          // Cache için headers ekle
          headers: const {
            'Accept': 'image/*',
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              print('Image loaded successfully'); // Debug print
              return child;
            }
            print(
                'Image loading progress: ${loadingProgress.cumulativeBytesLoaded}/${loadingProgress.expectedTotalBytes}'); // Debug print
            return Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey.withOpacity(0.3),
              child: const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            print('Image loading error: $error'); // Debug print
            print('Failed URL: $cleanUrl'); // Debug print
            return Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey.withOpacity(0.3),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.white,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Resim yüklenemedi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    } else {
      // Asset resmi
      return Container(
        width: double.infinity,
        height: double.infinity,
        child: Image.asset(
          banner.imageUrl,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit
              .cover, // Cover mode - resmi tüm alanı kaplayacak şekilde boyutlandır
          alignment: Alignment.center, // Merkez hizalama
          errorBuilder: (context, error, stackTrace) {
            print('Asset image loading error: $error'); // Debug print
            return Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.grey.withOpacity(0.3),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.image_not_supported,
                      size: 40,
                      color: Colors.white,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Asset bulunamadı',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    }
  }

  /// Gradient overlay oluşturur
  Widget _buildGradientOverlay() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.3),
          ],
        ),
      ),
    );
  }

  /// Banner içeriğini oluşturur
  Widget _buildBannerContent(BannerDisplayModel banner) {
    return Positioned(
      bottom: 16,
      left: 16,
      right: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          if (banner.title.isNotEmpty)
            Text(
              banner.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    offset: Offset(1, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),

          // Description
          if (banner.description.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              banner.description,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                shadows: [
                  Shadow(
                    color: Colors.black54,
                    offset: Offset(1, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }

  /// Sayfa göstergelerini oluşturur
  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: widget.banners.asMap().entries.map((entry) {
        final index = entry.key;
        return GestureDetector(
          onTap: () {
            // Indicator'a tıklandığında o sayfaya git
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            if (widget.autoPlay) {
              _restartAutoPlay();
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin:
                EdgeInsets.symmetric(horizontal: widget.indicatorSpacing / 2),
            width: widget.indicatorSize,
            height: widget.indicatorSize,
            decoration: BoxDecoration(
              color: index == _currentIndex
                  ? widget.activeIndicatorColor
                  : widget.inactiveIndicatorColor,
              shape: BoxShape.circle,
            ),
          ),
        );
      }).toList(),
    );
  }

  /// Boş durum widget'ı
  Widget _buildEmptyState() {
    return Container(
      margin: widget.margin,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(widget.borderRadius),
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_outlined,
              size: 48,
              color: Colors.grey,
            ),
            SizedBox(height: 8),
            Text(
              'لا توجد إعلانات متاحة',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
