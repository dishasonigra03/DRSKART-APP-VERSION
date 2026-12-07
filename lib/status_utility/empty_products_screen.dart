import 'package:flutter/material.dart';

import '../../website/website_widgets.dart';

class EmptyProductsScreen extends StatelessWidget {
  final VoidCallback? onExploreProducts;
  final VoidCallback? onBack;

  const EmptyProductsScreen({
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
            _EmptyProductsHeader(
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
                      Container(
                        width: 74,
                        height: 74,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFCFF3F4),
                        ),
                        child: const Icon(
                          Icons.crop_square,
                          color: websiteTeal,
                          size: 35,
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'No products available',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: websiteNavy,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 7),

                      const Text(
                        'There are no products listed at the moment. '
                        'Please check back later!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: websiteTextGrey,
                          fontSize: 9,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 18),

                      _EmptyProductsButton(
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

class _EmptyProductsHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const _EmptyProductsHeader({
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 12,
            child: IconButton(
              onPressed: onBack ??
                  () {
                    Navigator.maybePop(context);
                  },
              icon: const Icon(
                Icons.arrow_back,
                color: websiteNavy,
                size: 25,
              ),
            ),
          ),

          Image.asset(
            'assets/images/drskart_logo.jpg',
            width: 120,
            fit: BoxFit.contain,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return const Text(
                'DrsKart',
                style: TextStyle(
                  color: websiteTeal,
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _EmptyProductsButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const _EmptyProductsButton({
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
