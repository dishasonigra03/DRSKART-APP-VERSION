import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import 'wishlist_screen.dart';
import '../seller_portal/add_new_product_screen.dart';
import '../seller_portal/my_product_listings_screen.dart';
import '../services/dashboard_service.dart';
import '../services/session_manager.dart';
import '../website/search_results_screen.dart';
import '../website/side_menu_screen.dart';
import '../website/website_widgets.dart';
import 'inquiries_screen.dart';
import 'kyc_verification_screen.dart';
import 'service_booking_screen.dart';
import 'support_tickets_screen.dart';
import '../widgets/brand_marquee_ticker.dart';

class DashboardOverviewScreen extends StatefulWidget {
  const DashboardOverviewScreen({super.key});

  @override
  State<DashboardOverviewScreen> createState() => _DashboardOverviewScreenState();
}

class _DashboardOverviewScreenState extends State<DashboardOverviewScreen> {
  DashboardStatsModel? _stats;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  Future<void> _fetchStats() async {
    try {
      final stats = await DashboardService.getUserDashboard();
      if (mounted) {
        setState(() {
          _stats = stats;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = SessionManager.currentUser;
    final isSeller = user?.role?.toLowerCase() == 'seller' || user?.role?.toLowerCase() == 'admin';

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
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _fetchStats,
        color: const Color(0xFF059669),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Welcome Header ──────────────────────────────────────────
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Welcome back${user?.firstName != null && user!.firstName!.isNotEmpty ? ', ${user.firstName}' : ''}! 👋',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFECFDF5),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            '${(user?.role?.toLowerCase() == 'admin' ? 'Partner' : (user?.role ?? 'Buyer')).toUpperCase()} ACCOUNT',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF059669),
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Your healthcare marketplace command center',
                      style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const SearchResultsScreen()),
                              );
                            },
                            icon: const Icon(Icons.shopping_bag_outlined, size: 16),
                            label: const Text('Browse Marketplace', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFF059669),
                              side: const BorderSide(color: Color(0xFF059669)),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              if (isSeller) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const AddNewProductScreen()),
                                );
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const KycVerificationScreen()),
                                );
                              }
                            },
                            icon: Icon(isSeller ? Icons.add_circle_outline : Icons.verified_user_outlined, size: 16),
                            label: Text(
                              isSeller ? 'List Equipment' : 'Become a Seller',
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF059669),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ─── Moving Lines of Top 15 Medical Brands ────────────────────
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: const BrandMarqueeTicker(height: 50),
              ),

              const SizedBox(height: 20),

              // ─── 4 Live Metric Cards ──────────────────────────────────────
              const Text(
                'Performance Metrics',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 10),

              if (_isLoading)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)),
                    ),
                  ),
                )
              else if (_error != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFFECACA)),
                  ),
                  child: Text(
                    'Unable to load metrics: $_error',
                    style: const TextStyle(fontSize: 11, color: Color(0xFFDC2626)),
                  ),
                )
              else
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.5,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    _metricCard(
                      title: 'Listings',
                      value: '${_stats?.totalPosts ?? 0}',
                      subtitle: 'Active inventory',
                      icon: Icons.inventory_2_outlined,
                      color: const Color(0xFF059669),
                      bg: const Color(0xFFECFDF5),
                    ),
                    _metricCard(
                      title: 'Product Views',
                      value: '${_stats?.totalViews ?? 0}',
                      subtitle: 'Catalog impressions',
                      icon: Icons.visibility_outlined,
                      color: const Color(0xFF0D9488),
                      bg: const Color(0xFFF0FDFA),
                    ),
                    _metricCard(
                      title: 'Product Clicks',
                      value: '${_stats?.totalClicks ?? 0}',
                      subtitle: '${_stats?.productCtr ?? 0}% CTR',
                      icon: Icons.touch_app_outlined,
                      color: const Color(0xFF4F46E5),
                      bg: const Color(0xFFEEF2FF),
                    ),
                    _metricCard(
                      title: 'Inquiries',
                      value: '${_stats?.totalInquiries ?? 0}',
                      subtitle: 'Negotiations & RFQs',
                      icon: Icons.chat_bubble_outline,
                      color: const Color(0xFF2563EB),
                      bg: const Color(0xFFEFF6FF),
                    ),
                  ],
                ),

              const SizedBox(height: 20),

              // ─── Sponsored Banner Performance (For Sellers) ───────────────
              if (isSeller) ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFFFBEB), Color(0xFFFEF3C7)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFFDE68A)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.auto_awesome, size: 17, color: Color(0xFFD97706)),
                          const SizedBox(width: 6),
                          const Expanded(
                            child: Text(
                              'Sponsored Hero Banner Performance',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF92400E),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFEF3C7),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: const Color(0xFFF59E0B)),
                            ),
                            child: const Text(
                              'HOMEPAGE LIVE',
                              style: TextStyle(fontSize: 8, fontWeight: FontWeight.w800, color: Color(0xFFB45309)),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Track real-time impressions and clicks generated from your promoted banners.',
                        style: TextStyle(fontSize: 10.5, color: Color(0xFF78350F)),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          _bannerStat('Banner Views', '${_stats?.bannerViews ?? 0}'),
                          _divider(),
                          _bannerStat('Banner Clicks', '${_stats?.bannerClicks ?? 0}'),
                          _divider(),
                          _bannerStat('CTR', '${_stats?.bannerCtr ?? 0}%'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // ─── Quick Actions ────────────────────────────────────────────
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 10),

              _actionTile(
                icon: Icons.chat_outlined,
                title: 'Manage Inquiries',
                subtitle: 'Track leads, respond to inquiries, and close equipment deals.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const InquiriesScreen()),
                  );
                },
              ),
              const SizedBox(height: 8),

              if (isSeller)
                _actionTile(
                  icon: Icons.inventory_2_outlined,
                  title: 'My Equipment Inventory',
                  subtitle: 'Manage active listings, update prices, or archive posts.',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MyProductListingsScreen()),
                    );
                  },
                )
              else
                _actionTile(
                  icon: Icons.verified_user_outlined,
                  title: 'Become a Verified Seller',
                  subtitle: 'Upload GST or Business License to sell equipment across India.',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const KycVerificationScreen()),
                    );
                  },
                ),
              const SizedBox(height: 8),

              _actionTile(
                icon: Icons.build_circle_outlined,
                title: 'Request Equipment Service',
                subtitle: 'Book certified biomedical engineers for maintenance or repair.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ServiceBookingScreen()),
                  );
                },
              ),
              const SizedBox(height: 8),

              _actionTile(
                icon: Icons.support_agent_outlined,
                title: 'Support Tickets',
                subtitle: 'Raise tickets for billing, KYC, or technical queries.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SupportTicketsScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _metricCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color bg,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF64748B),
                  letterSpacing: 0.5,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                child: Icon(icon, size: 14, color: color),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF0F172A),
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 9.5, color: Color(0xFF94A3B8)),
          ),
        ],
      ),
    );
  }

  Widget _bannerStat(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(fontSize: 8.5, fontWeight: FontWeight.w700, color: Color(0xFF78350F)),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Color(0xFF92400E)),
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(
      width: 1,
      height: 28,
      margin: const EdgeInsets.symmetric(horizontal: 10),
      color: const Color(0xFFFCD34D),
    );
  }

  Widget _actionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: const Color(0xFF059669)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 10.5, color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Color(0xFF94A3B8)),
          ],
        ),
      ),
    );
  }
}
