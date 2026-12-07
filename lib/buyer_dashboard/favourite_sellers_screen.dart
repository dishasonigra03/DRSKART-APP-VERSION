import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class FavouriteSellersScreen extends StatelessWidget {
  const FavouriteSellersScreen({super.key});

  // ==========================================================
  // HAMBURGER
  // ==========================================================

  // void _openSideMenu(BuildContext context) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (context) => const SideMenuScreen(),
  //     ),
  //   );
  // }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,

      // ======================================================
      // WEBSITE HEADER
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

      // ======================================================
      // BODY
      // ======================================================

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          12,
          13,
          12,
          12,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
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
                  'Favourite Sellers',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 2),

            const Text(
              'Sellers you have saved',
              style: TextStyle(
                fontSize: 10,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 10),

            // ==================================================
            // SELLERS
            // ==================================================

            _seller(
              'MedEquip Solutions',
              '★★★★★  4.8 (245)',
              'Mumbai, Maharashtra',
            ),

            _seller(
              'HealthCare Hub',
              '★★★★☆  4.7 (189)',
              'Delhi, Delhi',
            ),

            _seller(
              'SurgiCare India',
              '★★★★★  4.9 (310)',
              'Bengaluru, Karnataka',
            ),

            _seller(
              'Reliable MedTech',
              '★★★★☆  4.6 (175)',
              'Chennai, Tamil Nadu',
            ),

            const SizedBox(height: 4),

            _button(
              'Explore More Sellers',
            ),
          ],
        ),
      ),

      // ======================================================
      // WEBSITE BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }

  // ==========================================================
  // SELLER CARD
  // ==========================================================

  Widget _seller(
    String name,
    String rating,
    String location,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 8,
      ),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: [
          // ==================================================
          // SELLER IMAGE / INITIAL
          // ==================================================

          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(7),
            ),
            child: Center(
              child: Text(
                name.split(' ').first,
                style: const TextStyle(
                  fontSize: 6,
                  color: websiteTextGrey,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          // ==================================================
          // SELLER DETAILS
          // ==================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: websiteLightTeal,
                    borderRadius:
                        BorderRadius.circular(5),
                  ),
                  child: const Text(
                    'Verified Seller',
                    style: TextStyle(
                      fontSize: 6.5,
                      color: websiteTeal,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  rating,
                  style: const TextStyle(
                    fontSize: 7.5,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  location,
                  style: const TextStyle(
                    fontSize: 7,
                    color:
                        websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),

          // ==================================================
          // CHAT
          // ==================================================

          const Icon(
            Icons.chat_bubble_outline,
            size: 16,
            color: websiteTextGrey,
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // BUTTON
  // ==========================================================

  Widget _button(
    String text,
  ) {
    return Container(
      width: double.infinity,
      height: 36,
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteTeal,
        ),
        borderRadius:
            BorderRadius.circular(7),
      ),
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 8.5,
            color: websiteTeal,
            fontWeight:
                FontWeight.w700,
          ),
        ),
      ),
    );
  }
}