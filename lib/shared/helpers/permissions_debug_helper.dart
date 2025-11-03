import '../../common/services/Auth/permissions_service.dart';
import '../../core/injection/injection.dart';
import '../../core/storage/storage_service.dart';

/// مساعد لتشخيص مشاكل الصلاحيات
class PermissionsDebugHelper {
  static final StorageService _storageService = locate<StorageService>();
  static final PermissionsService _permissionsService =
      locate<PermissionsService>();

  /// تشخيص شامل لمشاكل الصلاحيات
  static Future<void> diagnosePermissionsIssues() async {
    print('\n🔍 ========== تشخيص مشاكل الصلاحيات ==========');

    try {
      // 1. التحقق من الصلاحيات المحفوظة محلياً
      print('\n📱 1. التحقق من الصلاحيات المحفوظة محلياً:');
      final savedPermissions = await _storageService.getUserPermissions();
      if (savedPermissions.isNotEmpty) {
        print('✅ تم العثور على ${savedPermissions.length} صلاحية محفوظة:');
        for (int i = 0; i < savedPermissions.length; i++) {
          print('   ${i + 1}. ${savedPermissions[i]}');
        }
      } else {
        print('❌ لا توجد صلاحيات محفوظة محلياً');
      }

      // 3. التحقق من بيانات المستخدم
      print('\n👤 3. التحقق من بيانات المستخدم:');
      final userData = await _storageService.getUserData();
      if (userData != null) {
        print('✅ بيانات المستخدم موجودة:');
        userData.forEach((key, value) {
          print('   $key: $value');
        });

        // محاولة جلب الصلاحيات من API باستخدام ID المستخدم
        final userId = userData['id'] ?? userData['userId'];
        if (userId != null) {
          print('\n🌐 4. محاولة جلب الصلاحيات من API:');
          await _testApiPermissions(userId.toString());
        } else {
          print('❌ لم يتم العثور على معرف المستخدم في البيانات');
        }
      } else {
        print('❌ لا توجد بيانات مستخدم');
      }
    } catch (e) {
      print('❌ خطأ في التشخيص: $e');
    }

    print('\n🔍 ========== نهاية التشخيص ==========\n');
  }

  /// اختبار جلب الصلاحيات من API
  static Future<void> _testApiPermissions(String userId) async {
    try {
      print('🔄 جاري جلب الصلاحيات من API للمستخدم: $userId');

      // اختبار readFilter
      final permissionsByFilter =
          await _permissionsService.readFilter(userId, {'id': userId});
      if (permissionsByFilter != null &&
          permissionsByFilter.permissions != null) {
        print(
            '✅ تم جلب الصلاحيات عبر readFilter: ${permissionsByFilter.permissions!.length} صلاحية');
        for (int i = 0; i < permissionsByFilter.permissions!.length; i++) {
          print('   ${i + 1}. ${permissionsByFilter.permissions![i]}');
        }
      } else {
        print('❌ فشل في جلب الصلاحيات عبر readFilter');
      }

      // اختبار readId
      final permissionsById = await _permissionsService.readId(userId);
      if (permissionsById != null && permissionsById.permissions != null) {
        print(
            '✅ تم جلب الصلاحيات عبر readId: ${permissionsById.permissions!.length} صلاحية');
        for (int i = 0; i < permissionsById.permissions!.length; i++) {
          print('   ${i + 1}. ${permissionsById.permissions![i]}');
        }
      } else {
        print('❌ فشل في جلب الصلاحيات عبر readId');
      }

      // اختبار getUserRoles
      final userRoles = await _permissionsService.getUserRoles(userId);
      if (userRoles != null && userRoles.userRoles.isNotEmpty) {
        print('✅ تم جلب الأدوار: ${userRoles.userRoles.length} دور');
        for (int i = 0; i < userRoles.userRoles.length; i++) {
          print('   ${i + 1}. ${userRoles.userRoles[i]}');
        }
      } else {
        print('❌ فشل في جلب الأدوار');
      }
    } catch (e) {
      print('❌ خطأ في جلب البيانات من API: $e');
    }
  }

  /// إعادة جلب وحفظ الصلاحيات يدوياً
  static Future<void> refreshPermissionsManually() async {
    print('\n🔄 ========== إعادة جلب الصلاحيات يدوياً ==========');

    try {
      final userData = await _storageService.getUserData();
      if (userData == null) {
        print('❌ لا توجد بيانات مستخدم - لا يمكن جلب الصلاحيات');
        return;
      }

      final userId = userData['id'] ?? userData['userId'];
      if (userId == null) {
        print('❌ لم يتم العثور على معرف المستخدم');
        return;
      }

      print('🆔 معرف المستخدم: $userId');

      // جلب وحفظ الصلاحيات
      print('\n🔐 جلب الصلاحيات...');
      final permissions = await _permissionsService.readFilter(userId, {'id': userId});
      if (permissions != null && permissions.permissions != null) {
        await _storageService.saveUserPermissions(permissions.permissions!);
        print('✅ تم حفظ ${permissions.permissions!.length} صلاحية');
      } else {
        print('❌ فشل في جلب الصلاحيات');
      }

      // جلب وحفظ الأدوار
      print('\n👥 جلب الأدوار...');
      final roles = await _permissionsService.getUserRoles(userId);
      if (roles != null && roles.userRoles.isNotEmpty) {
        await _storageService.saveUserRoles(roles.userRoles);
        print('✅ تم حفظ ${roles.userRoles.length} دور');
      } else {
        print('❌ فشل في جلب الأدوار');
      }

      print('\n🔄 ========== انتهت العملية ==========\n');
    } catch (e) {
      print('❌ خطأ في إعادة جلب الصلاحيات: $e');
    }
  }
}
