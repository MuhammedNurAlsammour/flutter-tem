import 'package:flutter/material.dart';

import '../../../../core/injection/injection.dart';
import '../../../../shared/widgets/error_widget.dart' as custom;
import '../../../../shared/widgets/loading_widget.dart';
import '../../contracts/models/response/category_response_model.dart';
import '../../services/categorie_service.dart';
import '../../widgets/categorie/categorie_list-card.dart';

/// Kategori listesi görünümü sayfası - List formatında kategorileri gösterir
class CategorieListViewPage extends StatefulWidget {
  const CategorieListViewPage({super.key});

  @override
  State<CategorieListViewPage> createState() => _CategorieListViewPageState();
}

class _CategorieListViewPageState extends State<CategorieListViewPage> {
  late CategorieService _categorieService;
  List<CategoryResponseModel> _categories = [];
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _categorieService = locate<CategorieService>();
    _loadCategories();
  }

  /// Kategorileri yükleme
  Future<void> _loadCategories() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final response = await _categorieService.list();

      if (response != null && response['result'] != null) {
        final categoriesResult = CategoriesResult.fromJson(response['result']);

        setState(() {
          _categories = categoriesResult.categories;
          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = 'Kategoriler yüklenirken bir hata oluştu';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Hata: $e';
        _isLoading = false;
      });
    }
  }

  /// Sayfayı yenileme
  Future<void> _refreshCategories() async {
    await _loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Listesi'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshCategories,
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  /// Ana body widget'ı
  Widget _buildBody() {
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
              child: const Text('Tekrar Dene'),
            ),
          ],
        ),
      );
    }

    if (_categories.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.category_outlined,
              size: 64,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Henüz kategori bulunmuyor',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshCategories,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Başlık ve bilgi
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Kategori Listesi',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_categories.length} kategori mevcut',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            ),

            // Kategori listesi
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                return CategorieListCard(
                  category: category,
                  onTap: () => _onCategoryTap(category),
                );
              },
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// Kategori tıklama işlemi
  void _onCategoryTap(CategoryResponseModel category) {
    // Kategori detaylarını göster
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${category.name} kategorisi seçildi'),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.blue,
        action: SnackBarAction(
          label: 'Detay',
          textColor: Colors.white,
          onPressed: () => _showCategoryDetails(category),
        ),
      ),
    );
  }

  /// Kategori detaylarını gösterme
  void _showCategoryDetails(CategoryResponseModel category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(category.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (category.description.isNotEmpty) ...[
              Text(
                'Açıklama:',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(category.description),
              const SizedBox(height: 16),
            ],
            Text(
              'Sıra: ${category.sortOrder}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Alt Kategori Sayısı: ${category.childrenCount}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'ID: ${category.id}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }
}
