import 'package:flutter/material.dart';

import '../../website/website_widgets.dart';

class EmptyOrdersScreen extends StatelessWidget {
  final VoidCallback? onExploreProducts;
  final VoidCallback? onBack;

  const EmptyOrdersScreen({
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
            _OrdersHeader(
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
                          Icons.receipt_long_outlined,
                          color: websiteTeal,
                          size: 31,
                        ),
                      ),

                      const SizedBox(height: 18),

                      const Text(
                        'No orders yet',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: websiteNavy,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 7),

                      const Text(
                        "You haven't placed any orders yet. "
                        "Start shopping now!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: websiteTextGrey,
                          fontSize: 9,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 18),

                      _OrdersExploreButton(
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

class _OrdersHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const _OrdersHeader({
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

class _OrdersExploreButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const _OrdersExploreButton({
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
