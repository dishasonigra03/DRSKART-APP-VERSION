import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/seller_portal/add_new_product_screen.dart';
import 'package:drskart/seller_portal/seller_profile_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/buyer_dashboard/notifications_screen.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  // ==========================================================
  // HAMBURGER → SIDE MENU
  // ==========================================================

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ==========================================================
  // CART → SHOPPING CART SCREEN
  // ==========================================================

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ==========================================================
  // NOTIFICATIONS → NOTIFICATIONS SCREEN
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // SELLER PROFILE
  // ==========================================================

  void _openSellerProfile(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SellerProfileScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // WEBSITE HEADER
      // ========================================================

      appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: () {
          _openSideMenu(context);
        },
        onCart: () {
          _openCart(context);
        },
        onNotification: () {
          _openNotifications(context);
        },
      ),
    ),
  ),
),

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // ==================================================
              // WELCOME BACK
              // ==================================================

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Welcome back,',
                  style: TextStyle(
                    fontSize: 10,
                    color: websiteTextGrey,
                  ),
                ),
              ),

              const SizedBox(height: 3),

              // ==================================================
              // SELLER NAME + PROFILE ARROW
              // ==================================================

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: InkWell(
                  onTap: () {
                    _openSellerProfile(context);
                  },
                  borderRadius: BorderRadius.circular(6),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Row(
                          children: [
                            Text(
                              'MedEquip Solutions',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: websiteNavy,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.verified,
                              color: websiteTeal,
                              size: 14,
                            ),
                          ],
                        ),
                      ),

                      // >
                      const Icon(
                        Icons.chevron_right,
                        color: websiteNavy,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Seller ID: SLR12345',
                  style: TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // ==================================================
              // OVERVIEW
              // ==================================================

              Container(
                margin: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: websiteTeal,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Today's Overview",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        _stat('12', 'Active Listings'),
                        _stat('8', 'Enquiries'),
                        _stat('3', 'Orders'),
                        _stat('₹2.45L', 'Total Sales'),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ==================================================
              // RECENT ACTIVITY HEADER
              // ==================================================

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Text(
                      'Recent Activity',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: websiteNavy,
                      ),
                    ),
                    Spacer(),
                    Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: websiteTeal,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 4),

              // ==================================================
              // ACTIVITY 1
              // ==================================================

              _activity(
                icon: Icons.mail_outline,
                color: websiteTeal,
                title:
                    'New enquiry for Siemens MRI Machine',
                time: '10 May, 10:30 AM',
              ),

              // ==================================================
              // ACTIVITY 2
              // ==================================================

              _activity(
                icon: Icons.check_circle,
                color: Colors.green,
                title:
                    'Order Confirmed - Philips Ultrasound System',
                time: '10 May, 09:15 AM',
              ),

              // ==================================================
              // ACTIVITY 3
              // ==================================================

              _activity(
                icon: Icons.payments_outlined,
                color: Colors.orange,
                title:
                    'Payment Received - Order #ORD12345',
                time: '09 May, 04:20 PM',
              ),

              const SizedBox(height: 10),

              // ==================================================
              // ADD NEW PRODUCT
              // ==================================================

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: WebsiteBlueButton(
                  text: '+ Add New Product',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AddNewProductScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: _SellerNavigation(
        selectedIndex: 0,
        onTap: (index) {
          _navigate(context, index);
        },
      ),
    );
  }

  // ============================================================
  // STAT ITEM
  // ============================================================

  Widget _stat(String value, String title) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 7,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ACTIVITY ITEM
  // ============================================================

  Widget _activity({
    required IconData icon,
    required Color color,
    required String title,
    required String time,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: websiteBorder,
            width: .7,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 29,
            height: 29,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .10),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 14,
              color: color,
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  time,
                  style: const TextStyle(
                    fontSize: 7,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  void _navigate(
    BuildContext context,
    int index,
  ) {
    switch (index) {
      case 0:
        break;

      case 1:
        Navigator.pushNamed(
          context,
          '/seller/products',
        );
        break;

      case 2:
        break;

      case 3:
        break;

      case 4:
        _openSellerProfile(context);
        break;
    }
  }
}

// ================================================================
// SELLER NAVIGATION
// ================================================================

class _SellerNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const _SellerNavigation({
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: websiteTeal,
      unselectedItemColor: Colors.grey,
      selectedFontSize: 7,
      unselectedFontSize: 7,
      elevation: 5,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(
            Icons.home_outlined,
            size: 18,
          ),
          activeIcon: Icon(
            Icons.home,
            size: 18,
          ),
          label: 'Dashboard',
        ),

        BottomNavigationBarItem(
          icon: Icon(
            Icons.grid_view_outlined,
            size: 18,
          ),
          activeIcon: Icon(
            Icons.grid_view,
            size: 18,
          ),
          label: 'Products',
        ),

        BottomNavigationBarItem(
          icon: Icon(
            Icons.description_outlined,
            size: 18,
          ),
          activeIcon: Icon(
            Icons.description,
            size: 18,
          ),
          label: 'Orders',
        ),

        BottomNavigationBarItem(
          icon: Icon(
            Icons.chat_bubble_outline,
            size: 18,
          ),
          activeIcon: Icon(
            Icons.chat_bubble,
            size: 18,
          ),
          label: 'Enquiries',
        ),

        BottomNavigationBarItem(
          icon: Icon(
            Icons.more_horiz,
            size: 18,
          ),
          activeIcon: Icon(
            Icons.more_horiz,
            size: 18,
          ),
          label: 'More',
        ),
      ],
    );
  }
}