import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../services/equipment_service.dart';
import 'website_widgets.dart';
import 'recently_viewed_data.dart';
import 'side_menu_screen.dart';
import '../product_catalogue/product_details_screen.dart';

class FeaturedEquipmentScreen extends StatefulWidget {
  const FeaturedEquipmentScreen({super.key});

  @override
  State<FeaturedEquipmentScreen> createState() =>
      _FeaturedEquipmentScreenState();
}

class _FeaturedEquipmentScreenState
    extends State<FeaturedEquipmentScreen> {
  String selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadFeaturedEquipment();
  }

  Future<void> _loadFeaturedEquipment() async {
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
              'tag': eq.condition,
              'image': eq.primaryImageUrl,
              'location': '${eq.city}${eq.state != null ? ', ${eq.state}' : ''}',
            };
          }).toList();
          products.clear();
          products.addAll(liveItems);
        });
      }
    } catch (_) {}
  }

  // ==========================================================
  // PRODUCT DATA
  // ==========================================================

  final List<Map<String, String>> products = [
    {
      'name': 'Siemens MAGNETOM Skyra',
      'category': 'MRI Machine',
      'price': '₹1,25,00,000',
      'tag': 'Featured',
      'image': 'assets/images/mri_machine.png',
    },
    {
      'name': 'GE Optima X-Ray Machine',
      'category': 'X-Ray Machine',
      'price': '₹18,50,000',
      'tag': 'Trending',
      'image': 'assets/images/xray_machine.png',
    },
    {
      'name': 'Philips Affiniti 70',
      'category': 'Ultrasound System',
      'price': '₹22,00,000',
      'tag': 'New',
      'image': 'assets/images/ultrasound.png',
    },
    {
      'name': 'Mindray BeneVision N1 Monitor',
      'category': 'Patient Monitor',
      'price': '₹1,25,000',
      'tag': 'Popular',
      'image': 'assets/images/patient_monitor.png',
    },
    {
      'name': 'Philips Affiniti 70 Ultrasound',
      'category': 'Ultrasound System',
      'price': '₹22,00,000',
      'tag': 'New',
      'image': 'assets/images/ultrasound.png',
    },
    {
      'name': 'Mindray BeneVision N1 Monitor',
      'category': 'Patient Monitor',
      'price': '₹1,25,000',
      'tag': 'Popular',
      'image': 'assets/images/patient_monitor.png',
    },
    {
      'name': 'GE Optima X-Ray Machine',
      'category': 'X-Ray Machine',
      'price': '₹18,50,000',
      'tag': 'Trending',
      'image': 'assets/images/xray_machine.png',
    },
  ];

  // ==========================================================
  // GET FILTERED PRODUCTS
  // ==========================================================

  List<Map<String, String>> get filteredProducts {
    if (selectedFilter == 'All') {
      return products;
    }

    return products.where((product) {
      final category =
          product['category']!.toLowerCase();

      switch (selectedFilter) {
        case 'Imaging':
          return category.contains('mri') ||
              category.contains('x-ray') ||
              category.contains('ultrasound');

        case 'Surgical':
          return category.contains('surgical');

        case 'Monitoring':
          return category.contains('monitor');

        case 'Lab':
          return category.contains('lab');

        default:
          return true;
      }
    }).toList();
  }

  // ==========================================================
  // CHANGE FILTER
  // ==========================================================

  void _changeFilter(String filter) {
    if (selectedFilter == filter) {
      return;
    }

    setState(() {
      selectedFilter = filter;
    });
  }

  // ==========================================================
  // OPEN SIDE MENU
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
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  // ==========================================================
  // NOTIFICATION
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
  // PRODUCT TAP
  // ==========================================================

  void _openProduct(
    Map<String, String> product,
  ) {
    // Keep Recently Viewed functionality unchanged.
    RecentlyViewedData.instance.addProduct(
      product,
    );

    // Redirect to Product Details.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(
          equipmentId: product['id'],
          productName: product['name'] ?? '',
          category: product['category'] ?? '',
          location: product['location'] ?? 'Mumbai, Maharashtra',
          price: product['price'] ?? '',
          image: product['image'] ?? '',
          shortName: product['name'] ?? '',
          galleryImages: const [],
          product: product,
        ),
      ),
    );
  }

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

      body: Column(
        children: [
          const SizedBox(height: 8),

          // ==================================================
          // TITLE
          // ==================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 12, 0),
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
                  const SizedBox(width: 10),
                  const Text(
                    'Featured Equipment',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'Handpicked high-quality equipment for you',
            style: TextStyle(
              fontSize: 9,
              color: websiteTextGrey,
            ),
          ),

          const SizedBox(height: 10),

          // ==================================================
          // FILTER CHIPS
          // ==================================================

          SizedBox(
            height: 35,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
              ),
              children: [
                _FilterChipText(
                  'All',
                  selectedFilter == 'All',
                  onTap: () {
                    _changeFilter('All');
                  },
                ),

                _FilterChipText(
                  'Imaging',
                  selectedFilter == 'Imaging',
                  onTap: () {
                    _changeFilter('Imaging');
                  },
                ),

                _FilterChipText(
                  'Surgical',
                  selectedFilter == 'Surgical',
                  onTap: () {
                    _changeFilter('Surgical');
                  },
                ),

                _FilterChipText(
                  'Monitoring',
                  selectedFilter == 'Monitoring',
                  onTap: () {
                    _changeFilter('Monitoring');
                  },
                ),

                _FilterChipText(
                  'Lab',
                  selectedFilter == 'Lab',
                  onTap: () {
                    _changeFilter('Lab');
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 2),

          // ==================================================
          // PRODUCTS
          // ==================================================

          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(
                milliseconds: 250,
              ),
              child: filteredProducts.isEmpty
                  ? const Center(
                      key: ValueKey(
                        'empty',
                      ),
                      child: Text(
                        'No equipment available',
                        style: TextStyle(
                          fontSize: 12,
                          color: websiteTextGrey,
                        ),
                      ),
                    )
                  : ListView.builder(
                      key: ValueKey(
                        selectedFilter,
                      ),
                      padding: const EdgeInsets.only(
                        bottom: 10,
                      ),
                      itemCount:
                          filteredProducts.length,
                      itemBuilder: (
                        context,
                        index,
                      ) {
                        final product =
                            filteredProducts[index];

                        return FeaturedEquipmentListProduct(
                          name: product['name']!,
                          category:
                              product['category']!,
                          price: product['price']!,
                          image: product['image']!,
                          tag: product['tag']!,
                          onTap: () {
                            _openProduct(
                              product,
                            );
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),

      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }
}

// ==========================================================
// FILTER CHIP
// ==========================================================

class _FilterChipText extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChipText(
    this.text,
    this.selected, {
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(
          right: 8,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        decoration: BoxDecoration(
          color: selected
              ? websiteLightTeal
              : Colors.white,
          borderRadius:
              BorderRadius.circular(15),
          border: selected
              ? null
              : Border.all(
                  color: websiteBorder,
                ),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: selected
                  ? websiteTeal
                  : websiteTextGrey,
            ),
          ),
        ),
      ),
    );
  }
}
