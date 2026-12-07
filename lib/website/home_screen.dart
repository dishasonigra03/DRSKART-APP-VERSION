import 'dart:async';
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/auth_guard.dart';
import '../core/seller_guard.dart';
import '../models/equipment_model.dart';
import '../screens/wishlist_screen.dart';
import '../product_catalogue/category_listing_screen.dart';
import '../product_catalogue/product_details_screen.dart';
import '../screens/login_screen.dart';
import '../seller_portal/add_new_product_screen.dart';
import '../services/equipment_service.dart';
import '../services/feature_flag_service.dart';
import '../services/session_manager.dart';
import 'about_drskart_screen.dart';
import 'contact_us_screen.dart';
import 'featured_equipment_screen.dart';
import 'privacy_policy_screen.dart';
import 'search_results_screen.dart';
import 'side_menu_screen.dart';
import 'terms_conditions_screen.dart';
import 'todays_deals_screen.dart';
import 'trending_equipment_screen.dart';
import 'website_widgets.dart';
import '../widgets/brand_marquee_ticker.dart';
import '../widgets/home_extra_sections.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<EquipmentModel> _allEquipment = [];
  bool _isLoadingEquipment = true;
  Map<String, bool> _featureFlags = {};

  final TextEditingController _searchController = TextEditingController();

  // 8 Exact Categories matching Web Application
  static const List<Map<String, dynamic>> _categories = [
    {
      'name': 'MRI Machines',
      'slug': 'MRI',
      'icon': Icons.track_changes,
      'color': Color(0xFF2563EB),
      'bg': Color(0xFFEFF6FF),
    },
    {
      'name': 'X-Ray Machines',
      'slug': 'X-Ray',
      'icon': Icons.camera_indoor,
      'color': Color(0xFF475569),
      'bg': Color(0xFFF1F5F9),
    },
    {
      'name': 'Ultrasound',
      'slug': 'Ultrasound',
      'icon': Icons.medical_services,
      'color': Color(0xFF059669),
      'bg': Color(0xFFECFDF5),
    },
    {
      'name': 'ECG Machines',
      'slug': 'ECG',
      'icon': Icons.monitor_heart,
      'color': Color(0xFFE11D48),
      'bg': Color(0xFFFFF1F2),
    },
    {
      'name': 'Cathlab',
      'slug': 'Cathlab',
      'icon': Icons.favorite,
      'color': Color(0xFF9333EA),
      'bg': Color(0xFFFAF5FF),
    },
    {
      'name': 'Patient Monitoring',
      'slug': 'Monitoring',
      'icon': Icons.biotech,
      'color': Color(0xFFD97706),
      'bg': Color(0xFFFFFBEB),
    },
    {
      'name': 'Refurbished',
      'slug': 'Refurbished',
      'icon': Icons.verified,
      'color': Color(0xFF0D9488),
      'bg': Color(0xFFF0FDFA),
    },
    {
      'name': 'Spare Parts',
      'slug': 'Spare_Parts',
      'icon': Icons.build_circle,
      'color': Color(0xFF4F46E5),
      'bg': Color(0xFFEEF2FF),
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadHomeData();
  }

  Future<void> _loadHomeData() async {
    await Future.wait([
      _loadEquipment(),
      _loadFeatureFlags(),
    ]);
  }

  Future<void> _loadFeatureFlags() async {
    final flags = await FeatureFlagService.fetchFlags();
    if (mounted) {
      setState(() {
        _featureFlags = flags;
      });
    }
  }

  bool _isFlagEnabled(String key) => _featureFlags[key] == true;

  List<EquipmentModel> get _refurbishedEquipment {
    final filtered = _allEquipment.where((eq) {
      final cond = eq.condition.toLowerCase();
      final cat = eq.category.toLowerCase();
      return cond.contains('refurb') || cat.contains('refurb');
    }).toList();
    return filtered.isNotEmpty ? filtered : _allEquipment.take(8).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadEquipment() async {
    try {
      final res = await EquipmentService.listEquipment(limit: 50);
      if (mounted) {
        setState(() {
          _allEquipment = res.equipment;
          _isLoadingEquipment = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoadingEquipment = false);
      }
    }
  }

  void _onSearch() {
    final query = _searchController.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchResultsScreen(
          searchQuery: query,
        ),
      ),
    );
  }

  void _onCategorySelected(Map<String, dynamic> cat) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryListingScreen(
          categoryName: cat['slug'] as String,
        ),
      ),
    );
  }

  void _openSellEquipment() {
    SellerGuard.checkAndProtect(
      context,
      onAllowed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AddNewProductScreen(),
          ),
        );
      },
    );
  }

  String _getFallbackAsset(String category) {
    final cat = category.toLowerCase();
    if (cat.contains('mri')) return 'assets/images/mri_machine.png';
    if (cat.contains('x-ray') || cat.contains('xray')) return 'assets/images/xray_machine.png';
    if (cat.contains('ct') || cat.contains('somatom')) return 'assets/images/somatom_CT_Scanner.png';
    if (cat.contains('ultrasound')) return 'assets/images/ultrasound.png';
    if (cat.contains('cathlab') || cat.contains('cath')) return 'assets/images/philips_cath_lab.png';
    if (cat.contains('monitor') || cat.contains('patient')) return 'assets/images/patient_monitor.png';
    if (cat.contains('ecg') || cat.contains('cardio')) return 'assets/images/ECG_Cardiograph.png';
    if (cat.contains('anesthesia') || cat.contains('ventilator')) return 'assets/images/anesthesia_ventilator.png';
    return 'assets/images/mri_machine.png';
  }

  @override
  Widget build(BuildContext context) {
    final user = SessionManager.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: WebsiteHeader(
            onMenu: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SideMenuScreen()),
              );
            },
            onWishlist: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              );
            },
            onNotification: () {
              if (!AuthGuard.protect(
                context,
                onAuthenticated: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const NotificationsScreen()),
                  );
                },
                title: 'Notifications',
                message: 'Please sign in to view your notifications.',
              )) {
                return;
              }
            },
          ),
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(selectedIndex: 0),
      body: RefreshIndicator(
        color: const Color(0xFF0D9488),
        onRefresh: _loadHomeData,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── 1. TOP SEARCH BAR (At the very top, no city filter) ──────
            _buildTopSearchBar(),

            // ─── 2. HERO TEAL BANNER ──────────────────────────────────────
            _buildHeroBanner(),

            // ─── MOVING LINES OF TOP 15 BRANDS (TICKER) ───────────────────
            const Padding(
              padding: EdgeInsets.only(bottom: 14),
              child: BrandMarqueeTicker(height: 50),
            ),

            // ─── 3. 4 TRUST BADGES ROW ───────────────────────────────────
            _buildTrustBadgesRow(),

            const SizedBox(height: 12),

            // ─── 4. TRENDING EQUIPMENT (Horizontal Scroll) ────────────────
            _buildHorizontalSection(
              title: 'Trending Equipment',
              badgeType: 'trending',
              items: _allEquipment,
              onViewAll: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TrendingEquipmentScreen()),
                );
              },
            ),

            // ─── 5. TODAY'S DEALS (Horizontal Scroll) ─────────────────────
            _buildHorizontalSection(
              title: "Today's Deals",
              badgeType: 'deal',
              items: _allEquipment.reversed.toList(),
              onViewAll: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TodaysDealsScreen()),
                );
              },
            ),

            // ─── 6. FEATURED EQUIPMENT (Horizontal Scroll) ─────────────────
            _buildHorizontalSection(
              title: 'Featured Equipment',
              badgeType: 'featured',
              items: _allEquipment,
              onViewAll: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FeaturedEquipmentScreen()),
                );
              },
            ),

            const SizedBox(height: 20),

            // ─── 7. BROWSE BY CATEGORY ────────────────────────────────────
            _buildCategoriesSection(),

            // ─── EXTRA ADMIN-GATED SECTIONS ───────────────────────────────
            if (_isFlagEnabled(FeatureFlagKeys.homeJustArrived))
              _buildHorizontalSection(
                title: 'Just Arrived',
                badgeType: 'just_arrived',
                items: _allEquipment.take(12).toList(),
                onViewAll: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SearchResultsScreen(searchQuery: ''),
                    ),
                  );
                },
              ),

            if (_isFlagEnabled(FeatureFlagKeys.homeCertifiedRefurbished))
              _buildHorizontalSection(
                title: 'Certified Refurbished',
                badgeType: 'refurbished',
                items: _refurbishedEquipment,
                onViewAll: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const CategoryListingScreen(
                        categoryName: 'Refurbished',
                      ),
                    ),
                  );
                },
              ),

            if (_isFlagEnabled(FeatureFlagKeys.homeBrandDetails))
              DetailedBrandsSection(
                allEquipment: _allEquipment,
                fallbackAssetResolver: _getFallbackAsset,
              ),

            if (_isFlagEnabled(FeatureFlagKeys.homeWhyChooseUs))
              const WhyChooseDrsKartSection(),

            const SizedBox(height: 24),

            // ─── 8. TRUST / SELL CALL-TO-ACTION ───────────────────────────
            _buildTrustCta(user != null),

            const SizedBox(height: 32),

            // ─── 9. FOOTER ────────────────────────────────────────────────
            _buildFooter(),
          ],
        ),
      ),
      ),
    );
  }

  // ===========================================================================
  // 1. TOP SEARCH BAR
  // ===========================================================================
  Widget _buildTopSearchBar() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, size: 20, color: Color(0xFF64748B)),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
              decoration: const InputDecoration(
                hintText: 'Search medical equipment...',
                hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.symmetric(vertical: 12),
              ),
              onSubmitted: (_) => _onSearch(),
            ),
          ),
          if (_searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                _searchController.clear();
                setState(() {});
              },
              child: const Icon(Icons.close, size: 18, color: Color(0xFF94A3B8)),
            ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 2. HERO TEAL BANNER
  // ===========================================================================
  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 6, 16, 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F9D8C), Color(0xFF14B8A6)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F9D8C).withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left text & button
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "India's Most\nTrusted Healthcare\nMarketplace",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Buy, sell and discover premium medical equipment across India.',
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFFE6FFFA),
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const SearchResultsScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF0F9D8C),
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Explore Now',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Right illustration/image
          Expanded(
            flex: 4,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                height: 120,
                color: Colors.white.withValues(alpha: 0.15),
                child: Image.asset(
                  'assets/images/somatom_CT_Scanner.png',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.asset(
                    'assets/images/mri_machine.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 3. 4 TRUST BADGES ROW
  // ===========================================================================
  Widget _buildTrustBadgesRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _buildTrustBadge(
            icon: Icons.verified_outlined,
            label: 'Verified Sellers',
          ),
          const SizedBox(width: 8),
          _buildTrustBadge(
            icon: Icons.lock_outline,
            label: 'Secure Deals',
          ),
          const SizedBox(width: 8),
          _buildTrustBadge(
            icon: Icons.local_shipping_outlined,
            label: 'Pan India Delivery',
          ),
          const SizedBox(width: 8),
          _buildTrustBadge(
            icon: Icons.headset_mic_outlined,
            label: 'Easy Support',
          ),
        ],
      ),
    );
  }

  Widget _buildTrustBadge({required IconData icon, required String label}) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFF0FDFA),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFCCFBF1)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22, color: const Color(0xFF0D9488)),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F2B48),
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 4, 5, 6. HORIZONTAL EQUIPMENT SECTION
  // ===========================================================================
  Widget _buildHorizontalSection({
    required String title,
    required String badgeType,
    required VoidCallback onViewAll,
    required List<EquipmentModel> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F2B48),
                ),
              ),
              InkWell(
                onTap: onViewAll,
                child: const Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0D9488),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (_isLoadingEquipment)
          const SizedBox(
            height: 135,
            child: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0D9488)),
              ),
            ),
          )
        else if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 90,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Text(
                'No equipment available at the moment',
                style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ),
          )
        else
          SizedBox(
            height: 135,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final eq = items[index];
                return _buildHorizontalEquipmentCard(
                  eq: eq,
                  badgeType: badgeType,
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildHorizontalEquipmentCard({
    required EquipmentModel eq,
    required String badgeType,
  }) {
    final imageUrl = eq.images.isNotEmpty ? eq.images.first.resolvedUrl : '';
    final fallbackAsset = _getFallbackAsset(eq.category);

    Widget badgeWidget;
    if (badgeType == 'trending') {
      badgeWidget = const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.local_fire_department, size: 13, color: Color(0xFFF59E0B)),
          SizedBox(width: 3),
          Text(
            'Trending',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFFD97706),
            ),
          ),
        ],
      );
    } else if (badgeType == 'deal') {
      badgeWidget = const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bolt, size: 13, color: Color(0xFFEA580C)),
          SizedBox(width: 3),
          Text(
            "Deal of the Day",
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFFEA580C),
            ),
          ),
        ],
      );
    } else if (badgeType == 'just_arrived') {
      badgeWidget = const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.new_releases_rounded, size: 13, color: Color(0xFF0D9488)),
          SizedBox(width: 3),
          Text(
            'Just Arrived',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0D9488),
            ),
          ),
        ],
      );
    } else if (badgeType == 'refurbished') {
      badgeWidget = const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified_rounded, size: 13, color: Color(0xFF2563EB)),
          SizedBox(width: 3),
          Text(
            'Certified Refurbished',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2563EB),
            ),
          ),
        ],
      );
    } else {
      badgeWidget = const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.star_rounded, size: 14, color: Color(0xFF7C3AED)),
          SizedBox(width: 3),
          Text(
            'Featured',
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: Color(0xFF7C3AED),
            ),
          ),
        ],
      );
    }

    final locationStr = [eq.city, eq.state].where((s) => s != null && s.isNotEmpty).join(', ');

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailsScreen(
              equipmentId: eq.id,
              productName: eq.title,
              category: eq.category,
              location: locationStr.isNotEmpty ? locationStr : 'India',
              price: eq.formattedPrice,
              image: imageUrl.isNotEmpty ? imageUrl : fallbackAsset,
              shortName: eq.brand.isNotEmpty ? '${eq.brand} ${eq.model}' : eq.title,
            ),
          ),
        );
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 275,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Left Image
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 86,
                height: 86,
                child: imageUrl.isNotEmpty
                    ? Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Image.asset(
                          fallbackAsset,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Image.asset(
                        fallbackAsset,
                        fit: BoxFit.cover,
                      ),
              ),
            ),
            const SizedBox(width: 10),
            // Right Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    eq.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    eq.brand.isNotEmpty
                        ? '${eq.brand} • ${eq.model}'
                        : (eq.category.isNotEmpty ? eq.category : 'Medical Equipment'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10.5,
                      color: Color(0xFF64748B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    eq.formattedPrice,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 5),
                  badgeWidget,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===========================================================================
  // 7. BROWSE BY CATEGORY
  // ===========================================================================
  Widget _buildCategoriesSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Browse by Category',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F2B48),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const SearchResultsScreen(),
                    ),
                  );
                },
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 10, color: Color(0xFF0D9488)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              final color = cat['color'] as Color;
              final bg = cat['bg'] as Color;

              return InkWell(
                onTap: () => _onCategorySelected(cat),
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: color.withValues(alpha: 0.2)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(cat['icon'] as IconData, size: 26, color: color),
                      const SizedBox(height: 6),
                      Text(
                        cat['name'] as String,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          color: color,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 8. TRUST / SELL CTA
  // ===========================================================================
  Widget _buildTrustCta(bool isLoggedIn) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF0D9488),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0D9488).withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Ready to sell your medical equipment?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            "Join verified hospitals, diagnostic centers, and certified dealers who trust Dr's Kart across India.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: Color(0xFFCCFBF1),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isLoggedIn)
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F2B48),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Create Free Account',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                )
              else
                ElevatedButton(
                  onPressed: _openSellEquipment,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F2B48),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'List Equipment',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SearchResultsScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color(0xFF0F2B48),
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Browse Equipment',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ===========================================================================
  // 9. FOOTER
  // ===========================================================================
  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
      color: const Color(0xFF0F172A),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: const Color(0xFF0D9488),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.medical_services, size: 14, color: Colors.white),
              ),
              const SizedBox(width: 8),
              const Text(
                "Dr's Kart",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "India's Dedicated B2B Medical Equipment Marketplace",
            style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8)),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              _footerLink('About Us', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutDrsKartScreen()));
              }),
              _footerLink('Contact Us', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactUsScreen()));
              }),
              _footerLink('Privacy Policy', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen()));
              }),
              _footerLink('Terms of Service', () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsConditionsScreen()));
              }),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            "© 2026 Dr's Kart. All rights reserved.",
            style: TextStyle(fontSize: 9, color: Color(0xFF64748B)),
          ),
        ],
      ),
    );
  }

  Widget _footerLink(String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFFCBD5E1),
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
