import '../../core/injection/injection.dart';
import '../../core/storage/storage_service.dart';

/// مساعد لعرض بيانات التخزين في وحدة التحكم
class StorageHelper {
  static final StorageService _storageService = locate<StorageService>();

  /// عرض جميع بيانات التخزين في وحدة التحكم
  static Future<void> printAllStorageData() async {
    print('\n🔍 ========== Storage Data ==========');

    try {
      // بيانات المستخدم
      final userData = await _storageService.getUserData();
      if (userData != null) {
        print('📱 بيانات المستخدم:');
        userData.forEach((key, value) {
          print('   $key: $value');
        });
      } else {
        print('📱 بيانات المستخدم: لا توجد بيانات');
      }

      print('');

      // بيانات الموظف
      final employeeData = await _storageService.getEmployeeData();
      if (employeeData != null) {
        print('👤 بيانات الموظف:');
        employeeData.forEach((key, value) {
          print('   $key: $value');
        });
      } else {
        print('👤 بيانات الموظف: لا توجد بيانات');
      }

      print('');

      // الصلاحيات
      final permissions = await _storageService.getUserPermissions();
      if (permissions.isNotEmpty) {
        print('🔐 الصلاحيات (${permissions.length}):');
        for (int i = 0; i < permissions.length; i++) {
          print('   ${i + 1}. ${permissions[i]}');
        }
      } else {
        print('🔐 الصلاحيات: لا توجد صلاحيات');
      }

      print('');

      // الأدوار
      final roles = await _storageService.getUserRoles();
      if (roles.isNotEmpty) {
        print('👥 الأدوار (${roles.length}):');
        for (int i = 0; i < roles.length; i++) {
          print('   ${i + 1}. ${roles[i]}');
        }
      } else {
        print('👥 الأدوار: لا توجد أدوار');
      }

      print('');

      // Token
      final token = await _storageService.getAccessToken();
      if (token != null) {
        print(
            '🎫 Access Token: ${token.substring(0, 20)}... (${token.length} حرف)');
      } else {
        print('🎫 Access Token: لا يوجد');
      }

      // Refresh Token
      final refreshToken = await _storageService.getRefreshToken();
      if (refreshToken != null) {
        print(
            '🔄 Refresh Token: ${refreshToken.substring(0, 20)}... (${refreshToken.length} حرف)');
      } else {
        print('🔄 Refresh Token: لا يوجد');
      }

      print('');

      // معلومات الجلسة
      final sessionStart = await _storageService.getSessionStartTime();
      if (sessionStart != null) {
        print('⏰ بداية الجلسة: $sessionStart');
      } else {
        print('⏰ بداية الجلسة: لا توجد معلومات');
      }

      // حالة الضيف
      final isGuest = await _storageService.isGuestMode();
      print('🚶 وضع الضيف: $isGuest');

      // دور المستخدم
      final userRole = await _storageService.getUserRole();
      if (userRole != null) {
        print('🎭 دور المستخدم: $userRole');
      } else {
        print('🎭 دور المستخدم: لا يوجد');
      }
    } catch (e) {
      print('❌ خطأ في قراءة بيانات التخزين: $e');
    }

    print('🔍 ========== نهاية البيانات ==========\n');
  }

  /// عرض الصلاحيات فقط
  static Future<void> printPermissions() async {
    print('\n🔐 ========== الصلاحيات ==========');

    try {
      final permissions = await _storageService.getUserPermissions();
      if (permissions.isNotEmpty) {
        print('عدد الصلاحيات: ${permissions.length}');
        print('');
        for (int i = 0; i < permissions.length; i++) {
          print('${i + 1}. ${permissions[i]}');
        }
      } else {
        print('لا توجد صلاحيات محفوظة');
      }
    } catch (e) {
      print('❌ خطأ في قراءة الصلاحيات: $e');
    }

    print('🔐 ========== نهاية الصلاحيات ==========\n');
  }

  /// التحقق من صلاحية معينة
  static Future<void> checkPermission(String permissionCode) async {
    print('\n🔍 التحقق من الصلاحية: $permissionCode');

    try {
      final permissions = await _storageService.getUserPermissions();
      final hasPermission = permissions.contains(permissionCode);

      if (hasPermission) {
        print('✅ الصلاحية متوفرة');
      } else {
        print('❌ الصلاحية غير متوفرة');
        print('الصلاحيات المتاحة:');
        if (permissions.isEmpty) {
          print('   لا توجد صلاحيات');
        } else {
          for (int i = 0; i < permissions.length; i++) {
            print('   ${i + 1}. ${permissions[i]}');
          }
        }
      }
    } catch (e) {
      print('❌ خطأ في التحقق من الصلاحية: $e');
    }

    print('🔍 ===============================\n');
  }

  /// مسح جميع البيانات
  static Future<void> clearAllData() async {
    print('\n🗑️ مسح جميع بيانات التخزين...');

    try {
      await _storageService.clearAllData();
      print('✅ تم مسح جميع البيانات بنجاح');
    } catch (e) {
      print('❌ خطأ في مسح البيانات: $e');
    }

    print('🗑️ ===============================\n');
  }
}
