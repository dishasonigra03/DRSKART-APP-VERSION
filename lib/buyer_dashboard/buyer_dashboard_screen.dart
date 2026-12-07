
import 'package:drskart/buyer_dashboard/buyer_watchlist_screen.dart';
import 'package:drskart/buyer_dashboard/my_orders_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

// Buyer Dashboard Screens
import 'recently_viewed_screen.dart';
import 'my_rfq_requests_screen.dart';
import 'product_alerts_screen.dart';
import 'notifications_screen.dart';

class BuyerDashboardScreen extends StatefulWidget {
  const BuyerDashboardScreen({super.key});

  @override
  State<BuyerDashboardScreen> createState() =>
      _BuyerDashboardScreenState();
}

class _BuyerDashboardScreenState extends State<BuyerDashboardScreen> {
  // ============================================================
  // HAMBURGER
  // ============================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  // ============================================================
  // CART
  // ============================================================

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ============================================================
  // NOTIFICATIONS
  // ============================================================

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // RECENTLY VIEWED
  // ============================================================

  void _openRecentlyViewed() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RecentlyViewedScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,

      // ==========================================================
      // WEBSITE HEADER
      // ==========================================================

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),
          ),
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 13, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ====================================================
            // GREETING
            // ====================================================

            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(width: 8),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, User 👋',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Welcome back!',
                      style: TextStyle(
                        fontSize: 13,
                        color: websiteTextGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 7),
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: websiteLightTeal,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Buyer',
                      style: TextStyle(
                        fontSize: 11,
                        color: websiteTeal,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 11),

            // ====================================================
            // BUYER DASHBOARD BANNER
            // ====================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: websiteTeal,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Buyer Dashboard',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Here's what's happening with your account.",
                    style: TextStyle(
                      color: websiteLightTeal,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 11),

            // ====================================================
            // STAT CARDS
            // ====================================================

            GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 7,
              mainAxisSpacing: 7,
              childAspectRatio: 2.8,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                // ==================================================
                // WISHLIST
                // ==================================================

                _StatCard(
                  number: '12',
                  label: 'Wishlist Items',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const BuyerWatchlistScreen(),
                      ),
                    );
                  },
                ),

                // ==================================================
                // RFQ
                // ==================================================

                _StatCard(
                  number: '8',
                  label: 'RFQ Requests',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const MyRfqRequestsScreen(),
                      ),
                    );
                  },
                ),

                // ==================================================
                // ORDERS
                // ==================================================

                _StatCard(
                  number: '4',
                  label: 'Orders',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyOrdersScreen(),
                      ),
                    );
                  },
                ),

                // ==================================================
                // PRICE ALERTS
                // ==================================================

                _StatCard(
                  number: '3',
                  label: 'Product Alerts',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const ProductAlertsScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 13),

            // ====================================================
            // RECENT ACTIVITY HEADER
            // ====================================================

            Row(
              children: [
                const Text(
                  'Recent Activity',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const Spacer(),

                // ==================================================
                // VIEW ALL
                // ==================================================

                GestureDetector(
                  onTap: _openRecentlyViewed,
                  child: const Text(
                    'View All',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: websiteTeal,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 7),

            // ====================================================
            // RECENTLY VIEWED
            // ====================================================

            _ActivityCard(
              title: 'Viewed Siemens SOMATOM go. CT Scanner',
              time: 'Today, 10:30 AM',
              onTap: _openRecentlyViewed,
            ),

            // ====================================================
            // ORDER CONFIRMED
            // ====================================================

            const _ActivityCard(
              title: 'Order Confirmed',
              time: 'Yesterday, 04:15 PM',
            ),

            // ====================================================
            // RFQ SUBMITTED
            // ====================================================

            _ActivityCard(
              title: 'RFQ Submitted',
              time: 'Yesterday, 12:30 PM',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const MyRfqRequestsScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // ==========================================================
      // WEBSITE BOTTOM NAVIGATION
      // ==========================================================

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }
}

// ================================================================
// STAT CARD
// ================================================================

class _StatCard extends StatelessWidget {
  final String number;
  final String label;
  final VoidCallback? onTap;

  const _StatCard({
    required this.number,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              number,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                color: websiteTextGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// ACTIVITY CARD
// ================================================================

class _ActivityCard extends StatelessWidget {
  final String title;
  final String time;
  final VoidCallback? onTap;

  const _ActivityCard({
    required this.title,
    required this.time,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 7),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            // ==================================================
            // ACTIVITY ICON
            // ==================================================

            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(
                Icons.notifications_none,
                size: 16,
                color: websiteTeal,
              ),
            ),

            const SizedBox(width: 8),

            // ==================================================
            // ACTIVITY DETAILS
            // ==================================================

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    time,
                    style: const TextStyle(
                      fontSize: 9,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
