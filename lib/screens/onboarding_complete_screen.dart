import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../website/home_screen.dart';
import '../website/website_widgets.dart';

class OnboardingCompleteScreen extends StatefulWidget {
  const OnboardingCompleteScreen({super.key});

  @override
  State<OnboardingCompleteScreen> createState() =>
      _OnboardingCompleteScreenState();
}

class _OnboardingCompleteScreenState
    extends State<OnboardingCompleteScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _exploreDrsKart() {
    // UI-only demo session state.
    UserSession.isLoggedIn = true;

    // Clear the onboarding navigation stack.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: 30),

              const DrsKartLogo(
                width: 145,
              ),

              const Spacer(),

              // Animated success icon.
              ScaleTransition(
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Container(
                    width: 112,
                    height: 112,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE7F7F1),
                      shape: BoxShape.circle,
                    ),
                    child: Container(
                      margin: const EdgeInsets.all(13),
                      decoration: const BoxDecoration(
                        color: Color(0xFFD2EEE4),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 53,
                        color: websiteTeal,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "You're All Set!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Your onboarding is complete.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: websiteTeal,
                ),
              ),

              const SizedBox(height: 9),

              const Text(
                'Start exploring, buying and selling medical\n'
                'equipment on DrsKart.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.6,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 28),

              // Feature summary.
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF7F9FA),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFFE5E9EC),
                  ),
                ),
                child: const Column(
                  children: [
                    _FeatureRow(
                      icon: Icons.search_rounded,
                      title: 'Discover medical equipment',
                    ),
                    SizedBox(height: 15),
                    _FeatureRow(
                      icon: Icons.storefront_outlined,
                      title: 'Connect with buyers and sellers',
                    ),
                    SizedBox(height: 15),
                    _FeatureRow(
                      icon: Icons.verified_user_outlined,
                      title: 'Explore business opportunities',
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: 'Explore DrsKart',
                  onPressed: _exploreDrsKart,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Your medical marketplace journey starts here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 9,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String title;

  const _FeatureRow({
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFE5F4EF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            size: 17,
            color: websiteTeal,
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: drsNavy,
            ),
          ),
        ),
        const Icon(
          Icons.check_circle_rounded,
          size: 16,
          color: websiteTeal,
        ),
      ],
    );
  }
}