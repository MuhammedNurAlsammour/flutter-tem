import 'package:flutter/material.dart';

import '../../../../contracts/models/category_model.dart';
import '../../../../core/injection/injection.dart';
import '../../../../shared/widgets/cards/coder-card-categories/coder_card_categories_widget.dart';
import '../../../../shared/widgets/error_widget.dart' as custom;
import '../../../../shared/widgets/loading_widget.dart';
import '../../contracts/models/response/category_response_model.dart';
import '../../services/categorie_service.dart';

/// Kategori listesi sayfası - Grid formatında kategorileri gösterir
class CategorieListPage extends StatefulWidget {
  const CategorieListPage({super.key});

  @override
  State<CategorieListPage> createState() => _CategorieListPageState();
}

class _CategorieListPageState extends State<CategorieListPage> {
  late CategorieService _categorieService;
  List<CategoryModel> _categories = [];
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
      final response = await _categorieService.read<Map<String, dynamic>>();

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
        title: const Text('Kategoriler'),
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
                    'Hizmet Kategorileri',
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

            // Kategori kartları
            CoderCardCategoriesWidget(
              categories: _categories,
              crossAxisCount: _getCrossAxisCount(context),
              childAspectRatio: 0.8,
              borderRadius: 16.0,
              elevation: 2.0,
              onCategoryTap: _onCategoryTap,
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// Ekran boyutuna göre sütun sayısı belirleme
  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 1200) return 6;
    if (width > 800) return 4;
    if (width > 600) return 3;
    return 2;
  }

  /// Kategori tıklama işlemi - Sadece görüntüleme
  void _onCategoryTap() {
    // Sadece bilgilendirme - POST/PUT/DELETE web'de yapılacak
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('Kategori seçildi - Detaylar web panelinde görüntülenebilir'),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.blue,
      ),
    );
  }
}
