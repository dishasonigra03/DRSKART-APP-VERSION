import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class TopSellersScreen extends StatelessWidget {
  const TopSellersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sellers = [
      ['M', 'MedEquip Solutions', '4.8', 'Mumbai', '245+ Listings'],
      ['H', 'HealthTech Systems', '4.7', 'Delhi', '310+ Listings'],
      ['S', 'SurgiCare India', '4.6', 'Bengaluru', '180+ Listings'],
      ['R', 'Reliable Medicals', '4.5', 'Kolkata', '210+ Listings'],
    ];

    void openSellerStore(List<String> seller) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SellerStoreScreen(seller: seller),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.white,

      // ======================================================
      // HEADER
      // ======================================================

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
                    builder: (context) =>
                        const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: Column(
        children: [
          // TITLE
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 12, 0),
            child: SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Top Sellers',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // SUBTITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Verified & trusted sellers across India',
                style: TextStyle(
                  fontSize: 11,
                  color: websiteTextGrey,
                ),
              ),
            ),
          ),

          const SizedBox(height: 8),

          // ====================================================
          // SELLER LIST
          // ====================================================

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: sellers.length,
              itemBuilder: (context, index) {
                final seller = sellers[index];

                return Material(
                  color: Colors.white,
                  child: InkWell(
                    onTap: () => openSellerStore(seller),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: websiteBorder,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          // SELLER AVATAR
                          CircleAvatar(
                            radius: 19,
                            backgroundColor: websiteLightTeal,
                            child: Text(
                              seller[0],
                              style: const TextStyle(
                                fontSize: 16,
                                color: websiteTeal,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),

                          const SizedBox(width: 10),

                          // SELLER INFORMATION
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  seller[1],
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: websiteNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '★★★★★ ${seller[2]} • ${seller[3]}',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Colors.orange,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  seller[4],
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: websiteTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 4),

                          // LARGER VIEW STORE BUTTON
                          OutlinedButton(
                            onPressed: () => openSellerStore(seller),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: websiteTeal,
                              side: const BorderSide(
                                color: websiteTeal,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 9,
                              ),
                              minimumSize: const Size(100, 40),
                              tapTargetSize:
                                  MaterialTapTargetSize.padded,
                            ),
                            child: const Text(
                              'View Store',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: websiteTeal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}

// ==========================================================
// SELLER STORE SCREEN
// ==========================================================

class SellerStoreScreen extends StatelessWidget {
  final List<String> seller;

  const SellerStoreScreen({
    super.key,
    required this.seller,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: websiteNavy,
          ),
        ),
        title: Text(
          seller[1],
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: websiteNavy,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // SELLER PROFILE
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: websiteBorder),
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: websiteLightTeal,
                  child: Text(
                    seller[0],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: websiteTeal,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  seller[1],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 6),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.verified,
                      color: websiteTeal,
                      size: 18,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'Verified Seller',
                      style: TextStyle(
                        fontSize: 11,
                        color: websiteTeal,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Text(
                  '★★★★★ ${seller[2]}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.orange,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 18,
                      color: websiteTextGrey,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      seller[3],
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteTextGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // SELLER STATISTICS
          Row(
            children: [
              Expanded(
                child: _sellerInfoCard(
                  icon: Icons.inventory_2_outlined,
                  title: seller[4],
                  subtitle: 'Product Listings',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _sellerInfoCard(
                  icon: Icons.star_outline,
                  title: seller[2],
                  subtitle: 'Seller Rating',
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          const Text(
            'About Seller',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: websiteBorder),
            ),
            child: Text(
              '${seller[1]} is a medical equipment seller based in '
              '${seller[3]}. Browse the seller’s listings on DrsKart '
              'to explore available medical equipment.',
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
                color: websiteTextGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SELLER INFORMATION CARD
  // ==========================================================

  Widget _sellerInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: websiteBorder),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 25,
            color: websiteTeal,
          ),

          const SizedBox(height: 8),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 9,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }
}