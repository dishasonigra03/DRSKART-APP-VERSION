import 'dart:async';

import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../services/session_manager.dart';
import '../website/home_screen.dart';
import '../widgets/drskart_widgets.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  Timer? _timer;

  late AnimationController _loadingController;

  late Animation<double> _dot1Animation;
  late Animation<double> _dot2Animation;
  late Animation<double> _dot3Animation;

  @override
  void initState() {
    super.initState();

    // Loading dots animation
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _dot1Animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _loadingController,
        curve: const Interval(
          0.0,
          0.6,
          curve: Curves.easeInOut,
        ),
      ),
    );

    _dot2Animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _loadingController,
        curve: const Interval(
          0.15,
          0.75,
          curve: Curves.easeInOut,
        ),
      ),
    );

    _dot3Animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _loadingController,
        curve: const Interval(
          0.3,
          0.9,
          curve: Curves.easeInOut,
        ),
      ),
    );

    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      await SessionManager.init();
      if (SessionManager.isLoggedIn) {
        try {
          await AuthService.getProfile();
        } catch (_) {
          // If offline or token expired, keep cached or handle gracefully
        }
      }
    } catch (_) {}

    await Future.delayed(const Duration(milliseconds: 2000));
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const DrsKartLogo(
                width: 245,
              ),

              const SizedBox(height: 42),

              const Text(
                "India's Most Trusted",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF12345B),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Healthcare Marketplace',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF287BA8),
                ),
              ),

              const SizedBox(height: 55),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _loadingDot(
                    const Color(0xFF24BDB5),
                    _dot1Animation,
                  ),
                  _loadingDot(
                    const Color(0xFF7ADBD6),
                    _dot2Animation,
                  ),
                  _loadingDot(
                    const Color(0xFFE1E5E9),
                    _dot3Animation,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              const Text(
                'Loading...',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF6684A3),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _loadingDot(
    Color color,
    Animation<double> animation,
  ) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final value = animation.value;

        return Transform.translate(
          offset: Offset(
            0,
            -7 * value,
          ),
          child: Opacity(
            opacity: 0.4 + (0.6 * value),
            child: Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.symmetric(
                horizontal: 5,
              ),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
          ),
        );
      },
    );
  }
}