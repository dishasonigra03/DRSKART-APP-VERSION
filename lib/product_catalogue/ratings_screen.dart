import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'reviews_screen.dart';

class RatingsScreen extends StatelessWidget {
  const RatingsScreen({super.key});

  // ============================================================
  // OPEN REVIEWS SCREEN
  // ============================================================

  void _openReviews(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const ReviewsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ============================================================
            // COMMON WEBSITE HEADER
            // ============================================================

            WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },
            ),

            // ============================================================
            // CONTENT
            // ============================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  10,
                  8,
                  10,
                  12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Ratings & Overview',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // OVERALL RATING + BREAKDOWN
                    // ==================================================

                    Row(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        // LEFT RATING
                        SizedBox(
                          width: 95,
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '4.8',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w700,
                                  color: websiteNavy,
                                ),
                              ),

                              const SizedBox(height: 1),

                              Row(
                                children: List.generate(
                                  5,
                                  (index) => const Icon(
                                    Icons.star,
                                    size: 11,
                                    color: Color(0xFFFFB000),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 3),

                              // ==================================================
                              // REVIEWS NAVIGATION
                              // ==================================================

                              GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  _openReviews(context);
                                },
                                child: const Text(
                                  'Based on 245 reviews',
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: websiteTextGrey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // ==================================================
                        // RIGHT RATING BREAKDOWN
                        // ==================================================

                        Expanded(
                          child: Column(
                            children: const [
                              _RatingBar(
                                number: '5',
                                percentage: 0.82,
                                count: '198',
                              ),
                              _RatingBar(
                                number: '4',
                                percentage: 0.18,
                                count: '32',
                              ),
                              _RatingBar(
                                number: '3',
                                percentage: 0.05,
                                count: '10',
                              ),
                              _RatingBar(
                                number: '2',
                                percentage: 0.02,
                                count: '3',
                              ),
                              _RatingBar(
                                number: '1',
                                percentage: 0.01,
                                count: '2',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 27),

                    // ==================================================
                    // RATINGS ON
                    // ==================================================

                    const Text(
                      'Ratings on',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 7),

                    const _CategoryRating(
                      title: 'Product Quality',
                      value: '4.8',
                      percentage: 0.95,
                    ),

                    const _CategoryRating(
                      title: 'Seller Communication',
                      value: '4.9',
                      percentage: 0.98,
                    ),

                    const _CategoryRating(
                      title: 'Delivery & Installation',
                      value: '4.7',
                      percentage: 0.93,
                    ),

                    const _CategoryRating(
                      title: 'Value for Money',
                      value: '4.6',
                      percentage: 0.91,
                    ),
                  ],
                ),
              ),
            ),

            // ============================================================
            // ACTION BUTTONS
            // ============================================================

            const _ActionButtons(),

            // ============================================================
            // COMMON WEBSITE BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// RATING BAR
// ======================================================================

class _RatingBar extends StatelessWidget {
  final String number;
  final double percentage;
  final String count;

  const _RatingBar({
    required this.number,
    required this.percentage,
    required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 13,
      child: Row(
        children: [
          SizedBox(
            width: 12,
            child: Text(
              number,
              style: const TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),
          ),

          Expanded(
            child: Container(
              height: 5,
              decoration: BoxDecoration(
                color: websiteTextGrey.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage,
                child: Container(
                  decoration: BoxDecoration(
                    color: websiteTeal,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),

          SizedBox(
            width: 22,
            child: Text(
              count,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 6.5,
                color: websiteTextGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// CATEGORY RATING
// ======================================================================

class _CategoryRating extends StatelessWidget {
  final String title;
  final String value;
  final double percentage;

  const _CategoryRating({
    required this.title,
    required this.value,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 98,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),
          ),

          Expanded(
            child: Container(
              height: 5,
              decoration: BoxDecoration(
                color: websiteTextGrey.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(4),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: percentage,
                child: Container(
                  decoration: BoxDecoration(
                    color: websiteTeal,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          SizedBox(
            width: 18,
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 7,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// ACTION BUTTONS
// ======================================================================

class _ActionButtons extends StatelessWidget {
  const _ActionButtons();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        10,
        6,
        10,
        7,
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 30,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(
                  Icons.phone,
                  size: 11,
                  color: websiteTeal,
                ),
                label: const Text(
                  'Call Seller',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                    color: websiteTeal,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color: websiteTeal,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            ),
          ),

          const SizedBox(width: 5),

          Expanded(
            child: SizedBox(
              height: 30,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: websiteTeal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: EdgeInsets.zero,
                ),
                child: const Text(
                  'Request Quote',
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
