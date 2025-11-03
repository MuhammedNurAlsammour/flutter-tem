import 'package:flutter/material.dart';

import '../../../core/injection/injection.dart';
import '../../../core/storage/storage_service.dart';

/// Widget لعرض محتويات StorageService للتطوير والتصحيح
class StorageDebugWidget extends StatefulWidget {
  const StorageDebugWidget({super.key});

  @override
  State<StorageDebugWidget> createState() => _StorageDebugWidgetState();
}

class _StorageDebugWidgetState extends State<StorageDebugWidget> {
  late StorageService _storageService;
  Map<String, dynamic> _storageData = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _storageService = locate<StorageService>();
    _loadStorageData();
  }

  /// تحميل جميع بيانات التخزين
  Future<void> _loadStorageData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final data = <String, dynamic>{};

      // بيانات المستخدم
      final userData = await _storageService.getUserData();
      if (userData != null) {
        data['بيانات المستخدم'] = userData;
      }

      // بيانات الموظف
      final employeeData = await _storageService.getEmployeeData();
      if (employeeData != null) {
        data['بيانات الموظف'] = employeeData;
      }

      // الصلاحيات
      final permissions = await _storageService.getUserPermissions();
      if (permissions.isNotEmpty) {
        data['الصلاحيات'] = permissions;
      }

      // الأدوار
      final roles = await _storageService.getUserRoles();
      if (roles.isNotEmpty) {
        data['الأدوار'] = roles;
      }

      // Token
      final token = await _storageService.getAccessToken();
      if (token != null) {
        data['Access Token'] = '${token.substring(0, 20)}... (مختصر)';
      }

      // Refresh Token
      final refreshToken = await _storageService.getRefreshToken();
      if (refreshToken != null) {
        data['Refresh Token'] = '${refreshToken.substring(0, 20)}... (مختصر)';
      }

      // معلومات الجلسة
      final sessionStart = await _storageService.getSessionStartTime();
      if (sessionStart != null) {
        data['بداية الجلسة'] = sessionStart.toString();
      }

      // حالة الضيف
      final isGuest = await _storageService.isGuestMode();
      data['وضع الضيف'] = isGuest;

      // دور المستخدم
      final userRole = await _storageService.getUserRole();
      if (userRole != null) {
        data['دور المستخدم'] = userRole;
      }

      setState(() {
        _storageData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _storageData = {'خطأ': 'فشل في تحميل البيانات: $e'};
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Storage Debug'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadStorageData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _storageData.isEmpty
              ? const Center(
                  child: Text(
                    'لا توجد بيانات في التخزين',
                    style: TextStyle(fontSize: 18),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // عنوان
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.blue),
                      ),
                      child: const Text(
                        'محتويات StorageService',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // عرض البيانات
                    ..._storageData.entries.map((entry) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.key,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  _formatValue(entry.value),
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),

                    const SizedBox(height: 16),

                    // أزرار الإجراءات
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () async {
                              await _storageService.clearAllData();
                              _loadStorageData();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('تم مسح جميع البيانات'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            },
                            icon: const Icon(Icons.delete_forever),
                            label: const Text('مسح الكل'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: _loadStorageData,
                            icon: const Icon(Icons.refresh),
                            label: const Text('تحديث'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
    );
  }

  /// تنسيق القيم للعرض
  String _formatValue(dynamic value) {
    if (value is List) {
      return value.join('\n');
    } else if (value is Map) {
      return value.entries.map((e) => '${e.key}: ${e.value}').join('\n');
    } else {
      return value.toString();
    }
  }
}
