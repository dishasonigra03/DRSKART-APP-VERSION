import 'dart:async';
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../product_catalogue/product_details_screen.dart';
import '../services/equipment_service.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class TodaysDealsScreen extends StatefulWidget {
  const TodaysDealsScreen({super.key});

  @override
  State<TodaysDealsScreen> createState() =>
      _TodaysDealsScreenState();
}

class _TodaysDealsScreenState
    extends State<TodaysDealsScreen> {
  // ==========================================================
  // DEAL TIMER
  // ==========================================================

  Timer? _timer;

  Duration _remainingTime = const Duration(
    hours: 8,
    minutes: 32,
    seconds: 45,
  );

  List<Map<String, String>> _deals = [];

  @override
  void initState() {
    super.initState();
    _startTimer();
    _loadDeals();
  }

  Future<void> _loadDeals() async {
    try {
      final res = await EquipmentService.listEquipment(limit: 20);
      if (mounted && res.equipment.isNotEmpty) {
        setState(() {
          _deals = res.equipment.map((eq) {
            return {
              'id': eq.id.toString(),
              'name': eq.title,
              'category': eq.category,
              'price': eq.formattedPrice,
              'discount': '15% OFF',
              'image': eq.primaryImageUrl,
              'location': '${eq.city}${eq.state != null ? ', ${eq.state}' : ''}',
              'shortName': eq.brand.isNotEmpty ? '${eq.brand} ${eq.model}' : eq.title,
            };
          }).toList();
        });
      }
    } catch (_) {}
  }

  void _startTimer() {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted) {
          timer.cancel();
          return;
        }

        if (_remainingTime.inSeconds <= 0) {
          timer.cancel();
          return;
        }

        setState(() {
          _remainingTime -= const Duration(seconds: 1);
        });
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // ==========================================================
  // WISHLIST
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
  // TIME FORMAT
  // ==========================================================

  String _twoDigits(int value) {
    return value.toString().padLeft(2, '0');
  }

  String get _hours => _twoDigits(_remainingTime.inHours);

  String get _minutes => _twoDigits(
        _remainingTime.inMinutes.remainder(60),
      );

  String get _seconds => _twoDigits(
        _remainingTime.inSeconds.remainder(60),
      );

  // ==========================================================
  // OPEN PRODUCT DETAILS
  // ==========================================================

  void _openProductDetails(Map<String, String> deal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          equipmentId: deal['id'],
          productName: deal['name']!,
          category: deal['category']!,
          location: deal['location'] ?? 'India',
          price: deal['price']!,
          image: deal['image']!,
          shortName: deal['shortName'] ?? deal['name']!,
          galleryImages: [deal['image']!],
          product: deal,
        ),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final deals = _deals.isNotEmpty
        ? _deals
        : [
      {
        'name': 'Siemens SOMATOM go.',
        'category': 'CT Scanner',
        'price': '₹95,00,000',
        'discount': '14% OFF',
        'image': 'assets/images/somatom_CT_Scanner.png',
        'location': 'Mumbai, Maharashtra',
        'shortName': 'Siemens SOMATOM go. CT Scanner',
      },
      {
        'name': 'Mindray DC-80',
        'category': 'Ultrasound System',
        'price': '₹32,00,000',
        'discount': '11% OFF',
        'image': 'assets/images/ultrasound.png',
        'location': 'Bengaluru, Karnataka',
        'shortName': 'Mindray DC-80 Ultrasound System',
      },
      {
        'name': 'Surgical LED Light',
        'category': 'OT Light',
        'price': '₹75,000',
        'discount': '17% OFF',
        'image': 'assets/images/mri_machine.png',
        'location': 'Delhi, India',
        'shortName': 'Surgical LED Light',
      },
      {
        'name': 'Philips Efficia CM200',
        'category': 'Patient Monitor',
        'price': '₹3,20,000',
        'discount': '16% OFF',
        'image': 'assets/images/patient_monitor.png',
        'location': 'Hyderabad, Telangana',
        'shortName': 'Philips Efficia CM200 Patient Monitor',
      },
    ];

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

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: Column(
          children: [
            // ----------------------------------------------------
            // TITLE
            // ----------------------------------------------------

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
                      "Today's Deals",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ----------------------------------------------------
            // WORKING COUNTDOWN
            // ----------------------------------------------------

            Container(
              margin: const EdgeInsets.fromLTRB(10, 2, 10, 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF7DF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: websiteTeal,
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Deal ends in',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(width: 8),

                  // HOURS
                  _timeBox(_hours),
                  _colon(),

                  // MINUTES
                  _timeBox(_minutes),
                  _colon(),

                  // SECONDS
                  _timeBox(_seconds),
                  const SizedBox(width: 5),

                  const Text(
                    'Hrs : Mins : Secs',
                    style: TextStyle(
                      fontSize: 10,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            // ----------------------------------------------------
            // DEAL PRODUCTS
            // ----------------------------------------------------

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                itemCount: deals.length,
                itemBuilder: (context, index) {
                  final deal = deals[index];
                  final String productName = deal['name']!;
                  final bool isWishlisted =
                      _wishlist.contains(productName);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: WebsiteListProduct(
                      name: productName,
                      category: deal['category']!,
                      price: deal['price']!,
                      image: deal['image']!,
                      tag: deal['discount']!,

                      // INTERACTIVE EXISTING HEART
                      isWishlisted: isWishlisted,
                      onWishlistTap: () {
                        _toggleWishlist(productName);
                      },

                      // OPEN SELECTED PRODUCT DETAILS
                      onTap: () {
                        _openProductDetails(deal);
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
  // TIMER BOX
  // ==========================================================

  Widget _timeBox(String value) {
    return Container(
      width: 28,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: websiteTeal,
        ),
      ),
      child: Text(
        value,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: websiteNavy,
        ),
      ),
    );
  }

  // ==========================================================
  // COLON
  // ==========================================================

  Widget _colon() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 3),
      child: Text(
        ':',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: websiteTeal,
        ),
      ),
    );
  }
}
