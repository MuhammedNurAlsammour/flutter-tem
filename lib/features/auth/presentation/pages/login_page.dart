import 'package:flutter/material.dart';

import '../../../../auth/services/auth_service.dart';
import '../../../../common/services/Auth/permissions_service.dart';
import '../../../../core/injection/injection.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/services/alert_service.dart';
import '../../../../core/storage/storage_service.dart';
import '../../services/personnel_service.dart';
import '../controllers/login_controller.dart';
import '../widgets/login_background_widget.dart';
import '../widgets/login_form_widget.dart';

/// Giriş sayfası - Angular'daki login component'inin Flutter karşılığı
/// Kullanıcı giriş işlemlerini yönetir ve aynı iş mantığını uygular
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  late final LoginController _controller;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _initializeController();
    _initializeAnimations();
    _checkAuthStatus();
  }

  /// Controller'ı başlat ve dependency injection ile servisleri al
  void _initializeController() {
    _controller = LoginController(
      authService: locate<AuthService>(),
      permissionsService: locate<PermissionsService>(),
      personnelService: locate<PersonnelService>(),
      storageService: locate<StorageService>(),
      alertService: locate<AlertService>(),
      appRouter: locate<AppRouter>(),
    );
  }

  /// Animasyonları başlat - Angular'daki slider animasyonları gibi
  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.forward();
  }

  /// Kimlik doğrulama durumunu kontrol et
  /// Angular'daki ngOnInit gibi
  Future<void> _checkAuthStatus() async {
    final isAuthenticated = await _controller.checkAuthStatus();
    if (isAuthenticated && mounted) {
      // Eğer kullanıcı zaten giriş yapmışsa ana sayfaya yönlendir
      locate<AppRouter>().router.go(AppRoutes.home);
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Arka plan - Angular'daki slider background gibi
          const LoginBackgroundWidget(),

          // Ana içerik
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const SizedBox(height: 40),

                    // Logo ve hoş geldin mesajı
                    _buildWelcomeSection(),

                    const SizedBox(height: 40),

                    // Giriş formu - Angular'daki form gibi
                    AnimatedBuilder(
                      animation: _controller,
                      builder: (context, child) {
                        return LoginFormWidget(
                          controller: _controller,
                          isLoading: _controller.isLoading,
                        );
                      },
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),

          // Loading overlay - Angular'daki spinner gibi
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return _controller.isLoading
                  ? Container(
                      color: Colors.black.withOpacity(0.3),
                      child: const Center(
                        child: CircularProgressIndicator(
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      ),
                    )
                  : const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  /// Logo ve hoş geldin mesajı bölümü
  Widget _buildWelcomeSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(0, 0, 0, 0).withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Logo - Angular'daki logo gibi
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'الوسيلة',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'السورية',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Hoş geldin mesajı
          Column(
            children: [
              Text(
                'مرحباً بك مجدداً',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'سجل الدخول للمتابعة',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
