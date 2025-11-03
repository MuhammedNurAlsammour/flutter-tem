import 'package:flutter/material.dart';

import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../../../core/storage/storage_service.dart';
import '../../../../shared/widgets/pages/base-page/index.dart';
import '../../contracts/models/job_opportunity_model.dart';
import '../../services/job_opportunities_service.dart';
import '../../widgets/job_opportunities/create/job_opportunities_create_header.dart';
import '../../widgets/job_opportunities/dialogs/job_opportunities_create_dialog.dart';
import '../../widgets/job_opportunities/list/job_opportunities_list.dart';

/// İş İlanları Sayfası
/// İş ilanlarını listeleme, ekleme ve güncelleme için ana sayfa
class JobOpportunitiesPage extends StatefulWidget {
  const JobOpportunitiesPage({super.key});

  @override
  State<JobOpportunitiesPage> createState() => _JobOpportunitiesPageState();
}

class _JobOpportunitiesPageState extends State<JobOpportunitiesPage> {
  // ==================== Services ====================
  final JobOpportunitiesService _jobOpportunitiesService =
      locate<JobOpportunitiesService>();
  final StorageService _storageService = locate<StorageService>();

  // ==================== Controllers ====================
  final TextEditingController _searchController = TextEditingController();

  // ==================== State Variables ====================
  List<JobOpportunityModel> _jobOpportunities = [];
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

    await _loadJobOpportunities();
  }

  /// İş ilanları listesini yükle
  Future<void> _loadJobOpportunities() async {
    if (!_hasListPermission) {
      return;
    }

    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final response =
          await _jobOpportunitiesService.read<Map<String, dynamic>>(
        page: _currentPage,
        size: _pageSize,
        customerId: _customerId,
        institutionId: _institutionId,
        userId: _userId,
        customAction: 'GetAllJobOpportunities',
      );

      if (response != null && mounted) {
        final jobOpportunitiesResponse =
            JobOpportunitiesResponse.fromJson(response);
        setState(() {
          _jobOpportunities = jobOpportunitiesResponse.result;
          _totalRows = jobOpportunitiesResponse.refId ?? 0;
          _isLoading = false;
          _hasError = false;
        });
      } else {
        _setError('İş ilanları listesi yüklenemedi');
      }
    } catch (e) {
      print('❌ İş ilanları listesi yükleme hatası: $e');
      _setError('İş ilanları listesi yükleme hatası: $e');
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

  /// İş ilanları verilerini filtrele
  List<JobOpportunityModel> _getFilteredJobOpportunities() {
    if (_searchValue.isEmpty) {
      return _jobOpportunities;
    }

    return _jobOpportunities
        .where((job) =>
            (job.title?.toLowerCase().contains(_searchValue.toLowerCase()) ??
                false) ||
            (job.description
                    ?.toLowerCase()
                    .contains(_searchValue.toLowerCase()) ??
                false) ||
            (job.cityName?.toLowerCase().contains(_searchValue.toLowerCase()) ??
                false))
        .toList();
  }

  // ==================== 🛠️ Helper Methods ====================

  /// Dialog açma yardımcı metodu
  void _showCreateDialog({JobOpportunityModel? data}) {
    showDialog(
      context: context,
      builder: (context) => JobOpportunitiesCreateDialog(
        initialData: data,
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
        _loadJobOpportunities();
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
  void _onRowClick(JobOpportunityModel jobOpportunity) {
    // TODO: Detay sayfasına yönlendirme
  }

  /// Güncelleme işlemi
  void _onUpdate(JobOpportunityModel jobOpportunity) {
    if (!_hasUpdatePermission) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Yetkiniz yok'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    _showCreateDialog(data: jobOpportunity);
  }

  /// Silme işlemi
  Future<void> _onDelete(JobOpportunityModel jobOpportunity) async {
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
            '${jobOpportunity.title} adlı iş ilanını silmek istediğinizden emin misiniz?'),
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

        final success = await _jobOpportunitiesService.delete(
          id: jobOpportunity.id,
          customAction: 'DeleteJobOpportunities',
        );

        if (success && mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('İş ilanı başarıyla silindi')),
          );
          await _loadJobOpportunities();
        } else {
          if (mounted) {
            _showErrorSnackBar('İş ilanı silinirken bir hata oluştu');
          }
        }
      } catch (e) {
        print('❌ İş ilanı silme hatası: $e');
        if (mounted) {
          _showErrorSnackBar('İş ilanı silinirken bir hata oluştu: $e');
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
  Future<void> _handleSubmit(JobOpportunityModel model) async {
    try {
      setState(() {
        _isLoading = true;
      });

      final result = model.id != null
          ? await _jobOpportunitiesService.update<Map<String, dynamic>>(
              model.toJson(),
              customAction: 'UpdateJobOpportunities',
            )
          : await _jobOpportunitiesService.create<Map<String, dynamic>>(
              model.toJson(),
              customAction: 'CreateJobOpportunities',
            );

      if (result != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              model.id != null
                  ? '✅ İş ilanı başarıyla güncellendi'
                  : '✅ İş ilanı başarıyla eklendi',
            ),
            backgroundColor: Colors.green,
          ),
        );
        await _loadJobOpportunities();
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
    _loadJobOpportunities();
  }

  /// Sıralama değişikliği
  void _onSortChange(SortEvent event) {
    // TODO: Sıralama implement edilecek
    _loadJobOpportunities();
  }

  // ==================== 🎨 UI Section ====================

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'فرص العمل',
      child: RefreshIndicator(
        onRefresh: _loadJobOpportunities,
        child: CoderBasePage(
          header: JobOpportunitiesCreateHeader(
            onAdd: _onAdd,
            onSearch: _onSearchChanged,
            onExport: _onExport,
            hasAddPermission: _hasAddPermission,
            hasFilterPermission: _hasAddPermission,
            isLoading: _isLoading,
            searchValue: _searchValue,
          ),
          child: JobOpportunitiesList(
            data: _getFilteredJobOpportunities(),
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
