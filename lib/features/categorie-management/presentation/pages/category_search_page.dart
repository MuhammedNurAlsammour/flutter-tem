import 'package:flutter/material.dart';

import '../../../../contracts/models/category_model.dart';
import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../../shared/widgets/cards/coder_category_card.dart';
import '../../../categorie-management/contracts/models/response/category_response_model.dart';
import '../../../categorie-management/services/categorie_service.dart';
import 'category_detail_page.dart';

/// صفحة البحث المتقدم في الفئات
class CategorySearchPage extends StatefulWidget {
  const CategorySearchPage({super.key});

  @override
  State<CategorySearchPage> createState() => _CategorySearchPageState();
}

class _CategorySearchPageState extends State<CategorySearchPage> {
  late CategorieService _categorieService;
  List<CategoryModel> _allCategories = [];
  List<CategoryModel> _searchResults = [];
  bool _isLoading = false;
  bool _isSearching = false;
  String? _errorMessage;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _categorieService = locate<CategorieService>();
    _loadAllCategories();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  /// جلب جميع الفئات
  Future<void> _loadAllCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _categorieService.list();

      if (response != null && response['result'] != null) {
        final categoriesResult = CategoriesResult.fromJson(response['result']);

        setState(() {
          _allCategories = categoriesResult.categories
              .map((category) => category.toCategoryModel())
              .toList();
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'حدث خطأ أثناء تحميل الفئات';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'خطأ: $e';
        _isLoading = false;
      });
    }
  }

  /// البحث في الفئات
  void _performSearch(String query) {
    setState(() {
      _isSearching = true;
    });

    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    // محاكاة تأخير البحث
    Future.delayed(const Duration(milliseconds: 300), () {
      final results = _allCategories.where((category) {
        final searchLower = query.toLowerCase();
        return category.name.toLowerCase().contains(searchLower) ||
            (category.description?.toLowerCase().contains(searchLower) ??
                false);
      }).toList();

      setState(() {
        _searchResults = results;
        _isSearching = false;
      });
    });
  }

  /// مسح البحث
  void _clearSearch() {
    _searchController.clear();
    setState(() {
      _searchResults = [];
    });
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
          title: 'البحث في الفئات',
          child: _buildBody(colors),
        );
      },
    );
  }

  Widget _buildBody(ThemeColors colors) {
    return Container(
      color: colors.background,
      child: SafeArea(
        child: Column(
          children: [
            // شريط البحث
            _buildSearchBar(colors),

            // النتائج
            Expanded(
              child: _buildSearchResults(colors),
            ),
          ],
        ),
      ),
    );
  }

  /// شريط البحث
  Widget _buildSearchBar(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // شريط البحث الرئيسي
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
              focusNode: _searchFocusNode,
              onChanged: _performSearch,
              decoration: InputDecoration(
                hintText: 'ابحث في الفئات...',
                hintStyle: TextStyle(
                  color: colors.onSurface.withOpacity(0.6),
                  fontSize: 16,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: colors.primary,
                  size: 24,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear,
                          color: colors.onSurface.withOpacity(0.6),
                          size: 20,
                        ),
                        onPressed: _clearSearch,
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 16,
                ),
              ),
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 16,
              ),
            ),
          ),

          const SizedBox(height: 12),

          // إحصائيات البحث
          if (_searchResults.isNotEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: colors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'تم العثور على ${_searchResults.length} نتيجة',
                style: TextStyle(
                  color: colors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// نتائج البحث
  Widget _buildSearchResults(ThemeColors colors) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: colors.onSurface.withOpacity(0.5),
            ),
            const SizedBox(height: 16),
            Text(
              _errorMessage!,
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.7),
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadAllCategories,
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }

    if (_searchController.text.isEmpty) {
      return _buildEmptySearchState(colors);
    }

    if (_isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(
              'جاري البحث...',
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty) {
      return _buildNoResultsState(colors);
    }

    return _buildResultsGrid(colors);
  }

  /// حالة البحث الفارغ
  Widget _buildEmptySearchState(ThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search,
            size: 64,
            color: colors.onSurface.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'ابدأ البحث في الفئات',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.7),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'اكتب اسم الفئة أو الوصف للبحث',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.5),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  /// حالة عدم وجود نتائج
  Widget _buildNoResultsState(ThemeColors colors) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 64,
            color: colors.onSurface.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد نتائج',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.7),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'جرب البحث بكلمات مختلفة',
            style: TextStyle(
              color: colors.onSurface.withOpacity(0.5),
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _clearSearch,
            child: const Text('مسح البحث'),
          ),
        ],
      ),
    );
  }

  /// شبكة النتائج
  Widget _buildResultsGrid(ThemeColors colors) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final category = _searchResults[index];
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

  /// النقر على فئة
  void _onCategoryTap(CategoryModel category) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CategoryDetailPage(category: category),
      ),
    );
  }
}
