import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/side_menu_screen.dart';
import '../website/website_widgets.dart';

class CompareProductsScreen extends StatelessWidget {
  const CompareProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ============================================================
            // EXISTING WEBSITE HEADER
            // ============================================================

            WebsiteHeader(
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

            // ============================================================
            // MAIN CONTENT
            // ============================================================

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(10, 8, 10, 2),
                      child: Row(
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
                            'Compare Products',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: Text(
                        'Compare up to 3 products',
                        style: TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // PRODUCT HEADERS
                    // ==================================================

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _ProductHeader(
                              name: 'Skyra',
                              title:
                                  'Siemens MAGNETOM Skyra 3T MRI Machine',
                              price: '₹ 1,25,00,000',
                            ),
                          ),

                          const SizedBox(width: 5),

                          Expanded(
                            child: _ProductHeader(
                              name: 'GE',
                              title:
                                  'GE Optima MR450w 1.5T MRI Machine',
                              price: '₹ 85,00,000',
                            ),
                          ),

                          const SizedBox(width: 5),

                          Expanded(
                            child: _ProductHeader(
                              name: 'Philips',
                              title:
                                  'Philips Ingenia 1.5T MRI Machine',
                              price: '₹ 78,00,000',
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // COMPARISON DETAILS
                    // ==================================================

                    _ComparisonRow(
                      label: 'Magnet Type',
                      values: [
                        'Superconducting',
                        'Permanent',
                        'Superconducting',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Magnet Strength',
                      values: [
                        '3 Tesla',
                        '1.5 Tesla',
                        '1.5 Tesla',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Bore Size',
                      values: [
                        '70 cm',
                        '60 cm',
                        '60 cm',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Gradient',
                      values: [
                        '45 mT/m',
                        '33 mT/m',
                        '33 mT/m',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'RF System',
                      values: [
                        'Tim (32 Channel)',
                        '16 Channel',
                        '16 Channel',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Patient Table',
                      values: [
                        'Motorized',
                        'Manual',
                        'Motorized',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Availability',
                      values: [
                        'In Stock',
                        'Limited Stock',
                        'In Stock',
                      ],
                    ),

                    _ComparisonRow(
                      label: 'Location',
                      values: [
                        'Mumbai',
                        'Delhi',
                        'Bengaluru',
                      ],
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // ADD MORE PRODUCTS
                    // ==================================================

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 30,
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: websiteTeal,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            '+ Add More Products',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w600,
                              color: websiteTeal,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),
                  ],
                ),
              ),
            ),

            // ============================================================
            // EXISTING WEBSITE BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// PRODUCT HEADER
// ======================================================================

class _ProductHeader extends StatelessWidget {
  final String name;
  final String title;
  final String price;

  const _ProductHeader({
    required this.name,
    required this.title,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Icon(
              Icons.close,
              size: 11,
              color: websiteTextGrey,
            ),
          ),

          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: websiteTeal.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: websiteTeal,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 6.5,
              fontWeight: FontWeight.w600,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            price,
            style: const TextStyle(
              fontSize: 7,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================================
// COMPARISON ROW
// ======================================================================

class _ComparisonRow extends StatelessWidget {
  final String label;
  final List<String> values;

  const _ComparisonRow({
    required this.label,
    required this.values,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.symmetric(vertical: 5),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: websiteTextGrey.withValues(alpha: 0.15),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 82,
            child: Row(
              children: [
                const Icon(
                  Icons.circle_outlined,
                  size: 7,
                  color: websiteTextGrey,
                ),

                const SizedBox(width: 4),

                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontSize: 6.5,
                      color: websiteTextGrey,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Text(
              values[0],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 6.5,
                color: websiteNavy,
              ),
            ),
          ),

          Expanded(
            child: Text(
              values[1],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 6.5,
                color: websiteNavy,
              ),
            ),
          ),

          Expanded(
            child: Text(
              values[2],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 6.5,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}