import 'package:flutter/material.dart';

import '../../../../contracts/models/category_model.dart';
import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../../shared/widgets/cards/coder_category_card.dart';
import '../../../../shared/widgets/error_widget.dart' as custom;
import '../../../../shared/widgets/loading_widget.dart';
import '../../../categorie-management/contracts/models/response/category_response_model.dart';
import '../../../categorie-management/services/categorie_service.dart';
import 'category_detail_page.dart';

/// صفحة عرض جميع الفئات مع البحث والتصفية
class CategoriesAllPage extends StatefulWidget {
  const CategoriesAllPage({super.key});

  @override
  State<CategoriesAllPage> createState() => _CategoriesAllPageState();
}

class _CategoriesAllPageState extends State<CategoriesAllPage> {
  late CategorieService _categorieService;
  List<CategoryModel> _allCategories = [];
  List<CategoryModel> _filteredCategories = [];
  bool _isLoading = false;
  String? _errorMessage;

  // البحث والتصفية
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool _showOnlyActive = true;

  @override
  void initState() {
    super.initState();
    _categorieService = locate<CategorieService>();
    _loadAllCategories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// جلب جميع الفئات
  Future<void> _loadAllCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _categorieService.read(
        filters: {
        'page': 0,
        'Size': 100,
      });

      print('Categories API Response: $response'); // Debug print

      if (response != null && response['result'] != null) {
        final categoriesResult = CategoriesResult.fromJson(response['result']);
        print(
            'Total categories loaded: ${categoriesResult.categories.length}'); // Debug print

        setState(() {
          _allCategories = categoriesResult.categories
              .map((category) => category.toCategoryModel())
              .toList();
          _applyFilters();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'حدث خطأ أثناء تحميل الفئات';
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Categories loading error: $e'); // Debug print
      setState(() {
        _errorMessage = 'خطأ: $e';
        _isLoading = false;
      });
    }
  }

  /// تطبيق الفلاتر والبحث
  void _applyFilters() {
    setState(() {
      _filteredCategories = _allCategories.where((category) {
        // البحث في الاسم والوصف
        final matchesSearch = _searchQuery.isEmpty ||
            category.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            (category.description
                    ?.toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ??
                false);

        return matchesSearch;
      }).toList();
    });
  }

  /// البحث
  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      _applyFilters();
    });
  }

  /// تحديث الفلاتر
  void _onFilterChanged() {
    setState(() {
      _showOnlyActive = !_showOnlyActive;
      _applyFilters();
    });
  }

  /// إعادة تحميل الصفحة
  Future<void> _refreshCategories() async {
    await _loadAllCategories();
  }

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
          title: 'جميع الفئات',
          child: _buildBody(colors),
        );
      },
    );
  }

  /// المحتوى الرئيسي
  Widget _buildBody(ThemeColors colors) {
    return Container(
      color: colors.background,
      child: SafeArea(
        child: _buildContent(colors),
      ),
    );
  }

  /// المحتوى
  Widget _buildContent(ThemeColors colors) {
    if (_isLoading) {
      return const Center(child: LoadingWidget());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            custom.CustomErrorWidget(message: _errorMessage!),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _refreshCategories,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshCategories,
      child: Column(
        children: [
          // شريط البحث والفلاتر
          _buildSearchAndFilters(colors),

          // قائمة الفئات
          Expanded(
            child: _buildCategoriesGrid(colors),
          ),
        ],
      ),
    );
  }

  /// شريط البحث والفلاتر
  Widget _buildSearchAndFilters(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // شريط البحث
          Container(
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colors.onSurface.withOpacity(0.3)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'ابحث عن الفئات...',
                hintStyle: TextStyle(
                  color: colors.onSurface.withOpacity(0.6),
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: colors.primary,
                  size: 20,
                ),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear,
                          color: colors.onSurface.withOpacity(0.6),
                          size: 20,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // إحصائيات وفلتر
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // عدد النتائج
              Text(
                '${_filteredCategories.length} فئة',
                style: TextStyle(
                  color: colors.onSurface.withOpacity(0.7),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),

              // فلتر النشط
              GestureDetector(
                onTap: _onFilterChanged,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _showOnlyActive ? colors.primary : colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _showOnlyActive
                          ? colors.primary
                          : colors.onSurface.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _showOnlyActive
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        size: 16,
                        color:
                            _showOnlyActive ? Colors.white : colors.onSurface,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'النشطة فقط',
                        style: TextStyle(
                          color:
                              _showOnlyActive ? Colors.white : colors.onSurface,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// شبكة الفئات
  Widget _buildCategoriesGrid(ThemeColors colors) {
    if (_filteredCategories.isEmpty) {
      return _buildEmptyState(colors);
    }

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _filteredCategories.length,
      itemBuilder: (context, index) {
        final category = _filteredCategories[index];
        return CoderCategoryCard(
          category: category,
          onTap: () => _onCategoryTap(category),
          width: double.infinity,
          height: double.infinity,
          margin: EdgeInsets.zero,
          fontSize: 12,
          iconSize: 24,
          iconContainerSize: 48,
        );
      },
    );
  }

  /// حالة فارغة
  Widget _buildEmptyState(ThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.category_outlined,
            size: 64,
            color: colors.onSurface.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            _searchQuery.isNotEmpty ? 'لا توجد نتائج' : 'لا توجد فئات',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.7),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _searchQuery.isNotEmpty
                ? 'جرب البحث بكلمات مختلفة'
                : 'سيتم إضافة فئات جديدة قريباً',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.5),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          if (_searchQuery.isNotEmpty) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                _searchController.clear();
                _onSearchChanged('');
              },
              child: const Text('مسح البحث'),
            ),
          ],
        ],
      ),
    );
  }

  /// النقر على فئة
  void _onCategoryTap(CategoryModel category) {
    // التنقل إلى صفحة تفاصيل الفئة
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CategoryDetailPage(category: category),
      ),
    );
  }
}
