
import 'package:drskart/website/trending_equipment_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

import 'notifications_screen.dart';

class BuyerWatchlistScreen extends StatefulWidget {
  const BuyerWatchlistScreen({super.key});

  @override
  State<BuyerWatchlistScreen> createState() =>
      _BuyerWatchlistScreenState();
}

class _BuyerWatchlistScreenState
    extends State<BuyerWatchlistScreen> {
  // ==========================================================
  // WISHLIST PRODUCTS
  // ==========================================================

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Siemens MAGNETOM Skyra',
      'type': '3T MRI Machine',
      'price': '₹ 1,25,00,000',
      'image': 'assets/images/mri_machine.png',
      'liked': true,
    },
    {
      'name': 'Mindray BeneVision N1',
      'type': 'Patient Monitor',
      'price': '₹ 1,25,000',
      'image': 'assets/images/patient_monitor.png',
      'liked': true,
    },
    {
      'name': 'Dräger Fabius Plus',
      'type': 'Anaesthesia Machine',
      'price': '₹ 12,50,000',
      'image': 'assets/images/anesthesia_ventilator.png',
      'liked': true,
    },
    {
      'name': 'Philips Affiniti 70',
      'type': 'Ultrasound System',
      'price': '₹ 22,00,000',
      'image': 'assets/images/ultrasound.png',
      'liked': true,
    },
  ];

  // ==========================================================
  // TOGGLE WISHLIST
  // ==========================================================

  void _toggleWishlist(int index) {
    setState(() {
      _products[index]['liked'] =
          !(_products[index]['liked'] as bool);
    });

    final bool liked = _products[index]['liked'] as bool;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            liked
                ? 'Added to wishlist'
                : 'Removed from wishlist',
          ),
          duration: const Duration(milliseconds: 1000),
          backgroundColor: websiteNavy,
        ),
      );
  }

  // ==========================================================
  // REMOVE FROM WISHLIST
  // ==========================================================

  Future<void> _removeFromWishlist(int index) async {
    final productName =
        _products[index]['name'] as String;

    final bool? confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: const Text(
            'Remove from Wishlist?',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: Text(
            'Do you want to remove $productName from your wishlist?',
            style: const TextStyle(
              fontSize: 14,
              color: websiteTextGrey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: websiteTextGrey,
                  fontSize: 14,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Remove',
                style: TextStyle(
                  color: websiteTeal,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    setState(() {
      _products.removeAt(index);
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Removed from wishlist'),
          duration: Duration(milliseconds: 1200),
          backgroundColor: websiteNavy,
        ),
      );
  }

  // ==========================================================
  // HAMBURGER
  // ==========================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  // ==========================================================
  // CART
  // ==========================================================

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ==========================================================
  // NOTIFICATIONS
  // ==========================================================

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // TRENDING EQUIPMENT
  // ==========================================================

  void _openTrendingEquipment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TrendingEquipmentScreen(),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,

      // ======================================================
      // SHARED WEBSITE HEADER
      // ======================================================

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'My Wishlist',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 2),

            const Text(
              'Equipment you have saved',
              style: TextStyle(
                fontSize: 12,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 10),

            // ==================================================
            // WISHLIST PRODUCTS
            // ==================================================

            if (_products.isEmpty)
              _emptyWishlist()
            else
              ...List.generate(
                _products.length,
                (index) {
                  final product = _products[index];

                  return _productCard(
                    index: index,
                    name: product['name'] as String,
                    type: product['type'] as String,
                    price: product['price'] as String,
                    imagePath: product['image'] as String,
                    liked: product['liked'] as bool,
                  );
                },
              ),

            const SizedBox(height: 4),

            if (_products.isNotEmpty)
              _outlineButton('View Recommended Products'),
          ],
        ),
      ),

      // ======================================================
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }

  // ==========================================================
  // PRODUCT CARD
  // ==========================================================

  Widget _productCard({
    required int index,
    required String name,
    required String type,
    required String price,
    required String imagePath,
    required bool liked,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: [
          // ==================================================
          // PRODUCT IMAGE - INCREASED SIZE
          // ==================================================

          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius: BorderRadius.circular(7),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              imagePath,
              width: 55,
              height: 55,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return const Center(
                  child: Icon(
                    Icons.medical_services_outlined,
                    size: 24,
                    color: websiteTextGrey,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 8),

          // ==================================================
          // PRODUCT DETAILS
          // ==================================================

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  type,
                  style: const TextStyle(
                    fontSize: 9.5,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          // ==================================================
          // INTERACTIVE HEART
          // ==================================================

          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              _toggleWishlist(index);
            },
            onLongPress: () {
              _removeFromWishlist(index);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: liked
                    ? websiteLightTeal
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                transitionBuilder: (
                  child,
                  animation,
                ) {
                  return ScaleTransition(
                    scale: animation,
                    child: child,
                  );
                },
                child: Icon(
                  liked
                      ? Icons.favorite
                      : Icons.favorite_border,
                  key: ValueKey(liked),
                  size: 21,
                  color: liked
                      ? websiteTeal
                      : websiteTextGrey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // EMPTY WISHLIST
  // ==========================================================

  Widget _emptyWishlist() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 40,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.favorite_border,
            size: 39,
            color: websiteTextGrey,
          ),

          SizedBox(height: 10),

          Text(
            'Your wishlist is empty',
            style: TextStyle(
              fontSize: 13,
              color: websiteNavy,
              fontWeight: FontWeight.w700,
            ),
          ),

          SizedBox(height: 4),

          Text(
            'Save equipment you are interested in.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // OUTLINE BUTTON
  // ==========================================================

  Widget _outlineButton(String text) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _openTrendingEquipment,
      child: Container(
        width: double.infinity,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(
            color: websiteTeal,
          ),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 10.5,
              color: websiteTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
