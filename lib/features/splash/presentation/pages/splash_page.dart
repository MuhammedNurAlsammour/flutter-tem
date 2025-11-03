import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../auth/services/jwt_auth_service.dart';
import '../../../../core/injection/injection.dart';

// İnşallah bu splash sayfası uygulamamızın açılış ekranını gösterecek
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _checkAuthStatus();
  }

  // Kimlik doğrulama durumunu kontrol et
  Future<void> _checkAuthStatus() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    final authService = locate<JwtAuthService>();
    final isAuthenticated = await authService.identityCheck();

    if (mounted) {
      if (isAuthenticated) {
        context.go('/home');
      } else {
        context.go('/login');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/Al-waseelahSy/splash.png'),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
