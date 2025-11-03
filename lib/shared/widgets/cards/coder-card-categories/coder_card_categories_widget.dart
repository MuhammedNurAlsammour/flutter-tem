import 'package:flutter/material.dart';

import '../../../../contracts/models/category_model.dart';

/// Kategori kartları widget'ı - Yeniden kullanılabilir tasarım
class CoderCardCategoriesWidget extends StatelessWidget {
  final List<CategoryModel> categories;
  final int crossAxisCount;
  final double childAspectRatio;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? cardPadding;
  final double? elevation;
  final double borderRadius;
  final VoidCallback? onCategoryTap;

  const CoderCardCategoriesWidget({
    super.key,
    required this.categories,
    this.crossAxisCount = 4,
    this.childAspectRatio = 0.8,
    this.padding,
    this.cardPadding,
    this.elevation,
    this.borderRadius = 16.0,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? const EdgeInsets.all(16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          childAspectRatio: childAspectRatio,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return _CategoryCard(
            category: category,
            borderRadius: borderRadius,
            elevation: elevation,
            padding: cardPadding,
            onTap: category.onTap ?? onCategoryTap,
          );
        },
      ),
    );
  }
}

/// Tekil kategori kartı widget'ı
class _CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final double borderRadius;
  final double? elevation;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  const _CategoryCard({
    required this.category,
    required this.borderRadius,
    this.elevation,
    this.padding,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation ?? 2.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // İkon container'ı
              Container(
                width: 48.0,
                height: 48.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: category.iconColor.withOpacity(0.1),
                ),
                child: Icon(
                  category.icon,
                  size: 24.0,
                  color: category.iconColor,
                ),
              ),

              const SizedBox(height: 12.0),

              // Kategori adı
              Flexible(
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.onSurface,
                      ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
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

/// Örnek kategori verileri - Test için
class SampleCategories {
  static List<CategoryModel> get sampleCategories => [
        CategoryModel(
          id: '1',
          name: 'نجارة',
          icon: Icons.content_cut,
          iconColor: const Color(0xFF4CAF50), // Yeşil
          onTap: () => print('نجارة görüntülendi'),
        ),
        CategoryModel(
          id: '2',
          name: 'المناطق السياحية',
          icon: Icons.explore,
          iconColor: const Color(0xFFF44336), // Kırmızı
          onTap: () => print('المناطق السياحية görüntülendi'),
        ),
        CategoryModel(
          id: '3',
          name: 'القنصليات',
          icon: Icons.flag,
          iconColor: const Color(0xFFFF9800), // Turuncu
          onTap: () => print('القنصليات görüntülendi'),
        ),
        CategoryModel(
          id: '4',
          name: 'دكتور بيطري',
          icon: Icons.pets,
          iconColor: const Color(0xFF4CAF50), // Yeşil
          onTap: () => print('دكتور بيطري görüntülendi'),
        ),
        CategoryModel(
          id: '5',
          name: 'حدادة و المنيوم',
          icon: Icons.build,
          iconColor: const Color(0xFF2196F3), // Mavi
          onTap: () => print('حدادة و المنيوم görüntülendi'),
        ),
        CategoryModel(
          id: '6',
          name: 'دهانات',
          icon: Icons.format_paint,
          iconColor: const Color(0xFF03DAC6), // Açık mavi
          onTap: () => print('دهانات görüntülendi'),
        ),
        CategoryModel(
          id: '7',
          name: 'الوزارات',
          icon: Icons.account_balance,
          iconColor: const Color(0xFF9C27B0), // Mor
          onTap: () => print('الوزارات görüntülendi'),
        ),
        CategoryModel(
          id: '8',
          name: 'طاقة شمسية',
          icon: Icons.solar_power,
          iconColor: const Color(0xFF2196F3), // Mavi
          onTap: () => print('طاقة شمسية görüntülendi'),
        ),
      ];
}
