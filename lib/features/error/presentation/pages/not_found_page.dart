import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/layout/app_layout.dart';
import '../../../../core/services/theme_service.dart';

// İnşallah bu sayfa bulunamayan rotalar için gösterilecek
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  // ==================== 🎨 UI Section ====================

  @override
  Widget build(BuildContext context) {
    final themeService = ThemeService();
    final themeData = themeService.getCurrentThemeData();

    return AppLayout(
      title: 'Sayfa Bulunamadı',
      child: _buildBody(context, themeData),
    );
  }

  Widget _buildBody(BuildContext context, ThemeData themeData) {
    return Container(
      color: themeData.scaffoldBackgroundColor,
      child: SafeArea(
        child: _buildContent(context, themeData),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ThemeData themeData) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildErrorIcon(themeData),
            const SizedBox(height: 32),
            _buildErrorTitle(themeData),
            const SizedBox(height: 16),
            _buildErrorMessage(themeData),
            const SizedBox(height: 48),
            _buildActionButtons(context, themeData),
          ],
        ),
      ),
    );
  }

  // ==================== 🎨 UI Components ====================

  /// Hata animasyonu oluştur
  Widget _buildErrorIcon(ThemeData themeData) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/images/table/no_result_data3.gif',
          width: 200,
          height: 200,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            // Eğer GIF yüklenemezse varsayılan ikona geri dön
            return Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: themeData.colorScheme.error.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline,
                size: 64,
                color: themeData.colorScheme.error,
              ),
            );
          },
        ),
      ),
    );
  }

  /// Hata başlığı oluştur
  Widget _buildErrorTitle(ThemeData themeData) {
    return Text(
      '404',
      style: TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        color: themeData.colorScheme.error,
      ),
    );
  }

  /// Hata mesajı oluştur
  Widget _buildErrorMessage(ThemeData themeData) {
    return Column(
      children: [
        Text(
          'Sayfa Bulunamadı',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: themeData.colorScheme.onBackground,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        Text(
          'Aradığınız sayfa mevcut değil veya taşınmış olabilir.',
          style: TextStyle(
            fontSize: 16,
            color: themeData.colorScheme.onBackground.withOpacity(0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Aksiyon butonları oluştur
  Widget _buildActionButtons(BuildContext context, ThemeData themeData) {
    return Column(
      children: [
        _buildHomeButton(context, themeData),
        const SizedBox(height: 16),
        _buildBackButton(context, themeData),
      ],
    );
  }

  /// Ana sayfaya git butonu
  Widget _buildHomeButton(BuildContext context, ThemeData themeData) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        onPressed: () => _onHomeButtonTap(context),
        icon: const Icon(Icons.home),
        label: const Text('Ana Sayfaya Git'),
        style: ElevatedButton.styleFrom(
          backgroundColor: themeData.colorScheme.primary,
          foregroundColor: themeData.colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  /// Geri git butonu
  Widget _buildBackButton(BuildContext context, ThemeData themeData) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () => _onBackButtonTap(context),
        icon: const Icon(Icons.arrow_back),
        label: const Text('Geri Git'),
        style: OutlinedButton.styleFrom(
          foregroundColor: themeData.colorScheme.primary,
          side: BorderSide(color: themeData.colorScheme.primary),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }

  // ==================== 🎯 Actions & Events ====================

  /// Ana sayfa butonuna tıklandığında
  void _onHomeButtonTap(BuildContext context) {
    context.go('/home');
  }

  /// Geri git butonuna tıklandığında
  void _onBackButtonTap(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }
}
