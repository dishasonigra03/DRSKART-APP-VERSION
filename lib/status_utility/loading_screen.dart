import 'package:flutter/material.dart';

import '../../website/website_widgets.dart';

class LoadingScreen extends StatelessWidget {
  final VoidCallback? onExploreProducts;
  final VoidCallback? onBack;

  const LoadingScreen({
    super.key,
    this.onExploreProducts,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      body: SafeArea(
        child: Column(
          children: [
            _StatusHeader(
              onBack: onBack,
            ),

            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 36,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _StatusCircle(
                        child: const Icon(
                          Icons.auto_awesome,
                          color: websiteTeal,
                          size: 30,
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'Please wait...',
                        style: TextStyle(
                          color: websiteNavy,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'LOADING',
                        style: TextStyle(
                          color: websiteTextGrey,
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.3,
                        ),
                      ),

                      const SizedBox(height: 35),

                      _ExploreProductsButton(
                        onPressed: onExploreProducts,
                      ),
                    ],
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

// ------------------------------------------------------------
// HEADER
// ------------------------------------------------------------

class _StatusHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const _StatusHeader({
    this.onBack,
  });

 @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 76,
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.arrow_back,
              color: websiteNavy,
              size: 23,
            ),
          ),
          Expanded(
            child: Center(
              child: Image.asset(
                'assets/images/drskart_logo.jpg',
                width: 115,
                height: 45,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return const Text(
                    'DrsKart',
                    style: TextStyle(
                      fontSize: 21,
                      color: websiteTeal,
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }
}



// ------------------------------------------------------------
// STATUS CIRCLE
// ------------------------------------------------------------

class _StatusCircle extends StatelessWidget {
  final Widget child;

  const _StatusCircle({
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 74,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFCFF3F4),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}

// ------------------------------------------------------------
// EXPLORE PRODUCTS BUTTON
// ------------------------------------------------------------

class _ExploreProductsButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const _ExploreProductsButton({
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 31,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: websiteTeal,
          side: const BorderSide(
            color: websiteTeal,
            width: 1,
          ),
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: const Text(
          'Explore Products',
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
