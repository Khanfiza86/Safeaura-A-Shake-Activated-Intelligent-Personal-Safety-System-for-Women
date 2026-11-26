// lib/screens/splash/splash_screen.dart

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../routes/app_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // -----------------------------------------
    // SPLASH ANIMATION
    // -----------------------------------------
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.03,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );

    _controller.forward();

    // -----------------------------------------
    // GO TO ONBOARDING AFTER 1 SECOND
    // -----------------------------------------
    _timer = Timer(
      const Duration(seconds: 1),
      _goToOnboarding,
    );
  }

  void _goToOnboarding() {
    if (!mounted) return;

    context.go(AppRoutes.onboarding);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17133F),

      body: SizedBox.expand(
        child: AnimatedBuilder(
          animation: _controller,

          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,

              child: Transform.scale(
                scale: _scaleAnimation.value,

                child: child,
              ),
            );
          },

          child: Image.asset(
            'assets/images/splash_background.png',
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}