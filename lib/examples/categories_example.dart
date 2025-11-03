import 'package:flutter/material.dart';

import '../contracts/models/category_model.dart';
import '../shared/widgets/cards/coder-card-categories/coder_card_categories_widget.dart';

/// Kategori kartları örnek kullanım sayfası
class CategoriesExamplePage extends StatelessWidget {
  const CategoriesExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kategori Kartları Örneği'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Başlık
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Hizmet Kategorileri',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // 4 sütunlu grid (varsayılan)
            CoderCardCategoriesWidget(
              categories: SampleCategories.sampleCategories,
            ),

            const SizedBox(height: 32),

            // Başlık 2
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Özel Tasarım - 3 Sütun',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 3 sütunlu grid (özel tasarım)
            CoderCardCategoriesWidget(
              categories: SampleCategories.sampleCategories.take(6).toList(),
              crossAxisCount: 3,
              childAspectRatio: 0.9,
              borderRadius: 20.0,
              elevation: 4.0,
            ),

            const SizedBox(height: 32),

            // Başlık 3
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Kompakt Tasarım - 2 Sütun',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // 2 sütunlu grid (kompakt)
            CoderCardCategoriesWidget(
              categories: SampleCategories.sampleCategories.take(4).toList(),
              crossAxisCount: 2,
              childAspectRatio: 1.2,
              borderRadius: 12.0,
              elevation: 1.0,
              cardPadding: const EdgeInsets.all(12.0),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// Kategori tıklama işlemi
  void _onCategoryTap(BuildContext context, CategoryModel category) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${category.name} kategorisi seçildi'),
        duration: const Duration(seconds: 2),
        backgroundColor: category.iconColor,
      ),
    );

    // Burada kategorinin detay sayfasına yönlendirme yapılabilir
    // Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryDetailPage(category: category)));
  }
}

/// Özel kategori verileri örneği
class CustomCategories {
  static List<CategoryModel> get businessCategories => [
        CategoryModel(
          id: 'b1',
          name: 'Teknoloji',
          icon: Icons.computer,
          iconColor: Colors.blue,
          onTap: () => print('Teknoloji seçildi'),
        ),
        CategoryModel(
          id: 'b2',
          name: 'Sağlık',
          icon: Icons.medical_services,
          iconColor: Colors.red,
          onTap: () => print('Sağlık seçildi'),
        ),
        CategoryModel(
          id: 'b3',
          name: 'Eğitim',
          icon: Icons.school,
          iconColor: Colors.green,
          onTap: () => print('Eğitim seçildi'),
        ),
        CategoryModel(
          id: 'b4',
          name: 'Finans',
          icon: Icons.account_balance,
          iconColor: Colors.purple,
          onTap: () => print('Finans seçildi'),
        ),
      ];
}
