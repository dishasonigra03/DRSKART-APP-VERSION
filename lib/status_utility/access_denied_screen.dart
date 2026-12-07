import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../screens/login_screen.dart';

class AccessDeniedScreen extends StatelessWidget {
  const AccessDeniedScreen({
    super.key,
  });

  void _goBack(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(
        context,
        '/home',
      );
    }
  }

  void _goToLogin(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      body: SafeArea(
        child: Column(
          children: [
            _AccessDeniedHeader(
              onBack: () => _goBack(context),
            ),

            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 40,
                  ),
                  child: ConstrainedBox(
                    constraints:
                        const BoxConstraints(
                      maxWidth: 430,
                    ),
                    child: Column(
                      children: [
                        Container(
                          width: 74,
                          height: 74,
                          decoration:
                              const BoxDecoration(
                            color:
                                Color(0xFFD8F5F5),
                            shape: BoxShape.circle,
                          ),
                          alignment:
                              Alignment.center,
                          child: const Icon(
                            Icons.block,
                            size: 31,
                            color: websiteTeal,
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Access Denied',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight:
                                FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          'You donâ€™t have permission to access this page. Please login with an authorized account.',
                          textAlign:
                              TextAlign.center,
                          style: TextStyle(
                            fontSize: 10,
                            height: 1.5,
                            color:
                                websiteTextGrey,
                          ),
                        ),

                        const SizedBox(height: 28),

                        WebsiteBlueButton(
                          text: 'â†’ Go to Login',
                          onPressed: () =>
                              _goToLogin(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccessDeniedHeader extends StatelessWidget {
  final VoidCallback onBack;

  const _AccessDeniedHeader({
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: onBack,
              padding: EdgeInsets.zero,
              constraints:
                  const BoxConstraints(),
              icon: const Icon(
                Icons.arrow_back,
                color: websiteNavy,
                size: 25,
              ),
            ),
            const SizedBox(width: 25),
            Image.asset(
              'assets/images/drskart_logo.jpg',
              width: 104,
              height: 40,
              fit: BoxFit.contain,
              errorBuilder:
                  (context, error, stackTrace) {
                return const Text(
                  'DrsKart',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight:
                        FontWeight.w500,
                    color: websiteTeal,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
