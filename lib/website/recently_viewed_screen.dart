import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../product_catalogue/product_details_screen.dart';
import 'website_widgets.dart';
import 'recently_viewed_data.dart';

class RecentlyViewedScreen extends StatefulWidget {
  const RecentlyViewedScreen({
    super.key,
  });

  @override
  State<RecentlyViewedScreen> createState() =>
      _RecentlyViewedScreenState();
}

class _RecentlyViewedScreenState
    extends State<RecentlyViewedScreen> {
  // ======================================================
  // WISHLIST
  // ======================================================

  final Set<String> _wishlist = <String>{};

  void _toggleWishlist(String productName) {
    setState(() {
      if (_wishlist.contains(productName)) {
        _wishlist.remove(productName);
      } else {
        _wishlist.add(productName);
      }
    });
  }

  // ======================================================
  // HAMBURGER / SIDE MENU
  // ======================================================

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  // ======================================================
  // CART
  // ======================================================

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  // ======================================================
  // NOTIFICATION
  // ======================================================

  void _openNotification(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ======================================================
  // OPEN PRODUCT DETAILS
  // ======================================================

  void _openProductDetails(
    BuildContext context,
    Map<String, String> product,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          productName: product['name'] ?? '',
          category: product['category'] ?? '',
          location: product['location'] ?? '',
          price: product['price'] ?? '',
          image: product['image'] ?? '',
          shortName: product['shortName'] ??
              product['name'] ??
              '',
          galleryImages: [
            if ((product['image'] ?? '').isNotEmpty)
              product['image']!,
          ],
          product: product,
        ),
      ),
    );
  }

  // ======================================================
  // BUILD
  // ======================================================

  @override
  Widget build(BuildContext context) {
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
                _openSideMenu(context);
              },
              onCart: () {
                _openCart(context);
              },
              onNotification: () {
                _openNotification(context);
              },
            ),
          ),
        ),
      ),

      // ======================================================
      // BODY
      // ======================================================

      body: ValueListenableBuilder<
          List<Map<String, String>>>(
        valueListenable:
            RecentlyViewedData.instance.products,
        builder: (
          context,
          products,
          child,
        ) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==============================================
              // TITLE
              // ==============================================

              Padding(
                padding: const EdgeInsets.fromLTRB(
                  12,
                  14,
                  12,
                  5,
                ),
                child: Row(
                  children: [
                    // BACK BUTTON
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(width: 10),

                    // PAGE TITLE
                    const Text(
                      'Recently Viewed',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),

                    const Spacer(),

                    // CLEAR ALL
                    if (products.isNotEmpty)
                      TextButton(
                        onPressed: () {
                          RecentlyViewedData.instance
                              .clearAll();
                        },
                        child: const Text(
                          'Clear All',
                          style: TextStyle(
                            fontSize: 11,
                            color: websiteTeal,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // ==============================================
              // SUBTITLE
              // ==============================================

              const Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                child: Text(
                  'Products you recently viewed',
                  style: TextStyle(
                    fontSize: 11,
                    color: websiteTextGrey,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // ==============================================
              // EMPTY STATE
              // ==============================================

              if (products.isEmpty)
                const Expanded(
                  child: Center(
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.history,
                          size: 55,
                          color: websiteBorder,
                        ),

                        SizedBox(height: 12),

                        Text(
                          'No Recently Viewed Products',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: websiteNavy,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          'Products you view will appear here.',
                          style: TextStyle(
                            fontSize: 11,
                            color: websiteTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // ==============================================
              // INTERACTIVE PRODUCT LIST
              // ==============================================

              if (products.isNotEmpty)
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 15,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      final product = products[index];
                      final String productName =
                          product['name'] ?? '';

                      final bool isWishlisted =
                          _wishlist.contains(productName);

                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 2,
                        ),
                        child: WebsiteListProduct(
                          name: productName,
                          category:
                              product['category'] ?? '',
                          price: product['price'] ?? '',
                          image: product['image'] ?? '',
                          tag: 'Recently Viewed',

                          // INTERACTIVE HEART
                          isWishlisted: isWishlisted,
                          onWishlistTap: () {
                            _toggleWishlist(productName);
                          },

                          // OPEN PRODUCT DETAILS
                          onTap: () {
                            _openProductDetails(
                              context,
                              product,
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),

      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }
}
