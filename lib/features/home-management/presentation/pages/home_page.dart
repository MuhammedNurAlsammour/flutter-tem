import 'package:flutter/material.dart';

import '../../../../common/services/Auth/permissions_service.dart';
import '../../../../contracts/models/category_model.dart';
import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/localization/localization_extension.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../../shared/helpers/permissions_debug_helper.dart';
import '../../../../shared/helpers/storage_helper.dart';
import '../../../../shared/widgets/cards/coder_category_card.dart';
import '../../../../shared/widgets/cards/coder_text_image_card.dart';
import '../../../../shared/widgets/debug/storage_debug_widget.dart';
import '../../../../shared/widgets/error_widget.dart' as custom;
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/sliders/coder_banner_slider.dart';
import '../../../categorie-management/contracts/models/response/category_response_model.dart';
import '../../../categorie-management/presentation/pages/categories_all_page.dart';
import '../../../categorie-management/services/categorie_service.dart';
import '../../contracts/models/banner_model.dart';
import '../../contracts/models/banner_response_model.dart';
import '../../services/banners_service.dart';

/// Ana sayfa - Kategorileri grid formatında gösterir
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late CategorieService _categorieService;
  late BannersService _bannersService;
  late PermissionsService _permissionsService;
  List<CategoryModel> _categories = [];
  List<BannerDisplayModel> _banners = [];
  bool _isLoading = false;
  bool _isBannersLoading = false;
  String? _errorMessage;
  String? _bannersErrorMessage;

  // Scroll controllers for perfect synchronized scrolling - حركة متزامنة مثالية
  late ScrollController _firstRowController;
  late ScrollController _secondRowController;
  bool _isFirstRowScrolling = false; // Scroll durumu kontrolü
  bool _isSecondRowScrolling = false; // Scroll durumu kontrolü

  @override
  void initState() {
    super.initState();
    _categorieService = locate<CategorieService>();
    _permissionsService = locate<PermissionsService>();
    try {
      _bannersService = locate<BannersService>();
    } catch (e) {
      // Fallback to empty constructor if dependency injection fails
      _bannersService = BannersService.empty();
    }
    // ScrollController physics ile daha iyi performans
    _firstRowController = ScrollController();
    _secondRowController = ScrollController();
    _setupPerfectSynchronizedScrolling();
    _loadCategories();
    _loadBanners();
  }

  /// Perfect synchronized scrolling setup - حركة متزامنة مثالية بدون تأخير مع دعم RTL
  void _setupPerfectSynchronizedScrolling() {
    _firstRowController.addListener(() {
      // Sadece birinci satır scroll edilirse ikincisini de aynı pozisyona getir
      if (!_isSecondRowScrolling &&
          _firstRowController.hasClients &&
          _secondRowController.hasClients) {
        _isFirstRowScrolling = true;
        // Anında pozisyon eşitleme - hiç gecikme yok مع دعم RTL
        _secondRowController.jumpTo(_firstRowController.offset);
        _isFirstRowScrolling = false;
      }
    });

    _secondRowController.addListener(() {
      // Sadece ikinci satır scroll edilirse birincisini de aynı pozisyona getir
      if (!_isFirstRowScrolling &&
          _firstRowController.hasClients &&
          _secondRowController.hasClients) {
        _isSecondRowScrolling = true;
        // Anında pozisyon eşitleme - hiç gecikme yok مع دعم RTL
        _firstRowController.jumpTo(_secondRowController.offset);
        _isSecondRowScrolling = false;
      }
    });
  }

  @override
  void dispose() {
    _firstRowController.dispose();
    _secondRowController.dispose();
    super.dispose();
  }

  // ==================== 🔄 API & Loading Section ====================
  /// Kategorileri yükleme
  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _categorieService.read(
        page: 0,
        size: 100,
      );

      if (response != null && response['result'] != null) {
        final categoriesResult = CategoriesResult.fromJson(response['result']);

        setState(() {
          _categories = categoriesResult.categories
              .map((category) => category.toCategoryModel())
              .toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = context.tr('error');
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = '${context.tr('error')}: $e';
        _isLoading = false;
      });
    }
  }

  /// Sayfayı yenileme
  Future<void> _refreshCategories() async {
    await _loadCategories();
  }

  /// Banner'ları yükleme
  Future<void> _loadBanners() async {
    if (!await _permissionsService
        .checkUserPermission("DELETE.Deleting.RemoveCustomer")) {
      return;
    }
    setState(() {
      _isBannersLoading = true;
      _bannersErrorMessage = null;
    });

    try {
      final response = await _bannersService.read();
      print('Banner API Response: $response'); // Debug print

      if (response != null && response['result'] != null) {
        print('Result object: ${response['result']}'); // Debug print

        try {
          final bannerResponse = BannerResponse.fromJson(response);
          print('BannerResponse parsed successfully'); // Debug print
          print(
              'Total banners in result: ${bannerResponse.result.banners.length}'); // Debug print
          print(
              'Active banners count: ${bannerResponse.activeBanners.length}'); // Debug print

          // Debug her banner için
          for (int i = 0; i < bannerResponse.result.banners.length; i++) {
            final banner = bannerResponse.result.banners[i];
            print(
                'Banner $i: ${banner.title} - Active: ${banner.isCurrentlyActive} - ImageUrl: ${banner.imageUrl}'); // Debug print
          }

          // Tüm banner'ları al (aktif olmasalar bile) - sadece geçerli imageUrl'leri olanları al
          final allBanners = bannerResponse.result.banners
              .where((banner) =>
                  banner.imageUrl.isNotEmpty && banner.imageUrl != 'null')
              .map((banner) => banner.toDisplayModel())
              .toList();

          // Aktif banner'ları da al
          final activeBanners = bannerResponse.activeBanners
              .where((banner) =>
                  banner.imageUrl.isNotEmpty && banner.imageUrl != 'null')
              .toList();

          print(
              'All banners with valid URLs: ${allBanners.length}'); // Debug print
          print(
              'Active banners with valid URLs: ${activeBanners.length}'); // Debug print

          // Önce aktif olanları, sonra diğerlerini ekle
          final validBanners = [
            ...activeBanners,
            ...allBanners.where((b) => !activeBanners.any((a) => a.id == b.id))
          ];

          print('Valid banners count: ${validBanners.length}'); // Debug print

          setState(() {
            _banners = validBanners;
            _isBannersLoading = false;
          });
        } catch (parseError) {
          print('BannerResponse parsing error: $parseError'); // Debug print
          setState(() {
            _bannersErrorMessage = '${context.tr('error')}: $parseError';
            _isBannersLoading = false;
          });
        }
      } else {
        setState(() {
          _bannersErrorMessage = context.tr('error');
          _isBannersLoading = false;
        });
      }
    } catch (e) {
      print('Banner loading error: $e'); // Debug print
      setState(() {
        _bannersErrorMessage = '${context.tr('error')}: $e';
        _isBannersLoading = false;
      });
    }
  }

  // ==================== 🎨 UI Section ====================
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, child) {
        final themeService = ThemeService();
        final colors =
            themeService.getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();

        return AppLayout(
          title: context.tr('home'),
          child: _buildBody(colors),
        );
      },
    );
  }

  /// Ana body widget'ı
  Widget _buildBody(ThemeColors colors) {
    return Container(
      color: colors.background, // استخدام لون الخلفية من الثيم
      child: SafeArea(
        child: _buildContent(colors),
      ),
    );
  }

  /// Ana içerik widget'ı
  Widget _buildContent(ThemeColors colors) {
    if (_isLoading) {
      return const Center(
        child: LoadingWidget(),
      );
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            custom.CustomErrorWidget(
              message: _errorMessage!,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _refreshCategories,
              child: Text(context.tr('retry')),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshCategories,
      child: SingleChildScrollView(
        // Physics محسنة للحركة السلسة والاستجابة
        physics: const BouncingScrollPhysics(
          parent: AlwaysScrollableScrollPhysics(),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Banners Section
            FutureBuilder<Widget>(
              future: _buildBannersSection(colors),
              builder: (context, snapshot) {
                if (snapshot.hasData) {
                  return snapshot.data!;
                }
                return const SizedBox.shrink();
              },
            ),

            const SizedBox(height: 16),

            // Categories Section
            if (_categories.isNotEmpty) ...[
              _buildCategoriesSection(colors),
            ] else ...[
              _buildEmptyState(colors),
            ],
            const SizedBox(height: 16),

            _buildServicesSection(colors),

            const SizedBox(height: 16),
            // Quick Actions Section
            _buildQuickActionsSection(colors),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  // ==================== 📊 DTO & Services Section ====================
  // 📋 Services Data
  /// Get services data for demonstration
  List<Map<String, dynamic>> _getServicesData() {
    return [
      {
        'text': context.tr('job_seekers'),
        'imageSrc': 'assets/Al-waseelahSy/lookjob.png',
        'imageType': ImageType.asset,
      },
      {
        'text': context.tr('job_opportunities'),
        'imageSrc': 'assets/Al-waseelahSy/lookjob.png',
        'imageType': ImageType.asset,
      },
      {
        'text': context.tr('prayer_times'),
        'imageSrc': 'assets/Al-waseelahSy/prayer.png',
        'imageType': ImageType.asset,
      },
      {
        'text': context.tr('exchange_rate'),
        'imageSrc': 'assets/Al-waseelahSy/money.png',
        'imageType': ImageType.asset,
      },
      {
        'text': context.tr('weather'),
        'imageSrc': 'assets/Al-waseelahSy/weather.png',
        'imageType': ImageType.asset,
      },
      // إضافة زر Storage Debug للتطوير
      {
        'text': context.tr('storage_debug'),
        'imageSrc': 'assets/Al-waseelahSy/weather.png', // أيقونة مؤقتة
        'imageType': ImageType.asset,
        'isDebug': true,
      },
      // إضافة زر تشخيص الصلاحيات
      {
        'text': context.tr('permissions_debug'),
        'imageSrc': 'assets/Al-waseelahSy/weather.png', // أيقونة مؤقتة
        'imageType': ImageType.asset,
        'isDebug': true,
      },
    ];
  }

  // ==================== 🛠️ Helper Methods ====================
  /// إنشاء بانر افتراضي بصورة Qareeb
  List<BannerDisplayModel> _getDefaultBanners() {
    return [
      BannerDisplayModel(
        id: 'default_qareeb_banner',
        title: '', //مرحباً بكم في قريب
        description: '', //منصتكم للأعمال والخدمات
        imageUrl: 'assets/images/Qareeb_banners.png',
        linkUrl: null,
        isActive: true,
        orderIndex: 0,
      ),
      BannerDisplayModel(
        id: 'default_qareeb_banner2',
        title: '',
        description: '',
        imageUrl: 'assets/images/slogan.png',
        linkUrl: null,
        isActive: true,
        orderIndex: 1,
      ),
    ];
  }

  /// فتح Storage Debug Widget لعرض محتويات التخزين
  void _openStorageDebug() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const StorageDebugWidget(),
      ),
    );
  }

  /// تشخيص مشاكل الصلاحيات
  void _diagnosePermissions() async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('diagnosing_permissions')),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.orange,
      ),
    );

    // تشخيص شامل
    await PermissionsDebugHelper.diagnosePermissionsIssues();

    // محاولة إعادة جلب الصلاحيات
    await PermissionsDebugHelper.refreshPermissionsManually();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('diagnosis_complete')),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
      ),
    );
  }

  // ==================== 🎨 UI Components ====================
  /// 📊 Banners Section
  Future<Widget> _buildBannersSection(ThemeColors colors) async {
    if (!await _permissionsService
        .checkUserPermission("DELETE.Deleting.RemoveCustomer")) {
      return const SizedBox.shrink();
    }
    if (_isBannersLoading) {
      return Container(
        margin: const EdgeInsets.only(top: 0, left: 16, right: 16, bottom: 16),
        height: 200,
        child: const Center(
          child: LoadingWidget(),
        ),
      );
    }

    if (_bannersErrorMessage != null) {
      return Container(
        margin: const EdgeInsets.only(top: 0, left: 16, right: 16, bottom: 16),
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              custom.CustomErrorWidget(
                message: _bannersErrorMessage!,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _loadBanners,
                child: Text(context.tr('retry')),
              ),
            ],
          ),
        ),
      );
    }

    // إذا لم توجد بانرز، أضف بانر افتراضي بصورة Qareeb
    List<BannerDisplayModel> displayBanners =
        _banners.isNotEmpty ? _banners : _getDefaultBanners();

    return Container(
      child: Column(
        crossAxisAlignment: context.isArabic
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          // Title
          Padding(
            padding: context.isArabic
                ? const EdgeInsets.only(right: 16)
                : const EdgeInsets.only(left: 16),
          ),

          // Banner Slider
          CoderBannerSlider(
            banners: displayBanners,
            inactiveIndicatorColor: colors.accent,
            activeIndicatorColor: colors.primary,
            onBannerTap: _onBannerTap,
            height: 220,
            autoPlay: displayBanners.length > 1,
            autoPlayDuration: const Duration(seconds: 4),
          ),
        ],
      ),
    );
  }

  /// 🎯 Services Section
  Widget _buildServicesSection(ThemeColors colors) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Services Header - RTL Layout
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Services title - على اليمين في العربية
              Text(
                context.tr('services'),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.accent,
                    ),
              ),

              // View All button with arrows - على اليسار في العربية
              GestureDetector(
                onTap: () => _onViewAllServices(),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.accent),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios, // تغيير الاتجاه للعربية
                        size: 14,
                        color: colors.accent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        context.tr('view_all'),
                        style: TextStyle(
                          color: colors.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Services Cards with Horizontal Scroll - مع دعم RTL
          SizedBox(
            height: 140,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              // دعم RTL للتمرير من اليمين إلى اليسار
              reverse: context.isArabic ? false : true, // فقط في العربية
              itemCount: _getServicesData().length,
              itemBuilder: (context, index) {
                final service = _getServicesData()[index];
                return CoderTextImageCard(
                  text: service['text'],
                  imageSrc: service['imageSrc'],
                  imageType: service['imageType'],
                  onTap: () => _onServiceTap(service['text']),
                  backgroundColor: colors.surface,
                  textColor: colors.accent,
                  imageSize: 80,
                  width: 140,
                  height: 140,
                  fontSize: 14,
                  margin: context.isArabic
                      ? const EdgeInsets.only(right: 12) // RTL margin
                      : const EdgeInsets.only(left: 12), // LTR margin
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 📱 Categories Section
  Widget _buildCategoriesSection(ThemeColors colors) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Categories Header with View All button - RTL Layout
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Categories title - على اليمين في العربية
              Text(
                context.tr('categories'),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.accent, // استخدام اللون الأساسي من الثيم
                    ),
              ),

              // View All button with arrows - على اليسار في العربية
              GestureDetector(
                onTap: () => _onViewAllCategories(),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.accent),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios, // تغيير الاتجاه للعربية
                        size: 14,
                        color: colors.accent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        context.tr('view_all'),
                        style: TextStyle(
                          color: colors.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // إذا كانت الصلاحية متوفرة، اعرض الفئات
          SizedBox(
            height: 250, // Increased height for 2 rows with text
            child: Column(
              children: [
                // First Row - first half of categories with horizontal scroll - محسن مع دعم RTL
                SizedBox(
                  height: 115, // Increased height for one row with text
                  child: ListView.builder(
                    controller: _firstRowController,
                    scrollDirection: Axis.horizontal,
                    // Physics محسنة للحركة المتزامنة المثالية
                    physics: const ClampingScrollPhysics(),
                    // Cache extent لتحسين الأداء
                    cacheExtent: 1000,
                    // دعم RTL للتمرير من اليمين إلى اليسار
                    reverse: context.isArabic ? false : true, // فقط في العربية
                    itemCount: (_categories.length / 2).ceil(),
                    itemBuilder: (context, index) {
                      final category = _categories[index];
                      return CoderCategoryCard(
                        fontSize: 14,
                        textColor: colors.accent,
                        backgroundColor: colors.surface,
                        category: category,
                        onTap: _onCategoryTap,
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // Second Row - second half of categories with synchronized horizontal scroll - محسن مع دعم RTL
                SizedBox(
                  height: 115, // Increased height for one row with text
                  child: ListView.builder(
                    controller: _secondRowController,
                    scrollDirection: Axis.horizontal,
                    // Physics محسنة للحركة المتزامنة المثالية
                    physics: const ClampingScrollPhysics(),
                    // Cache extent لتحسين الأداء
                    cacheExtent: 1000,
                    // دعم RTL للتمرير من اليمين إلى اليسار
                    reverse: context.isArabic ? false : true, // فقط في العربية
                    itemCount: (_categories.length / 2).floor(),
                    itemBuilder: (context, index) {
                      final category = _categories[index +
                          (_categories.length / 2).ceil()]; // فقط في العربية

                      return CoderCategoryCard(
                        fontSize: 14,
                        textColor: colors.accent,
                        backgroundColor: colors.surface,
                        category: category,
                        onTap: _onCategoryTap,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Boş durum widget'ı
  Widget _buildEmptyState(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(
            Icons.category_outlined,
            size: 64,
            color: colors.onSurface.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            context.tr('no_categories'),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colors.onSurface.withOpacity(0.7),
                ),
          ),
          const SizedBox(height: 8),
          Text(
            context.tr('no_data'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.onSurface.withOpacity(0.5),
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// Ekran boyutuna göre sütun sayısı belirleme
  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 6;
    if (width > 800) return 4;
    if (width > 600) return 3;
    return 3; // 3 columns for mobile like in the design
  }

  // ==================== 🎯 Actions & Events ====================
  /// View All Categories button action
  void _onViewAllCategories() {
    // Navigate to categories all page
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const CategoriesAllPage(),
      ),
    );
  }

  /// Kategori tıklama işlemi - مع التحقق من الصلاحيات
  Future<void> _onCategoryTap() async {
    if (!await _permissionsService
        .checkUserPermission("DELETE.Deleting.RemoveCustomer")) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('category_selected')),
        duration: const Duration(seconds: 3),
        backgroundColor: Colors.green,
      ),
    );

    // مثال: عرض بيانات التخزين في وحدة التحكم
    await StorageHelper.printPermissions();
  }

  /// View All Services button action
  void _onViewAllServices() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.tr('view_all_services')),
        duration: const Duration(seconds: 2),
        backgroundColor: Theme.of(context).extension<ThemeColors>()?.accent ??
            const Color(0xFF4CAF50),
      ),
    );
  }

  /// Service tap action
  void _onServiceTap(String serviceName) {
    // التحقق إذا كان زر Storage Debug
    if (serviceName == 'Storage Debug') {
      _openStorageDebug();
      return;
    }

    // التحقق إذا كان زر Permissions Debug
    if (serviceName == 'Permissions Debug') {
      _diagnosePermissions();
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${context.tr('service_selected')}: $serviceName'),
        duration: const Duration(seconds: 2),
        backgroundColor: Theme.of(context).extension<ThemeColors>()?.accent ??
            const Color(0xFF4CAF50),
      ),
    );
  }

  /// Banner tap action
  void _onBannerTap(BannerDisplayModel banner) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${context.tr('banner_selected')}: ${banner.title}'),
        duration: const Duration(seconds: 2),
        backgroundColor: Theme.of(context).extension<ThemeColors>()?.accent ??
            const Color(0xFF4CAF50),
      ),
    );

    // Handle banner link if available
    if (banner.linkUrl != null && banner.linkUrl!.isNotEmpty) {
      // TODO: Handle banner link navigation
      // This could open a web view, external browser, or navigate to a specific page
    }
  }

  /// 🎯 Quick Actions Section
  Widget _buildQuickActionsSection(ThemeColors colors) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quick Actions Header - RTL Layout
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Quick Actions title - على اليمين في العربية
              Text(
                context.tr('quick_actions'),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.accent,
                    ),
              ),

              // View All button with arrows - على اليسار في العربية
              GestureDetector(
                onTap: () => _onViewAllServices(),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: colors.accent),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.arrow_back_ios, // تغيير الاتجاه للعربية
                        size: 14,
                        color: colors.accent,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        context.tr('view_all'),
                        style: TextStyle(
                          color: colors.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Quick Actions Grid
          Wrap(
            spacing: 12, // المسافة الأفقية
            runSpacing: 12, // المسافة العمودية
            children: _getQuickActionsData().map((action) {
              return _buildQuickActionCard(action, colors);
            }).toList(),
          ),
        ],
      ),
    );
  }

  // 🎨 Quick Actions View
  /// Build individual quick action card
  Widget _buildQuickActionCard(
      Map<String, dynamic> action, ThemeColors colors) {
    return SizedBox(
      width: 183, // عرض ثابت للبطاقة
      height: 140, // ارتفاع ثابت للبطاقة
      child: CoderTextImageCard(
        text: action['title'],
        icon: action['icon'],
        iconColor: action['iconColor'],
        onTap: () => _onQuickActionTap(action['title']),
        backgroundColor: colors.surface,
        textColor: colors.accent,
        imageSize: 60, // حجم الأيقونة المصغر
        width: 160, // عرض البطاقة المربعة
        height: 120, // ارتفاع البطاقة المربعة
        fontSize: 14, // حجم النص المصغر
        maxLines: 2, // عدد الأسطر
        padding: const EdgeInsets.only(top: 20, bottom: 0),
      ),
    );
  }

  // 📋 Quick Actions Data
  /// Get quick actions data
  List<Map<String, dynamic>> _getQuickActionsData() {
    return [
      {
        'title': context.tr('local_events'),
        'icon': Icons.event,
        'iconColor': const Color(0xFF8D6E63), // Brown
      },
      {
        'title': context.tr('emergency_contacts'),
        'icon': Icons.emergency,
        'iconColor': const Color(0xFF4CAF50), // Green
      },
      {
        'title': context.tr('transportation'),
        'icon': Icons.directions_bus,
        'iconColor': const Color(0xFF4CAF50), // Green
      },
      {
        'title': context.tr('delivery'),
        'icon': Icons.local_shipping,
        'iconColor': const Color(0xFF4CAF50), // Green
      },
    ];
  }

  /// Quick Actions tap action
  void _onQuickActionTap(String actionTitle) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${context.tr('action_selected')}: $actionTitle'),
        duration: const Duration(seconds: 2),
        backgroundColor: Theme.of(context).extension<ThemeColors>()?.accent ??
            const Color(0xFF4CAF50),
      ),
    );
  }
}
