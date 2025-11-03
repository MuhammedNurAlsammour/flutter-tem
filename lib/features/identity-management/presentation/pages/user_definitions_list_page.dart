import 'package:flutter/material.dart';
import 'package:store_platform_flutter/core/storage/storage_service.dart';
import '../../../../core/injection/injection.dart';
import '../../../../core/layout/app_layout.dart';
import '../../services/user_definitions_service.dart';
import '../../contracts/models/user_definition_model.dart';
import '../../widgets/user_definitions/index.dart';
import '../../../../shared/widgets/pagination_widget.dart';

class UserDefinitionsListPage extends StatefulWidget {
  const UserDefinitionsListPage({super.key});

  @override
  State<UserDefinitionsListPage> createState() => _UserDefinitionsListPageState();
}

class _UserDefinitionsListPageState extends State<UserDefinitionsListPage> {
  final UserDefinitionsService _userService = locate<UserDefinitionsService>();
  final TextEditingController _searchController = TextEditingController();
  final StorageService _storageService = locate<StorageService>();

  List<UserDefinitionModel> _users = [];
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  
  // متغيرات الترقيم
  int _currentPage = 1;
  int _size = 10;
  int _totalUsers = 0;
  int _totalPages = 0;
  
  // متغيرات الفلترة
  String _searchTerm = '';
  bool? _isActiveFilter;
  String? _selectedCustomerId;
  String? _selectedInstitutionId;
  String? _selectedUserId;

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  Future<void> _initializeData() async {
    // تحميل البيانات من التخزين
    _selectedCustomerId = await _storageService.getString('customerId');
    _selectedInstitutionId = await _storageService.getString('institutionId') ?? '17b48d1e-54a6-42c5-8c20-e2a523dfc1ac';
    _selectedUserId = await _storageService.getString('userId') ?? 'edb0ee26-c081-4d3a-9c38-bd0d479cb219';
    
    // تحميل المستخدمين
    _loadUsers();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      print('📋 تحميل المستخدمين - الصفحة: $_currentPage');
      
      final response = await _userService.read(
        page: _currentPage,
        size: _size,
        customerId: _selectedCustomerId,
        institutionId: _selectedInstitutionId,
        isActive: _isActiveFilter == true ? 1 : 0,
        userId: _selectedUserId,
        customAction: 'GetAllUsers',
      );

      if (response != null && mounted) {
        final List<dynamic> usersData = response['users'] ?? response['result'] ?? response['data'] ?? [];
        final users = usersData.map((json) => UserDefinitionModel.fromJson(json)).toList();
        
        setState(() {
          _users = users;
          _totalUsers = response['totalCount'] ?? response['total'] ?? users.length;
          _totalPages = (_totalUsers / _size).ceil();
          _isLoading = false;
          _hasError = false;
        });
        
        print('✅ تم تحميل ${users.length} مستخدم');
      } else {
        _setError('فشل في تحميل المستخدمين');
      }
    } catch (e) {
      print('❌ خطأ في تحميل المستخدمين: $e');
      _setError('خطأ في تحميل المستخدمين: $e');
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

  void _onSearchChanged(String value) {
    setState(() {
      _searchTerm = value;
      _currentPage = 1;
    });
    
    // تأخير البحث
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_searchTerm == value && mounted) {
        _loadUsers();
      }
    });
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
    _loadUsers();
  }

  void _onFilterChanged() {
    setState(() {
      _currentPage = 1;
    });
    _loadUsers();
  }

  Future<void> _deleteUser(UserDefinitionModel user) async {
    try {
      final success = await _userService.delete();
      
      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ تم حذف المستخدم بنجاح'),
            backgroundColor: Colors.green,
          ),
        );
        _loadUsers(); // إعادة تحميل القائمة
      } else {
        _showErrorSnackBar('فشل في حذف المستخدم');
      }
    } catch (e) {
      _showErrorSnackBar('خطأ في حذف المستخدم: $e');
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

  @override
  Widget build(BuildContext context) {
    return AppLayout(
      title: 'Kullanıcı Yönetimi',
      child: RefreshIndicator(
        onRefresh: _loadUsers,
        child: Column(
          children: [
            // رأس القائمة - مكون منفصل من user_definitions/list/
            UsersListHeader(
              searchController: _searchController,
              onSearchChanged: _onSearchChanged,
              isActiveFilter: _isActiveFilter,
              onActiveFilterChanged: (value) {
                setState(() {
                  _isActiveFilter = value;
                });
                _onFilterChanged();
              },
              onRefresh: _loadUsers,
              isLoading: _isLoading,
              onAddUser: () {
                // TODO: إضافة مستخدم جديد
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('➕ Kullanıcı ekleme ekranı geliştiriliyor'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
            
            const SizedBox(height: 16),
            
            // جدول المستخدمين - مكون منفصل من user_definitions/list/
            Expanded(
              child: UsersList(
                users: _users,
                onDeleteUser: _deleteUser,
                isLoading: _isLoading,
                hasError: _hasError,
                errorMessage: _errorMessage,
                onRetry: _loadUsers,
              ),
            ),
            
            // مكون الترقيم - مكون مشترك من shared/widgets/
            if (_totalPages > 1 && !_isLoading && !_hasError)
              Container(
                margin: const EdgeInsets.only(top: 16),
                child: PaginationWidget(
                  currentPage: _currentPage,
                  totalPages: _totalPages,
                  totalItems: _totalUsers,
                  onPageChanged: _onPageChanged,
                  itemName: 'kullanıcı',
                ),
              ),
          ],
        ),
      ),
    );
  }
} 