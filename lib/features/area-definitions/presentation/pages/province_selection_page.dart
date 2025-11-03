import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/injection/injection.dart';
import '../../../../core/services/alert_service.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../../core/theme/theme_service.dart';
import '../../../../shared/widgets/cards/coder_province_card.dart';
import '../../contracts/models/province_definition_model.dart';
import '../../services/province_definitions_service.dart';

/// İl Seçim Sayfası
/// Kullanıcının il seçmesi için sayfa
class ProvinceSelectionPage extends StatefulWidget {
  const ProvinceSelectionPage({super.key});

  @override
  State<ProvinceSelectionPage> createState() => _ProvinceSelectionPageState();
}

class _ProvinceSelectionPageState extends State<ProvinceSelectionPage> {
  // ==================== Services ====================
  final ProvinceDefinitionsService _provinceService =
      locate<ProvinceDefinitionsService>();
  final StorageService _storageService = locate<StorageService>();
  final AlertService _alertService = locate<AlertService>();

  // ==================== Controllers ====================
  final TextEditingController _searchController = TextEditingController();

  // ==================== State Variables ====================
  List<ProvinceDefinitionModel> _provinces = [];
  ProvinceDefinitionModel? _selectedProvince;
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  String _searchValue = '';

  // ==================== Constants ====================
  static const String _countryId = 'a2db09e5-910e-4800-a226-68b70c43926e';

  @override
  void initState() {
    super.initState();
    _loadSelectedProvince();
    _loadProvinces();
    _searchController.addListener(() {
      setState(() {
        _searchValue = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ==================== 🔄 API & Loading Section ====================

  /// Seçili ili yükle
  Future<void> _loadSelectedProvince() async {
    try {
      final provinceId = await _storageService.getString('selectedProvinceId');
      final provinceName =
          await _storageService.getString('selectedProvinceName');

      if (provinceId != null && provinceName != null) {
        setState(() {
          _selectedProvince = ProvinceDefinitionModel(
            id: provinceId,
            provinceName: provinceName,
          );
        });
      }
    } catch (e) {
      print('❌ Seçili il yükleme hatası: $e');
    }
  }

  /// İl listesini yükle
  Future<void> _loadProvinces() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final response = await _provinceService.readFilter<Map<String, dynamic>>(
        countryId: _countryId,
        useQueryParams: false,
      );

      if (response != null && mounted) {
        final provinceResponse = ProvinceDefinitionsResponse.fromJson(response);
        setState(() {
          _provinces = provinceResponse.result;
          _isLoading = false;
          _hasError = false;
        });
      } else {
        _setError('İl listesi yüklenemedi');
      }
    } catch (e) {
      print('❌ İl listesi yükleme hatası: $e');
      _setError('İl listesi yükleme hatası: $e');
    }
  }

  void _setError(String message) {
    if (mounted) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _errorMessage = message;
      });
    }
  }

  // ==================== 📊 DTO & Services Section ====================

  /// İl verilerini filtrele
  List<ProvinceDefinitionModel> _getFilteredProvinces() {
    if (_searchValue.isEmpty) {
      return _provinces;
    }

    return _provinces
        .where((province) => (province.provinceName
                ?.toLowerCase()
                .contains(_searchValue.toLowerCase()) ??
            false))
        .toList();
  }

  // ==================== 🛠️ Helper Methods ====================

  // ==================== 🎯 Actions & Events ====================

  /// İl seçimi
  void _onProvinceSelected(ProvinceDefinitionModel province) {
    setState(() {
      _selectedProvince = province;
    });
  }

  /// İşlemi tamamla
  Future<void> _onComplete() async {
    if (_selectedProvince == null) {
      _alertService.showFrostedGlassAlert(
        context,
        title: 'لا يوجد اختيار',
        message: 'يرجى اختيار محافظة للمتابعة',
      );
      return;
    }

    try {
      await _storageService.setString(
          'selectedProvinceId', _selectedProvince!.id ?? '');
      await _storageService.setString(
          'selectedProvinceName', _selectedProvince!.provinceName ?? '');

      if (mounted) {
        _alertService.showFrostedGlassAlert(
          context,
          title: '✅ ${_selectedProvince!.provinceName} seçildi',
          message: '${_selectedProvince!.provinceName} seçildi',
        );
        context.pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Hata: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  // ==================== 🎨 UI Section ====================

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppTheme>(
      valueListenable: ThemeService().currentTheme,
      builder: (context, theme, child) {
        final colors =
            ThemeService().getThemeData(theme).extension<ThemeColors>() ??
                ThemeColors.light();

        return Scaffold(
          backgroundColor: colors.background,
          body: SafeArea(
            child: _buildContent(colors),
          ),
        );
      },
    );
  }

  Widget _buildContent(ThemeColors colors) {
    return Column(
      children: [
        // Başlık
        _buildTitle(colors),

        // Arama çubuğu
        _buildSearchBar(colors),

        // İl listesi
        Expanded(
          child: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _hasError
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error_outline,
                              size: 64, color: colors.error),
                          const SizedBox(height: 16),
                          Text(
                            _errorMessage,
                            style: TextStyle(color: colors.error),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _loadProvinces,
                            child: const Text('Tekrar Dene'),
                          ),
                        ],
                      ),
                    )
                  : _buildProvincesGrid(colors),
        ),

        // Tamamla butonu
        _buildCompleteButton(colors),
      ],
    );
  }

  Widget _buildTitle(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Text(
        'اختر المحافظة',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: colors.primary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSearchBar(ThemeColors colors) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'ابحث عن المحافظات',
          hintStyle: TextStyle(color: colors.onSurface.withOpacity(0.5)),
          prefixIcon: Icon(Icons.search, color: colors.primary),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12),
        ),
      ),
    );
  }

  Widget _buildProvincesGrid(ThemeColors colors) {
    final filteredProvinces = _getFilteredProvinces();

    if (filteredProvinces.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_city_outlined,
                size: 64, color: colors.onSurface.withOpacity(0.5)),
            const SizedBox(height: 16),
            Text(
              'İl bulunamadı',
              style: TextStyle(
                color: colors.onSurface.withOpacity(0.7),
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: filteredProvinces.length,
      itemBuilder: (context, index) {
        return _buildProvinceCard(filteredProvinces[index], colors);
      },
    );
  }

  Widget _buildProvinceCard(
      ProvinceDefinitionModel province, ThemeColors colors) {
    final isSelected = _selectedProvince?.id == province.id;

    return CoderProvinceCard(
      province: province,
      isSelected: isSelected,
      onTap: () => _onProvinceSelected(province),
    );
  }

  Widget _buildCompleteButton(ThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: _onComplete,
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.primary,
            foregroundColor: colors.onPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'إكمال',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
