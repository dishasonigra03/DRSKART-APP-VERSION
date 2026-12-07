import 'package:flutter/material.dart';

import '../buyer_dashboard/buyer_watchlist_screen.dart';
import '../buyer_dashboard/my_orders_screen.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../chat_negotiation/messages_screen.dart';
import '../core/auth_guard.dart';
import '../core/seller_guard.dart';
import '../models/user_model.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../screens/complete_profile_screen.dart';
import '../screens/dashboard_overview_screen.dart';
import '../screens/inquiries_screen.dart';
import '../screens/kyc_verification_screen.dart';
import '../screens/login_screen.dart';
import '../screens/service_booking_screen.dart';
import '../screens/support_tickets_screen.dart';
import '../seller_portal/add_new_product_screen.dart';
import '../services/auth_service.dart';
import '../services/session_manager.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'side_menu_screen.dart';
import 'website_widgets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isLoading = false;
  Map<String, dynamic> _dashboardStats = {};

  @override
  void initState() {
    super.initState();
    _fetchUserData();
  }

  Future<void> _fetchUserData() async {
    if (!SessionManager.isLoggedIn) return;

    setState(() => _isLoading = true);
    try {
      final userFuture = AuthService.getProfile();
      final statsFuture = AuthService.getDashboard();

      final results = await Future.wait([userFuture, statsFuture]);
      if (mounted) {
        setState(() {
          _dashboardStats = results[1] as Map<String, dynamic>;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SideMenuScreen()),
    );
  }

  void _openCart() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ShoppingCartScreen()),
        );
      },
      title: 'Cart Access',
      message: 'Please sign in to view your shopping cart and orders.',
    )) return;
  }

  void _openNotifications() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const NotificationsScreen()),
        );
      },
      title: 'Notifications',
      message: 'Please log in to view your account notifications.',
    )) return;
  }

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SearchScreen()),
    );
  }

  void _openEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CompleteProfileScreen()),
    );
    if (result == true) {
      _fetchUserData();
    }
  }

  Future<void> _logout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Log Out', style: TextStyle(color: websiteNavy, fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to log out of your DrsKart account?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: websiteTextGrey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Log Out', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    await AuthService.logout();
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logged out successfully.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: websiteNavy,
      ),
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<UserModel?>(
      valueListenable: SessionManager.userNotifier,
      builder: (context, user, _) {
        final isLoggedIn = SessionManager.isLoggedIn;

        return Scaffold(
          backgroundColor: Colors.white,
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
                  onProfile: () {},
                ),
              ),
            ),
          ),
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (_isLoading) ...[
                  const LinearProgressIndicator(
                    minHeight: 2,
                    color: websiteTeal,
                    backgroundColor: websiteLightTeal,
                  ),
                  const SizedBox(height: 8),
                ],
                _buildSearchBar(),
                const SizedBox(height: 12),

                if (!isLoggedIn)
                  _buildGuestCard()
                else ...[
                  _buildProfileCard(user),
                  const SizedBox(height: 14),
                  _buildStatsCard(),
                  const SizedBox(height: 18),
                  _buildProfileMenu(user),
                ],
              ],
            ),
          ),
          bottomNavigationBar: const WebsiteBottomNavigation(selectedIndex: 4),
        );
      },
    );
  }

  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: _openSearch,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE7EBEF)),
        ),
        child: const AbsorbPointer(
          child: TextField(
            style: TextStyle(color: websiteNavy, fontSize: 11),
            decoration: InputDecoration(
              hintText: 'Search products, orders, services...',
              hintStyle: TextStyle(color: websiteTextGrey, fontSize: 11),
              prefixIcon: Icon(Icons.search, size: 18, color: websiteTextGrey),
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(vertical: 10),
            ),
          ),
        ),
      ),
    );
  }

  /// Guest State view when user is not authenticated
  Widget _buildGuestCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD6E7FF)),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: websiteBlue.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.person_outline, size: 34, color: websiteBlue),
          ),
          const SizedBox(height: 14),
          const Text(
            'Welcome to DrsKart',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: websiteNavy,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Sign in to manage your medical equipment, track quotations, send inquiries, and customize your profile.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: websiteTextGrey, height: 1.4),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            icon: const Icon(Icons.login, size: 16, color: Colors.white),
            label: const Text(
              'Sign In / Register',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: websiteNavy,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  /// Logged-In User Profile Card with Live Data
  Widget _buildProfileCard(UserModel? user) {
    final displayName = user?.displayName ?? 'Active User';
    final initial = displayName.isNotEmpty ? displayName.substring(0, 1).toUpperCase() : 'U';
    final profession = user?.profession ?? 'Healthcare Professional';
    final location = user?.location ?? '';
    final isVerified = user?.isVerified ?? false;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F7FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD6E7FF)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          Container(
            width: 58,
            height: 58,
            decoration: const BoxDecoration(
              color: Color(0xFFD8E9FF),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              initial,
              style: const TextStyle(
                color: Color(0xFF1E5CC8),
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // User Information
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        displayName,
                        style: const TextStyle(
                          color: websiteNavy,
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (user?.role != null && user!.role!.isNotEmpty) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF18B5B5).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          user.role!.toLowerCase() == 'admin'
                              ? 'VERIFIED'
                              : user.role!.toUpperCase(),
                          style: const TextStyle(
                            color: Color(0xFF0F8A8A),
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),

                // Profession & Location
                Text(
                  location.isNotEmpty ? '$profession • $location' : profession,
                  style: const TextStyle(
                    color: websiteBlue,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),

                // Contact Details
                if (user?.email != null && user!.email!.isNotEmpty)
                  Text(
                    user.email!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: websiteTextGrey, fontSize: 10.5),
                  ),

                if (user?.phone != null && user!.phone!.isNotEmpty)
                  Text(
                    user.phone!,
                    style: const TextStyle(color: websiteTextGrey, fontSize: 10.5),
                  ),

                const SizedBox(height: 6),

                // Verification Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: isVerified ? const Color(0xFFD8F8EA) : const Color(0xFFFFF1C9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isVerified ? '✓ Verified Account' : '● Verification Pending',
                    style: TextStyle(
                      color: isVerified ? const Color(0xFF13A66A) : const Color(0xFF996B00),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Edit Button
          GestureDetector(
            onTap: _openEditProfile,
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: const Icon(
                Icons.edit_outlined,
                size: 16,
                color: Color(0xFF0869A5),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Live Dashboard Statistics Card
  Widget _buildStatsCard() {
    final inquiries = _dashboardStats['totalInquiries']?.toString() ?? '0';
    final listings = _dashboardStats['totalPosts']?.toString() ?? '0';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE7EBEF)),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const InquiriesScreen()),
                  );
                },
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(14),
                  bottomLeft: Radius.circular(14),
                ),
                child: _buildStatItem(value: inquiries, label: 'Inquiries'),
              ),
            ),
            _buildStatDivider(),
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MyOrdersScreen()),
                  );
                },
                child: _buildStatItem(value: '0', label: 'Orders'),
              ),
            ),
            _buildStatDivider(),
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const BuyerWatchlistScreen()),
                  );
                },
                child: _buildStatItem(value: '0', label: 'Wishlist'),
              ),
            ),
            _buildStatDivider(),
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DashboardOverviewScreen()),
                  );
                },
                borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(14),
                  bottomRight: Radius.circular(14),
                ),
                child: _buildStatItem(value: listings, label: 'Dashboard'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem({required String value, required String label}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: websiteNavy,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: websiteTextGrey,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      margin: const EdgeInsets.symmetric(vertical: 9),
      color: const Color(0xFFE8EDF1),
    );
  }

  /// Full Profile Menu matching Web Capabilities
  Widget _buildProfileMenu(UserModel? user) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      child: Column(
        children: [
          _buildMenuItem(
            icon: Icons.person_outline,
            iconColor: const Color(0xFF1E5CC8),
            iconBackground: const Color(0xFFE8F1FD),
            title: 'Personal Details',
            subtitle: 'Update your name, role, hospital, and bio',
            onTap: _openEditProfile,
          ),
          _buildMenuItem(
            icon: Icons.dashboard_outlined,
            iconColor: const Color(0xFF566FD5),
            iconBackground: const Color(0xFFE3E8FF),
            title: 'Dashboard Overview',
            subtitle: 'Real-time metrics, views, inquiries, and listings',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DashboardOverviewScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.chat_outlined,
            iconColor: const Color(0xFF0F8A8A),
            iconBackground: const Color(0xFFEAF8F7),
            title: 'Inquiries & RFQs',
            subtitle: 'Manage received buyer inquiries and sent seller requests',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const InquiriesScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.forum_outlined,
            iconColor: const Color(0xFF1E5CC8),
            iconBackground: const Color(0xFFE8F1FD),
            title: 'Messages & Negotiations',
            subtitle: 'Real-time chat and deal locking with counterparties',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const MessagesScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.build_circle_outlined,
            iconColor: const Color(0xFF0F8A8A),
            iconBackground: const Color(0xFFEAF8F7),
            title: 'Equipment Maintenance Services',
            subtitle: 'Book repairs, routine AMC, calibration, and installation',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ServiceBookingScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.confirmation_num_outlined,
            iconColor: const Color(0xFF8B6914),
            iconBackground: const Color(0xFFFFF1C9),
            title: 'Support Tickets & Helpdesk',
            subtitle: 'Raise and track support, billing, or technical tickets',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SupportTicketsScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.verified_user_outlined,
            iconColor: const Color(0xFF237C6B),
            iconBackground: const Color(0xFFD8F8EA),
            title: 'Seller KYC Verification',
            subtitle: 'Submit business documents to become a verified seller',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const KycVerificationScreen()),
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.add_circle_outline,
            iconColor: websiteTeal,
            iconBackground: websiteLightTeal,
            title: 'Sell Equipment',
            subtitle: 'Publish new medical equipment listings with photos',
            onTap: () {
              SellerGuard.checkAndProtect(
                context,
                onAllowed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddNewProductScreen()),
                  );
                },
              );
            },
          ),
          _buildMenuItem(
            icon: Icons.notifications_none,
            iconColor: const Color(0xFF8B6914),
            iconBackground: const Color(0xFFFFF1C9),
            title: 'Notifications',
            subtitle: 'Alerts, updates, and messages',
            onTap: _openNotifications,
          ),
          _buildMenuItem(
            icon: Icons.logout,
            iconColor: Colors.red.shade600,
            iconBackground: Colors.red.shade50,
            title: 'Log Out',
            subtitle: 'Sign out of your DrsKart account',
            showDivider: false,
            onTap: _logout,
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required Color iconColor,
    required Color iconBackground,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool showDivider = true,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 58),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          border: showDivider
              ? const Border(bottom: BorderSide(color: Color(0xFFEDF0F3), width: 1))
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Icon(icon, size: 18, color: iconColor),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Color(0xFF182230),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF98A2B3),
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: Color(0xFFB4BDC7),
            ),
          ],
        ),
      ),
    );
  }
}
