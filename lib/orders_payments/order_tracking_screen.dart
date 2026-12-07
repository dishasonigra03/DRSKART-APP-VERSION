import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class OrderTrackingScreen extends StatelessWidget {
  const OrderTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            PreferredSize(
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
          ),
        ),
      ),

            // --------------------------------------------------------
            // CONTENT
            // --------------------------------------------------------

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  13,
                  11,
                  13,
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ------------------------------------------------
                    // PAGE TITLE
                    // ------------------------------------------------

                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Order Tracking',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 8),

                    // ------------------------------------------------
                    // ORDER DETAILS CARD
                    // ------------------------------------------------

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 13,
                        vertical: 13,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFE7E7E7),
                          width: 1,
                        ),
                      ),
                      child: const Column(
                        children: [
                          _OrderInfoRow(
                            title: 'Order ID',
                            value: 'ORD12567890',
                          ),
                          SizedBox(height: 10),
                          _OrderInfoRow(
                            title: 'Placed on',
                            value: '16 May 2024, 11:30 AM',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ------------------------------------------------
                    // TRACKING STATUS
                    // ------------------------------------------------

                    const Text(
                      'Tracking Status',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 5),

                    const _TrackingTimeline(),

                    const SizedBox(height: 10),

                    // ------------------------------------------------
                    // DELIVERY ADDRESS
                    // ------------------------------------------------

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(
                        13,
                        13,
                        13,
                        12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFE7E7E7),
                          width: 1,
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Delivery Address',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 9),

                          Text(
                            'User',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              height: 1.45,
                            ),
                          ),

                          Text(
                            'C-108, Sector 15, Vashi,',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              height: 1.45,
                            ),
                          ),

                          Text(
                            'Navi Mumbai, Maharashtra - 400703',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              height: 1.45,
                            ),
                          ),

                          Text(
                            'Phone: +91 98765 43210',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --------------------------------------------------------
            // EXISTING WEBSITE BOTTOM NAVIGATION
            // --------------------------------------------------------

            const WebsiteBottomNavigation(
              selectedIndex: 3,
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// ORDER INFORMATION ROW
// ================================================================

class _OrderInfoRow extends StatelessWidget {
  final String title;
  final String value;

  const _OrderInfoRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF777777),
              fontSize: 10,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ================================================================
// TRACKING TIMELINE
// ================================================================

class _TrackingTimeline extends StatelessWidget {
  const _TrackingTimeline();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        _TrackingStep(
          title: 'Order Confirmed',
          date: '16 May 2024, 11:35 AM',
          completed: true,
          isLast: false,
        ),
        _TrackingStep(
          title: 'Packed',
          date: '16 May 2024, 04:20 PM',
          completed: true,
          isLast: false,
        ),
        _TrackingStep(
          title: 'Shipped',
          date: '17 May 2024, 10:00 AM',
          completed: true,
          isLast: false,
        ),
        _TrackingStep(
          title: 'Out for Delivery',
          date: '18 May 2024, 08:30 AM',
          completed: true,
          isLast: false,
        ),
        _TrackingStep(
          title: 'Delivered',
          date: 'Expected by 18 May 2024',
          completed: false,
          isLast: true,
        ),
      ],
    );
  }
}

// ================================================================
// TRACKING STEP
// ================================================================

class _TrackingStep extends StatelessWidget {
  final String title;
  final String date;
  final bool completed;
  final bool isLast;

  const _TrackingStep({
    required this.title,
    required this.date,
    required this.completed,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 43,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --------------------------------------------------------
          // TIMELINE DOT + CONNECTING LINE
          // --------------------------------------------------------

          SizedBox(
            width: 25,
            height: 43,
            child: Stack(
              children: [
                // --------------------------------------------------
                // CONNECTING LINE
                // --------------------------------------------------
                //
                // The line is deliberately given an explicit
                // position, width and height so it remains visible.
                //

                if (!isLast)
                  Positioned(
                    left: 11,
                    top: 13,
                    child: Container(
                      width: 2,
                      height: 30,
                      color: websiteTeal,
                    ),
                  ),

                // --------------------------------------------------
                // TIMELINE DOT
                // --------------------------------------------------

                Positioned(
                  left: 5,
                  top: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: completed
                          ? websiteTeal
                          : Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: completed
                            ? websiteTeal
                            : const Color(0xFFB9B9B9),
                        width: completed ? 1 : 2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 1),

          // --------------------------------------------------------
          // STATUS TEXT
          // --------------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 9,
                    fontWeight: completed
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 1),

                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFFA0A0A0),
                    fontSize: 8,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
