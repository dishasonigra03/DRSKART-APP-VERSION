import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'invoice_download_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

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
                padding: const EdgeInsets.fromLTRB(
                  10,
                  8,
                  10,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ------------------------------------------------
                    // ORDER TITLE + STATUS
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
                          'Order Details',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),

                        const Spacer(),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE5F6E9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'Delivered',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: Colors.green,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // ------------------------------------------------
                    // ORDER INFORMATION
                    // ------------------------------------------------

                    _InfoCard(
                      children: const [
                        _InfoRow(
                          label: 'Order ID',
                          value: 'ORD12567890',
                        ),

                        _InfoRow(
                          label: 'Order Date',
                          value: '16 May 2024, 11:30 AM',
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    const Text(
                      'Order Status',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 7),

                    // ------------------------------------------------
                    // ORDER TIMELINE
                    // ------------------------------------------------

                    _OrderTimeline(
                      steps: const [
                        _TimelineStep(
                          title: 'Order Confirmed',
                          date: '16 May 2024, 11:35 AM',
                          completed: true,
                        ),

                        _TimelineStep(
                          title: 'Packed',
                          date: '16 May 2024, 04:20 PM',
                          completed: true,
                        ),

                        _TimelineStep(
                          title: 'Shipped',
                          date: '17 May 2024, 10:20 AM',
                          completed: true,
                        ),

                        _TimelineStep(
                          title: 'Out for Delivery',
                          date: '18 May 2024, 08:30 AM',
                          completed: true,
                        ),

                        _TimelineStep(
                          title: 'Delivered',
                          date: '18 May 2024, 02:45 PM',
                          completed: true,
                          isLast: true,
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ------------------------------------------------
                    // ITEMS
                    // ------------------------------------------------

                    const Text(
                      'Items (2)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // ------------------------------------------------
                    // ITEM 1
                    // ------------------------------------------------

                    _OrderItem(
                      productName:
                          'Siemens MAGNETOM Skyra 3T MRI Machine',
                      brand: 'Skyra',
                      price: '₹1,25,00,000',
                      imagePath:
                          'assets/images/somatom_CT_scanner.png',
                      imageColor: const Color(0xFFE6F6F5),
                    ),

                    // ------------------------------------------------
                    // ITEM 2
                    // ------------------------------------------------

                    _OrderItem(
                      productName:
                          'Philips Affiniti 70 Ultrasound System',
                      brand: 'Philips',
                      price: '₹22,00,000',
                      imagePath:
                          'assets/images/ultrasound.png',
                      imageColor: const Color(0xFFE8F6F5),
                    ),

                    const SizedBox(height: 10),

                    // ------------------------------------------------
                    // PRICE DETAILS
                    // ------------------------------------------------

                    const _PriceDetailsCard(),

                    const SizedBox(height: 15),

                    // ------------------------------------------------
                    // DOWNLOAD INVOICE
                    // ------------------------------------------------

                    WebsiteBlueButton(
                      text: 'Download Invoice',
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                const InvoiceDownloadScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 8),

                    // ------------------------------------------------
                    // REQUEST RETURN
                    // ------------------------------------------------

                    OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          '/return-request',
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(
                          double.infinity,
                          43,
                        ),
                        side: const BorderSide(
                          color: websiteNavy,
                        ),
                        foregroundColor: websiteNavy,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      child: const Text(
                        'Request Return',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------------

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ================================================================
// INFO CARD
// ================================================================

class _InfoCard extends StatelessWidget {
  final List<Widget> children;

  const _InfoCard({
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: children,
      ),
    );
  }
}

// ================================================================
// INFO ROW
// ================================================================

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              color: websiteTextGrey,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// TIMELINE STEP
// ================================================================

class _TimelineStep {
  final String title;
  final String date;
  final bool completed;
  final bool isLast;

  const _TimelineStep({
    required this.title,
    required this.date,
    required this.completed,
    this.isLast = false,
  });
}

// ================================================================
// ORDER TIMELINE
// ================================================================

class _OrderTimeline extends StatelessWidget {
  final List<_TimelineStep> steps;

  const _OrderTimeline({
    required this.steps,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final step in steps)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ----------------------------------------------------
              // TIMELINE DOT + LINE
              // ----------------------------------------------------

              SizedBox(
                width: 20,
                child: Column(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: step.completed
                            ? websiteTeal
                            : websiteBorder,
                        shape: BoxShape.circle,
                      ),
                    ),

                    if (!step.isLast)
                      Container(
                        width: 1,
                        height: 29,
                        color: step.completed
                            ? websiteTeal
                            : websiteBorder,
                      ),
                  ],
                ),
              ),

              // ----------------------------------------------------
              // TIMELINE TEXT
              // ----------------------------------------------------

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 8,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        step.title,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: step.completed
                              ? Colors.black87
                              : websiteTextGrey,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        step.date,
                        style: const TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
      ],
    );
  }
}

// ================================================================
// ORDER ITEM
// ================================================================

class _OrderItem extends StatelessWidget {
  final String productName;
  final String brand;
  final String price;
  final String imagePath;
  final Color imageColor;

  const _OrderItem({
    required this.productName,
    required this.brand,
    required this.price,
    required this.imagePath,
    required this.imageColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 6,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // --------------------------------------------------------
          // PRODUCT IMAGE
          // --------------------------------------------------------

          Container(
            width: 42,
            height: 42,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: imageColor,
              borderRadius: BorderRadius.circular(7),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              imagePath,
              width: 42,
              height: 42,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return Container(
                  width: 42,
                  height: 42,
                  color: imageColor,
                  alignment: Alignment.center,
                  child: Text(
                    brand,
                    style: const TextStyle(
                      fontSize: 7,
                      fontWeight: FontWeight.w800,
                      color: websiteTeal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 9),

          // --------------------------------------------------------
          // PRODUCT DETAILS
          // --------------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  productName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Qty: 1',
                  style: TextStyle(
                    fontSize: 7,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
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

// ================================================================
// PRICE DETAILS
// ================================================================

class _PriceDetailsCard extends StatelessWidget {
  const _PriceDetailsCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Price Details',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(height: 6),

          _priceRow(
            'Subtotal (2 items)',
            '₹1,47,00,000',
          ),

          _priceRow(
            'Shipping',
            'FREE',
          ),

          _priceRow(
            'GST (18%)',
            '₹26,46,000',
          ),

          const Divider(height: 12),

          _priceRow(
            'Total Amount',
            '₹1,73,46,000',
            bold: true,
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    String title,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 3,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 8,
              fontWeight:
                  bold ? FontWeight.w700 : FontWeight.normal,
              color: websiteTextGrey,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: TextStyle(
              fontSize: 8,
              fontWeight:
                  bold ? FontWeight.w700 : FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
