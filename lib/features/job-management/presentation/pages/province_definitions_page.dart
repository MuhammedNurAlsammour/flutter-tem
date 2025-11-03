import 'package:flutter/material.dart';

import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../../shared/widgets/pages/base-page/index.dart';
import '../../contracts/models/province_definition_model.dart';
import '../../services/country_service.dart';
import '../../services/province_definitions_service.dart';
import '../../widgets/province_definitions/create/province_definitions_create_header.dart';
import '../../widgets/province_definitions/dialogs/province_definitions_create_dialog.dart';
import '../../widgets/province_definitions/list/province_definitions_list.dart';

/// İl Tanımları Sayfası
/// İl tanımlarını listeleme, ekleme ve güncelleme için ana sayfa
class ProvinceDefinitionsPage extends StatefulWidget {
  const ProvinceDefinitionsPage({super.key});

  @override
  State<ProvinceDefinitionsPage> createState() =>
      _ProvinceDefinitionsPageState();
}

class _ProvinceDefinitionsPageState extends State<ProvinceDefinitionsPage> {
  // ==================== Services ====================
  final ProvinceDefinitionsService _provinceService =
      locate<ProvinceDefinitionsService>();
  final CountryService _countryService = locate<CountryService>();
  final StorageService _storageService = locate<StorageService>();

  // ==================== Controllers ====================
  final TextEditingController _searchController = TextEditingController();

  // ==================== State Variables ====================
  List<ProvinceDefinitionModel> _provinces = [];
  List<SelectCountryModel> _countries = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';

  // ==================== Pagination Variables ====================
  int _currentPage = 0;
  int _pageSize = 25;
  int _totalRows = 0;

  // ==================== Filter Variables ====================
  String _searchValue = '';
  String? _customerId;
  String? _institutionId;
  String? _userId;

  // ==================== Permission Variables ====================
  bool _hasListPermission = true;
  bool _hasAddPermission = true;
  bool _hasUpdatePermission = true;
  bool _hasDeletePermission = true;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ==================== 🔄 API & Loading Section ====================

  /// Başlangıç verilerini yükle
  Future<void> _initializeData() async {
    _customerId = await _storageService.getString('customerId');
    _institutionId = await _storageService.getString('institutionId') ??
        '17b48d1e-54a6-42c5-8c20-e2a523dfc1ac';
    _userId = await _storageService.getString('userId') ??
        'edb0ee26-c081-4d3a-9c38-bd0d479cb219';

    await Future.wait([
      _loadCountries(),
      _loadProvinces(),
    ]);
  }

  /// Ülke listesini yükle
  Future<void> _loadCountries() async {
    try {
      final response = await _countryService.readDropbox<Map<String, dynamic>>(
        customerId: _customerId,
        institutionId: _institutionId,
        customAction: 'GetCountryListDropbox',
      );

      if (response != null && mounted) {
        final countryResponse = SelectCountryResponse.fromJson(response);
        setState(() {
          _countries = countryResponse.result;
        });
      }
    } catch (e) {
      print('❌ Ülke listesi yükleme hatası: $e');
    }
  }

  /// İl listesini yükle
  Future<void> _loadProvinces() async {
    if (!_hasListPermission) {
      return;
    }

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final response = await _provinceService.read<Map<String, dynamic>>(
        page: _currentPage,
        size: _pageSize,
        customerId: _customerId,
        institutionId: _institutionId,
        userId: _userId,
        customAction: 'GetProvinceList',
      );

      if (response != null && mounted) {
        final provinceResponse = ProvinceDefinitionsResponse.fromJson(response);
        setState(() {
          _provinces = provinceResponse.result;
          _totalRows = provinceResponse.refId ?? 0;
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
        .where((province) =>
            (province.provinceName
                    ?.toLowerCase()
                    .contains(_searchValue.toLowerCase()) ??
                false) ||
            (province.countryName
                    ?.toLowerCase()
                    .contains(_searchValue.toLowerCase()) ??
                false))
        .toList();
  }

  // ==================== 🛠️ Helper Methods ====================

  /// Dialog açma yardımcı metodu
  void _showCreateDialog({ProvinceDefinitionModel? data}) {
    showDialog(
      context: context,
      builder: (context) => ProvinceDefinitionsCreateDialog(
        initialData: data,
        countries: _countries,
        onSubmit: (model) async {
          Navigator.of(context).pop();
          await _handleSubmit(model);
        },
      ),
    );
  }

  // ==================== 🎯 Actions & Events ====================

  /// Ekleme işlemi
  void _onAdd() {
    if (!_hasAddPermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yetkiniz yok'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _showCreateDialog();
  }

  /// Arama değişikliği
  void _onSearchChanged(String value) {
    setState(() {
      _searchValue = value;
      _currentPage = 0;
    });

    // Debounce için bekleme
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchValue == value && mounted) {
        _loadProvinces();
      }
    });
  }

  /// Export işlemi
  void _onExport(String type) {
    // TODO: Export işlemi implement edilecek
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$type formatında dışa aktarılacak'),
      ),
    );
  }

  /// Satıra tıklama
  void _onRowClick(ProvinceDefinitionModel province) {
    // TODO: Detay sayfasına yönlendirme
  }

  /// Güncelleme işlemi
  void _onUpdate(ProvinceDefinitionModel province) {
    if (!_hasUpdatePermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yetkiniz yok'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _showCreateDialog(data: province);
  }

  /// Silme işlemi
  Future<void> _onDelete(ProvinceDefinitionModel province) async {
    if (!_hasDeletePermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yetkiniz yok'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final bool? confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Silme Onayı'),
        content: Text(
            '${province.provinceName} adlı ili silmek istediğinizden emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        setState(() {
          _isLoading = true;
        });

        final success = await _provinceService.delete(
          id: province.id,
          customAction: 'DeleteProvince',
        );

        if (success && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('İl başarıyla silindi')),
          );
          await _loadProvinces();
        } else {
          if (mounted) {
            _showErrorSnackBar('İl silinirken bir hata oluştu');
          }
        }
      } catch (e) {
        print('❌ İl silme hatası: $e');
        if (mounted) {
          _showErrorSnackBar('İl silinirken bir hata oluştu: $e');
        }
      } finally {
        if (mounted) {
          setState(() {
            _isLoading = false;
          });
        }
      }
    }
  }

  /// Form gönderme işlemi
  Future<void> _handleSubmit(ProvinceDefinitionModel model) async {
    try {
      setState(() {
        _isLoading = true;
      });

      final result = model.id != null
          ? await _provinceService.update<Map<String, dynamic>>(
              model.toJson(),
              customAction: 'UpdateProvinceById',
            )
          : await _provinceService.create<Map<String, dynamic>>(
              model.toJson(),
              customAction: 'InsertProvince',
            );

      if (result != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              model.id != null
                  ? '✅ İl başarıyla güncellendi'
                  : '✅ İl başarıyla eklendi',
            ),
            backgroundColor: Colors.green,
          ),
        );
        await _loadProvinces();
      } else {
        _showErrorSnackBar('İşlem başarısız');
      }
    } catch (e) {
      _showErrorSnackBar('Hata: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showErrorSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ $message'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Sayfa değişikliği
  void _onPageChange(PaginationState state) {
    setState(() {
      _currentPage = state.pageIndex;
      _pageSize = state.pageSize;
    });
    _loadProvinces();
  }

  /// Sıralama değişikliği
  void _onSortChange(SortEvent event) {
    // TODO: Sıralama implement edilecek
    _loadProvinces();
  }

  // ==================== 🎨 UI Section ====================

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'İl Tanımları',
      child: RefreshIndicator(
        onRefresh: _loadProvinces,
        child: CoderBasePage(
          header: ProvinceDefinitionsCreateHeader(
            onAdd: _onAdd,
            onSearch: _onSearchChanged,
            onExport: _onExport,
            hasAddPermission: _hasAddPermission,
            hasFilterPermission: _hasAddPermission,
            isLoading: _isLoading,
            searchValue: _searchValue,
          ),
          child: ProvinceDefinitionsList(
            data: _getFilteredProvinces(),
            isLoading: _isLoading,
            errorMessage: _hasError ? _errorMessage : null,
            totalRows: _totalRows,
            filterValue: _searchValue,
            currentPage:
                _currentPage + 1, // Convert 0-based to 1-based for display
            pageSize: _pageSize,
            onRowClick: _onRowClick,
            onSortChange: _onSortChange,
            onPageChange: _onPageChange,
            onUpdate: _onUpdate,
            onDelete: _onDelete,
            hasUpdatePermission: _hasUpdatePermission,
            hasDeletePermission: _hasDeletePermission,
          ),
        ),
      ),
    );
  }
}
