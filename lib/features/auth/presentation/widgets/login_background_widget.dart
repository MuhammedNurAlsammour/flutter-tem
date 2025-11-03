import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Giriş sayfası arka plan widget'ı - Angular'daki slider background gibi
/// Yeşil gradient ve animasyonlu öğeler içerir
class LoginBackgroundWidget extends StatefulWidget {
  const LoginBackgroundWidget({super.key});

  @override
  State<LoginBackgroundWidget> createState() => _LoginBackgroundWidgetState();
}

class _LoginBackgroundWidgetState extends State<LoginBackgroundWidget>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late List<AnimationController> _circleControllers;
  late List<Animation<double>> _circleAnimations;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  /// Animasyonları başlat - Angular'daki slider animasyonları gibi
  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    ));

    // Dönen daireler için animasyonlar
    _circleControllers = List.generate(3, (index) {
      return AnimationController(
        duration: Duration(seconds: 15 + (index * 5)),
        vsync: this,
      );
    });

    _circleAnimations = _circleControllers.map((controller) {
      return Tween<double>(
        begin: 0.0,
        end: 2 * math.pi,
      ).animate(CurvedAnimation(
        parent: controller,
        curve: Curves.linear,
      ));
    }).toList();

    // Animasyonları başlat
    _animationController.repeat();
    for (var controller in _circleControllers) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    for (var controller in _circleControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/Al-waseelahSy/Al-waseelahSy/bksplash.png'),
          fit: BoxFit.cover,
        ),
      ),
      child: Stack(
        children: [

        ],
      ),
    );
  }

  /// Animasyonlu arka plan öğeleri
  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return CustomPaint(
          size: Size.infinite,
          painter: AnimatedBackgroundPainter(_animation.value),
        );
      },
    );
  }

  /// Dekoratif dönen daireler
  Widget _buildDecorativeCircles() {
    return Stack(
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _circleAnimations[index],
          builder: (context, child) {
            return Positioned(
              top: 120 + (index * 180),
              right: 60 + (index * 40),
              child: Transform.rotate(
                angle: _circleAnimations[index].value,
                child: Container(
                  width: 60 + (index * 15),
                  height: 60 + (index * 15),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}

/// Animasyonlu arka plan painter
class AnimatedBackgroundPainter extends CustomPainter {
  final double animationValue;

  AnimatedBackgroundPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.03);

    // Animasyonlu dalga efektleri (daha subtle)
    final path = Path();
    final waveHeight = 30.0;
    final waveLength = size.width / 4;

    path.moveTo(0, size.height * 0.4);

    for (double x = 0; x <= size.width; x += 1) {
      final y = size.height * 0.4 +
          waveHeight *
              math.sin((x / waveLength) * 2 * math.pi + animationValue);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // İkinci dalga (daha subtle)
    final paint2 = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withOpacity(0.02);

    final path2 = Path();
    path2.moveTo(0, size.height * 0.8);

    for (double x = 0; x <= size.width; x += 1) {
      final y = size.height * 0.8 +
          (waveHeight * 0.5) *
              math.sin((x / (waveLength * 2)) * 2 * math.pi - animationValue);
      path2.lineTo(x, y);
    }

    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(AnimatedBackgroundPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
