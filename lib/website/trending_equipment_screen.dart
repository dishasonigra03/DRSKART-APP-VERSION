import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../product_catalogue/product_details_screen.dart';
import '../services/equipment_service.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class TrendingEquipmentScreen extends StatefulWidget {
  const TrendingEquipmentScreen({super.key});

  @override
  State<TrendingEquipmentScreen> createState() =>
      _TrendingEquipmentScreenState();
}

class _TrendingEquipmentScreenState
    extends State<TrendingEquipmentScreen> {
  // ==========================================================
  // PRODUCT DATA
  // ==========================================================

  final List<Map<String, String>> products = [
    {
      'name': 'Siemens MAGNETOM Skyra',
      'category': '3T MRI Machine',
      'price': '₹1,25,00,000',
      'image': 'assets/images/mri_machine.png',
      'location': 'Mumbai, Maharashtra',
      'shortName': 'Siemens MAGNETOM Skyra 3T',
    },
    {
      'name': 'Mindray BeneVision N1',
      'category': 'Patient Monitor',
      'price': '₹1,25,000',
      'image': 'assets/images/patient_monitor.png',
      'location': 'Hyderabad, Telangana',
      'shortName': 'Mindray BeneVision N1',
    },
    {
      'name': 'Dräger Fabius Plus',
      'category': 'Anesthesia Machine',
      'price': '₹12,50,000',
      'image': 'assets/images/anesthesia_ventilator.png',
      'location': 'Delhi, India',
      'shortName': 'Dräger Fabius Plus',
    },
    {
      'name': 'Philips Affiniti 70',
      'category': 'Ultrasound System',
      'price': '₹22,00,000',
      'image': 'assets/images/ultrasound.png',
      'location': 'Bengaluru, Karnataka',
      'shortName': 'Philips Affiniti 70',
    },
    {
      'name': 'GE Optima XR220amx',
      'category': 'X-Ray Machine',
      'price': '₹18,50,000',
      'image': 'assets/images/xray_machine.png',
      'location': 'Delhi, India',
      'shortName': 'GE Optima XR220amx',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadTrendingEquipment();
  }

  Future<void> _loadTrendingEquipment() async {
    try {
      final res = await EquipmentService.listEquipment(limit: 20);
      if (mounted && res.equipment.isNotEmpty) {
        setState(() {
          final liveItems = res.equipment.map((eq) {
            return {
              'id': eq.id.toString(),
              'name': eq.title,
              'category': eq.category,
              'price': eq.formattedPrice,
              'image': eq.primaryImageUrl,
              'location': '${eq.city}${eq.state != null ? ', ${eq.state}' : ''}',
              'shortName': eq.brand.isNotEmpty ? '${eq.brand} ${eq.model}' : eq.title,
            };
          }).toList();
          products.clear();
          products.addAll(liveItems);
        });
      }
    } catch (_) {}
  }

  // ==========================================================
  // WISHLIST STATE
  // ==========================================================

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

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // HEADER
      // ========================================================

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

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: Column(
          children: [
            // ====================================================
            // TITLE
            // ====================================================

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
                        onPressed: () =>
                            Navigator.maybePop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 32,
                        ),
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 17,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Trending Equipment',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ====================================================
            // PRODUCT LIST
            // ====================================================

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  final String productName = product['name']!;
                  final bool isWishlisted =
                      _wishlist.contains(productName);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: WebsiteListProduct(
                      name: productName,
                      category: product['category']!,
                      price: product['price']!,
                      image: product['image']!,
                      tag: '🔥 Trending Now',

                      // EXISTING HEART INTERACTION
                      isWishlisted: isWishlisted,
                      onWishlistTap: () {
                        _toggleWishlist(productName);
                      },

                      // PRODUCT DETAILS NAVIGATION
                      onTap: () {
                        _openProductDetails(context, product);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }

  // ==========================================================
  // OPEN PRODUCT DETAILS
  // ==========================================================

  void _openProductDetails(
    BuildContext context,
    Map<String, String> product,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          equipmentId: product['id'],
          productName: product['name']!,
          category: product['category']!,
          location: product['location']!,
          price: product['price']!,
          image: product['image']!,
          shortName: product['shortName']!,
          galleryImages: [
            product['image']!,
          ],
          product: product,
        ),
      ),
    );
  }
}
