import 'package:flutter/material.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class SellerInformationScreen extends StatelessWidget {
  const SellerInformationScreen({super.key});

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
        builder: (_) => const SideMenuScreen(),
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
            // SELLER INFORMATION CONTENT
            // ============================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),

                    // ======================================================
                    // BACK + TITLE
                    // ======================================================

                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.chevron_left,
                            size: 22,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Seller Information',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 4),

                    // ======================================================
                    // SELLER PROFILE CARD
                    // ======================================================

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: websiteLightGrey,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: websiteBorder,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: const BoxDecoration(
                              color: websiteLightTeal,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.storefront_outlined,
                              color: websiteTeal,
                              size: 25,
                            ),
                          ),

                          const SizedBox(width: 10),

                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'MedEquip Solutions',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: websiteNavy,
                                  ),
                                ),

                                SizedBox(height: 4),

                                Row(
                                  children: [
                                    Icon(
                                      Icons.verified,
                                      size: 12,
                                      color: websiteTeal,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      'Verified Seller',
                                      style: TextStyle(
                                        fontSize: 8,
                                        fontWeight: FontWeight.w600,
                                        color: websiteTeal,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ======================================================
                    // SELLER RATING
                    // ======================================================

                    _sectionCard(
                      title: 'Seller Rating',
                      child: Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 22,
                          ),

                          const SizedBox(width: 5),

                          const Text(
                            '4.8',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),

                          const SizedBox(width: 5),

                          const Text(
                            '(126 Reviews)',
                            style: TextStyle(
                              fontSize: 8,
                              color: websiteTextGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ======================================================
                    // SELLER DETAILS
                    // ======================================================

                    _sectionCard(
                      title: 'Seller Details',
                      child: Column(
                        children: [
                          _detailRow(
                            Icons.business_outlined,
                            'Company',
                            'MedEquip Solutions',
                          ),

                          _detailRow(
                            Icons.location_on_outlined,
                            'Location',
                            'Mumbai, Maharashtra',
                          ),

                          _detailRow(
                            Icons.calendar_today_outlined,
                            'Member Since',
                            '2022',
                          ),

                          _detailRow(
                            Icons.inventory_2_outlined,
                            'Listings',
                            '48+ Products',
                          ),

                          _detailRow(
                            Icons.verified_outlined,
                            'Verification',
                            'Verified Seller',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ======================================================
                    // SELLER DESCRIPTION
                    // ======================================================

                    _sectionCard(
                      title: 'About Seller',
                      child: const Text(
                        'MedEquip Solutions is a verified medical equipment seller offering hospital equipment, diagnostic equipment and other healthcare products. Contact the seller for product availability, technical specifications, inspection and delivery details.',
                        style: TextStyle(
                          fontSize: 8,
                          height: 1.5,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ======================================================
                    // SELLER CONTACT
                    // ======================================================

                    _sectionCard(
                      title: 'Contact Seller',
                      child: Column(
                        children: [
                          _contactRow(
                            Icons.phone_outlined,
                            'Phone',
                            '+91 98765 43210',
                          ),

                          _contactRow(
                            Icons.email_outlined,
                            'Email',
                            'sales@medequip.com',
                          ),

                          _contactRow(
                            Icons.location_on_outlined,
                            'Address',
                            'Mumbai, Maharashtra, India',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ======================================================
                    // CONTACT BUTTON
                    // ======================================================

                    SizedBox(
                      width: double.infinity,
                      height: 38,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context)
                              .hideCurrentSnackBar();

                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Seller contact request sent.',
                                style: TextStyle(
                                  fontSize: 11,
                                ),
                              ),
                              backgroundColor: websiteNavy,
                              behavior:
                                  SnackBarBehavior.floating,
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteTeal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Contact Seller',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ============================================================
            // WEBSITE BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // SECTION CARD
  // ================================================================

  Widget _sectionCard({
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          child,
        ],
      ),
    );
  }

  // ================================================================
  // SELLER DETAIL ROW
  // ================================================================

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: websiteTeal,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // CONTACT ROW
  // ================================================================

  Widget _contactRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: const BoxDecoration(
              color: websiteLightTeal,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 15,
              color: websiteTeal,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 7.5,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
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