import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:store_platform_flutter/features/categorie-management/presentation/pages/categories_all_page.dart';
import 'package:store_platform_flutter/features/home-management/presentation/pages/home_page.dart';
import 'package:store_platform_flutter/features/identity-management/presentation/pages/user_definitions_list_page.dart';

import '../../auth/services/jwt_auth_service.dart';
import '../../features/area-definitions/presentation/pages/province_definitions_page.dart';
import '../../features/area-definitions/presentation/pages/province_selection_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/error/presentation/pages/not_found_page.dart';
import '../../features/job-management/presentation/pages/job_opportunities_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

@singleton
class AppRouter {
  final JwtAuthService _authService;

  AppRouter(this._authService);

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    // Hata sayfası yapılandırması
    errorBuilder: (context, state) => const NotFoundPage(),
    routes: [
      // Splash Route
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashPage(),
      ),

      // Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),

      // Main App Routes
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),

      // Main App Routes
      GoRoute(
        path: '/categories-view',
        builder: (context, state) => const CategoriesAllPage(),
      ),

      // Area Definitions Routes
      GoRoute(
        path: '/area-definitions/province-definitions',
        builder: (context, state) => const ProvinceDefinitionsPage(),
      ),
      GoRoute(
        path: '/area-definitions/province-selection',
        builder: (context, state) => const ProvinceSelectionPage(),
      ),

      // Job Management Routes
      GoRoute(
        path: '/job-management/job-opportunities',
        builder: (context, state) => const JobOpportunitiesPage(),
      ),

      // Identity Management Routes
      GoRoute(
        path: '/user-definitions',
        builder: (context, state) => const UserDefinitionsListPage(),
      ),
      // TODO: إنشاء صفحات الإنشاء والتحرير والعرض
      /*
      GoRoute(
        path: '/identity-management/users/create',
        builder: (context, state) => const UserDefinitionsFormPage(isEdit: false),
      ),
      GoRoute(
        path: '/identity-management/users/:id/edit',
        builder: (context, state) => UserDefinitionsFormPage(
          userId: state.pathParameters['id']!,
          isEdit: true,
        ),
      ),
      GoRoute(
        path: '/identity-management/users/:id/view',
        builder: (context, state) => UserDefinitionsDetailPage(
          userId: state.pathParameters['id']!,
        ),
      ),
      */

      // Error Route - 404 Page Not Found
      GoRoute(
        path: '/404',
        builder: (context, state) => const NotFoundPage(),
      ),

      // Add more routes here as needed
    ],
    redirect: (context, state) async {
      final isAuthenticated = await _authService.identityCheck();
      final currentLocation = state.matchedLocation;

      // إذا كان في صفحة Splash، دعه يمر (لأنها تتولى التحقق بنفسها)
      if (currentLocation == '/splash') {
        return null;
      }

      // إذا كان في صفحة Login، دعه يمر
      if (currentLocation == '/login') {
        // لكن إذا كان مصدقاً، أرسله إلى home
        if (isAuthenticated) {
          return '/home';
        }
        return null;
      }

      // إذا لم يكن مصدقاً ويحاول الوصول لأي صفحة أخرى، أرسله إلى login
      if (!isAuthenticated) {
        return '/login';
      }

      // إذا كان مصدقاً، دعه يمر لأي صفحة
      return null;
    },
  );
}

// Route Names للاستخدام في التطبيق
class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String home = '/home';
  static const String notFound = '/404';

  // Auth Routes
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';
  static const String changePassword = '/change-password';

  // Identity Management Routes
  static const String usersList = '/identity-management/users';
  static const String usersCreate = '/identity-management/users/create';
  static String usersEdit(String id) => '/identity-management/users/$id/edit';
  static String usersView(String id) => '/identity-management/users/$id/view';
}
