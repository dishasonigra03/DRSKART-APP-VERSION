import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';
class SimilarEquipmentScreen extends StatelessWidget {
  const SimilarEquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ============================================================
            // WEBSITE HEADER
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
            // CONTENT
            // ============================================================

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.fromLTRB(
                        10,
                        8,
                        10,
                        2,
                      ),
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
                            'Similar Equipment',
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
                        'You may also like',
                        style: TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 7),

                    // ==================================================
                    // SIMILAR PRODUCTS
                    // ==================================================

                    _EquipmentItem(
                      imageText: 'Avanto',
                      title:
                          'Siemens MAGNETOM Avanto 1.5T MRI Machine',
                      location: 'Mumbai',
                      price: '₹ 85,00,000',
                    ),

                    _EquipmentItem(
                      imageText: 'GE Signa',
                      title:
                          'GE Signa Creator 1.5T MRI Machine',
                      location: 'Delhi',
                      price: '₹ 75,00,000',
                    ),

                    _EquipmentItem(
                      imageText: 'Philips',
                      title:
                          'Philips Ingenia 1.5T MRI Machine',
                      location: 'Bengaluru',
                      price: '₹ 78,00,000',
                    ),

                    _EquipmentItem(
                      imageText: 'Hitachi',
                      title:
                          'Hitachi Airis Elite 0.3T MRI Machine',
                      location: 'Hyderabad',
                      price: '₹ 45,00,000',
                    ),

                    const SizedBox(height: 8),

                    // ==================================================
                    // VIEW MORE BUTTON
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
                              borderRadius:
                                  BorderRadius.circular(6),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Text(
                            'View More Similar Equipment',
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
            // WEBSITE BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// EQUIPMENT ITEM
// ======================================================================

class _EquipmentItem extends StatelessWidget {
  final String imageText;
  final String title;
  final String location;
  final String price;

  const _EquipmentItem({
    required this.imageText,
    required this.title,
    required this.location,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 73,
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: websiteTextGrey.withValues(alpha: 0.18),
          ),
        ),
      ),
      child: Row(
        children: [
          // ============================================================
          // PRODUCT IMAGE / PLACEHOLDER
          // ============================================================

          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: websiteTextGrey.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(7),
            ),
            alignment: Alignment.center,
            child: Text(
              imageText,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w600,
                color: websiteTeal,
              ),
            ),
          ),

          const SizedBox(width: 8),

          // ============================================================
          // PRODUCT DETAILS
          // ============================================================

          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  location,
                  style: const TextStyle(
                    fontSize: 6.5,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
          ),

          // ============================================================
          // WISHLIST
          // ============================================================

          Padding(
            padding: const EdgeInsets.only(
              right: 2,
            ),
            child: Icon(
              Icons.favorite_border,
              size: 17,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }
}