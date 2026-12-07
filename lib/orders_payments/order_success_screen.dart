import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class OrderSuccessScreen extends StatelessWidget {
  final String paymentMethod;

  const OrderSuccessScreen({
    super.key,
    this.paymentMethod = 'UPI',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // =========================================================
      // WEBSITE HEADER
      // Uses your existing logo/header from website_widgets.dart
      // =========================================================
        appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SideMenuScreen(),
            ),
          );
        },
        onCart: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ShoppingCartScreen(),
    ),
  );
},

       onNotification: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const NotificationsScreen(),
    ),
  );
},
      ),
    ),
  ),
),

      // =========================================================
      // BODY
      // =========================================================
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
          ),
          child: Column(
            children: [
              const SizedBox(height: 60),

              // ===================================================
              // SUCCESS ICON
              // ===================================================
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: websiteLightTeal,
                  border: Border.all(
                    color: websiteTeal.withValues(alpha: 0.18),
                    width: 1,
                  ),
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: websiteTeal,
                  size: 42,
                ),
              ),

              const SizedBox(height: 17),

              // ===================================================
              // SUCCESS TITLE
              // ===================================================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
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
                    'Order Placed Successfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
                ),

              const SizedBox(height: 6),

              const Text(
                'Thank you for shopping with DrsKart.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 24),

              // ===================================================
              // SUCCESS INFORMATION
              // ===================================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: websiteLightTeal,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: websiteTeal.withValues(alpha: 0.15),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: websiteTeal,
                      size: 17,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Your order has been successfully placed. '
                        'You can track your order from My Orders.',
                        style: TextStyle(
                          fontSize: 9,
                          height: 1.4,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ===================================================
              // ORDER DETAILS CARD
              // ===================================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: websiteBorder,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Card heading
                    const Row(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          color: websiteTeal,
                          size: 16,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Order Details',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    const Divider(
                      height: 1,
                      color: websiteBorder,
                    ),

                    const SizedBox(height: 5),

                    // Order ID
                    const _DetailRow(
                      title: 'Order ID',
                      value: 'ORD12567890',
                    ),

                    // Order Date
                    const _DetailRow(
                      title: 'Order Date',
                      value: '16 May 2024, 11:30 AM',
                    ),

                    // Total Amount
                    const _DetailRow(
                      title: 'Total Amount',
                      value: '₹ 1,73,46,000',
                      highlight: true,
                    ),

                    // Payment Method
                    _DetailRow(
                      title: 'Payment Method',
                      value: paymentMethod,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ===================================================
              // VIEW MY ORDERS BUTTON
              // ===================================================
              SizedBox(
                width: double.infinity,
                height: 42,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/orders',
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteTeal,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: const Text(
                    'View My Orders',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ===================================================
              // CONTINUE SHOPPING BUTTON
              // ===================================================
              SizedBox(
                width: double.infinity,
                height: 42,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/home',
                      (route) => false,
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: websiteTeal,
                    side: const BorderSide(
                      color: websiteTeal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: const Text(
                    'Continue Shopping',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      // =========================================================
      // WEBSITE BOTTOM NAVIGATION
      // =========================================================
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ===============================================================
// ORDER DETAIL ROW
// ===============================================================

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const _DetailRow({
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Text(
            value,
            textAlign: TextAlign.right,
            style: TextStyle(
              fontSize: highlight ? 10 : 8,
              fontWeight: FontWeight.w700,
              color: highlight
                  ? websiteTeal
                  : websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}
