import 'package:flutter/material.dart';

import '../../contracts/models/response/category_response_model.dart';

/// Tekil kategori kartı - Sadece görüntüleme için (GET only)
class CategorieListCard extends StatelessWidget {
  final CategoryResponseModel category;
  final VoidCallback? onTap;

  const CategorieListCard({
    super.key,
    required this.category,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // İkon container'ı
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getIconColor().withOpacity(0.1),
                ),
                child: Icon(
                  _getIcon(),
                  size: 24,
                  color: _getIconColor(),
                ),
              ),

              const SizedBox(width: 16),

              // Kategori bilgileri
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (category.description.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        category.description,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                            ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.sort,
                          size: 16,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Sıra: ${category.sortOrder}',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey[500],
                                  ),
                        ),
                        const SizedBox(width: 16),
                        Icon(
                          Icons.folder,
                          size: 16,
                          color: Colors.grey[500],
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Alt Kategori: ${category.childrenCount}',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey[500],
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Sadece görüntüleme için - Aksiyon butonları yok
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Colors.grey[400],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Icon string'ini IconData'ya çevirme
  IconData _getIcon() {
    switch (category.icon.toLowerCase()) {
      case 'pets':
        return Icons.pets;
      case 'solar_power':
        return Icons.solar_power;
      case 'flag':
        return Icons.flag;
      case 'account_balance':
        return Icons.account_balance;
      case 'explore':
        return Icons.explore;
      case 'format_paint':
        return Icons.format_paint;
      case 'carpenter':
      case 'content_cut':
        return Icons.content_cut;
      case 'handyman':
      case 'build':
        return Icons.build;
      case 'photo_camera':
        return Icons.photo_camera;
      case 'gavel':
        return Icons.gavel;
      default:
        return Icons.category;
    }
  }

  /// Icon string'ine göre renk belirleme
  Color _getIconColor() {
    switch (category.icon.toLowerCase()) {
      case 'pets':
        return const Color(0xFF4CAF50); // Yeşil
      case 'solar_power':
        return const Color(0xFF2196F3); // Mavi
      case 'flag':
        return const Color(0xFFFF9800); // Turuncu
      case 'account_balance':
        return const Color(0xFF9C27B0); // Mor
      case 'explore':
        return const Color(0xFFF44336); // Kırmızı
      case 'format_paint':
        return const Color(0xFF03DAC6); // Açık mavi
      case 'carpenter':
      case 'content_cut':
        return const Color(0xFF4CAF50); // Yeşil
      case 'handyman':
      case 'build':
        return const Color(0xFF2196F3); // Mavi
      case 'photo_camera':
        return const Color(0xFFE91E63); // Pembe
      case 'gavel':
        return const Color(0xFF795548); // Kahverengi
      default:
        return const Color(0xFF757575); // Gri
    }
  }
}
