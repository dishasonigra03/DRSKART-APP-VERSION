import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({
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

  void _goHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home',
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      body: SafeArea(
        child: Column(
          children: [
            _NotFoundHeader(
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
                          child: const Text(
                            '404',
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight:
                                  FontWeight.w800,
                              color: websiteTeal,
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        const Text(
                          'Page Not Found',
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
                          'Oops! The page you are looking for doesn’t exist or has been moved.',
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
                          text: 'Go to Home',
                          onPressed: () =>
                              _goHome(context),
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

class _NotFoundHeader extends StatelessWidget {
  final VoidCallback onBack;

  const _NotFoundHeader({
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
