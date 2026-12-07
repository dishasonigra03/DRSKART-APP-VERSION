import 'package:drskart/chat_negotiation/messages_screen.dart';
import 'package:drskart/website/contact_us_screen.dart';
import 'package:drskart/website/home_screen.dart';
import 'package:flutter/material.dart';

import 'profile_screen.dart';
import 'categories_screen.dart';
import '../buyer_dashboard/my_orders_screen.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../screens/wishlist_screen.dart';
import '../core/auth_guard.dart';
import '../core/seller_guard.dart';
import '../screens/login_screen.dart';
import '../screens/dashboard_overview_screen.dart';
import '../screens/inquiries_screen.dart';
import '../screens/kyc_verification_screen.dart';
import '../screens/service_booking_screen.dart';
import '../screens/support_tickets_screen.dart';
import '../seller_portal/add_new_product_screen.dart';
import '../services/session_manager.dart';
import '../services/auth_service.dart';
import 'about_drskart_screen.dart';

class SideMenuScreen extends StatefulWidget {
  const SideMenuScreen({
    super.key,
  });

  @override
  State<SideMenuScreen> createState() => _SideMenuScreenState();
}

class _SideMenuScreenState extends State<SideMenuScreen> {
  static const Color navy = Color(0xFF24364B);
  static const Color blue = Color(0xFF1265D5);
  static const Color border = Color(0xFFECEFF2);

  // ==========================================================
  // CURRENTLY SELECTED MENU ITEM
  // ==========================================================

  String? _selectedMenu;

  // ==========================================================
  // CLOSE SIDE MENU
  // ==========================================================

  void _closeMenu(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  // ==========================================================
  // PROFILE
  // ==========================================================

  void _openProfile(BuildContext context) {
    Navigator.pop(context);

    if (!SessionManager.isLoggedIn) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProfileScreen(),
        ),
      );
    }
  }

  // ==========================================================
  // HOME
  // ==========================================================

  void _openHome(BuildContext context) {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  // ==========================================================
  // CATEGORIES
  // ==========================================================

  void _openCategories(BuildContext context) {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const CategoriesScreen(),
      ),
    );
  }

  // ==========================================================
  // BUYER DASHBOARD
  // ==========================================================
  // DASHBOARD OVERVIEW
  // ==========================================================

  void _openDashboard(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const DashboardOverviewScreen(),
          ),
        );
      },
      title: 'User Dashboard',
      message: 'Please log in to view your dashboard and metrics.',
    )) return;
  }

  // ==========================================================
  // MY ORDERS
  // ==========================================================

  void _openMyOrders(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const MyOrdersScreen(),
          ),
        );
      },
      title: 'My Orders',
      message: 'Please log in to view and track your orders.',
    )) return;
  }

  // ==========================================================
  // WISHLIST
  // ==========================================================

  void _openWatchlist(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const WishlistScreen(),
          ),
        );
      },
      title: 'Wishlist',
      message: 'Please log in to view your wishlist.',
    )) return;
  }

  // ==========================================================
  // INQUIRIES & RFQs
  // ==========================================================

  void _openInquiries(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const InquiriesScreen(),
          ),
        );
      },
      title: 'Inquiries & Quotations',
      message: 'Please log in to view your inquiries and RFQ requests.',
    )) return;
  }

  // ==========================================================
  // NOTIFICATIONS
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NotificationsScreen(),
          ),
        );
      },
      title: 'Notifications',
      message: 'Please log in to view your notifications.',
    )) return;
  }

  // ==========================================================
  // MESSAGES
  // ==========================================================

  void _openMessages(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const MessagesScreen(),
          ),
        );
      },
      title: 'Messages & Chat',
      message: 'Please log in to chat with sellers and dealers.',
    )) return;
  }

  // ==========================================================
  // BECOME A SELLER / KYC
  // ==========================================================

  void _openbecomeaseller(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const KycVerificationScreen(),
          ),
        );
      },
      title: 'Become a Seller',
      message: 'Please sign in to apply for verified seller access.',
    )) return;
  }

  // ==========================================================
  // SERVICE BOOKING
  // ==========================================================

  void _openServiceBooking(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ServiceBookingScreen(),
          ),
        );
      },
      title: 'Equipment Service',
      message: 'Please sign in to book equipment repair and maintenance.',
    )) return;
  }

  // ==========================================================
  // SUPPORT TICKETS
  // ==========================================================

  void _openSupportTickets(BuildContext context) {
    Navigator.pop(context);

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SupportTicketsScreen(),
          ),
        );
      },
      title: 'Support Tickets',
      message: 'Please sign in to raise and view support tickets.',
    )) return;
  }

  // ==========================================================
  // SELL EQUIPMENT
  // ==========================================================

  void _openSellEquipment(BuildContext context) {
    Navigator.pop(context);

    SellerGuard.checkAndProtect(
      context,
      onAllowed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AddNewProductScreen(),
          ),
        );
      },
    );
  }

  // ==========================================================
  // HELP & SUPPORT
  // ==========================================================

  void _openhelpandsupport(BuildContext context) {
    Navigator.pop(context);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ContactUsScreen(),
      ),
    );
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  void _logout() async {
    // End the current login session in backend and local storage.
    await AuthService.logout();

    if (!mounted) return;

    // Open the LoginScreen directly upon logout.
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  // ==========================================================
  // MENU ITEM ACTION
  // ==========================================================

  void _onMenuItem(
    BuildContext context,
    String title,
  ) {
    // Set selected item before navigating.
    setState(() {
      _selectedMenu = title;
    });

    switch (title) {
      case 'Home':
        _openHome(context);
        break;

      case 'Categories':
        _openCategories(context);
        break;

      case 'Dashboard':
      case 'Dashboard Overview':
      case 'Buyer Dashboard':
        _openDashboard(context);
        break;

      case 'Inquiries':
      case 'Inquiries & RFQs':
      case 'RFQ Requests':
        _openInquiries(context);
        break;

      case 'Messages':
        _openMessages(context);
        break;

      case 'Equipment Service':
        _openServiceBooking(context);
        break;

      case 'Support Tickets':
        _openSupportTickets(context);
        break;

      case 'Become a Seller':
        _openbecomeaseller(context);
        break;

      case 'Sell Equipment':
        _openSellEquipment(context);
        break;

      case 'My Profile':
        _openProfile(context);
        break;

      case 'Help & Support':
      case 'Contact Us':
        _openhelpandsupport(context);
        break;

      case 'About Us':
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AboutDrsKartScreen()),
        );
        break;

      case 'Notifications':
        _openNotifications(context);
        break;

      case 'My Orders':
        _openMyOrders(context);
        break;

      case 'Wishlist':
        _openWatchlist(context);
        break;

      default:
        _closeMenu(context);
        break;
    }
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          // ====================================================
          // OUTSIDE AREA
          // ====================================================

          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                _closeMenu(context);
              },
              child: Container(
                color: Colors.black.withValues(alpha: 0.35),
              ),
            ),
          ),

          // ====================================================
          // SIDE MENU
          // ====================================================

          Align(
            alignment: Alignment.centerLeft,
            child: SafeArea(
              child: Container(
                width: MediaQuery.of(context).size.width < 600
                    ? MediaQuery.of(context).size.width - 55
                    : 324,
                height: double.infinity,
                margin: MediaQuery.of(context).size.width >= 600
                    ? const EdgeInsets.only(
                        left: 15,
                        top: 15,
                        bottom: 15,
                      )
                    : EdgeInsets.zero,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 25,
                      offset: Offset(8, 0),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    // HEADER
                    _buildHeader(context),

                    // PROFILE
                    _buildProfile(context),

                    // MENU
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        child: Column(
                          children: [
                            // HOME
                            _menuItem(
                              context,
                              icon: Icons.home,
                              title: 'Home',
                            ),

                            // CATEGORIES
                            _menuItem(
                              context,
                              icon: Icons.grid_view_rounded,
                              title: 'Categories',
                            ),

                            // DASHBOARD OVERVIEW
                            _menuItem(
                              context,
                              icon: Icons.dashboard_outlined,
                              title: 'Dashboard Overview',
                            ),

                            // INQUIRIES & RFQs
                            _menuItem(
                              context,
                              icon: Icons.chat_outlined,
                              title: 'Inquiries & RFQs',
                            ),

                            // MESSAGES
                            _menuItem(
                              context,
                              icon: Icons.forum_outlined,
                              title: 'Messages',
                            ),

                            // EQUIPMENT SERVICE
                            _menuItem(
                              context,
                              icon: Icons.build_circle_outlined,
                              title: 'Equipment Service',
                            ),

                            // SUPPORT TICKETS
                            _menuItem(
                              context,
                              icon: Icons.support_agent_outlined,
                              title: 'Support Tickets',
                            ),

                            // SELL EQUIPMENT
                            _menuItem(
                              context,
                              icon: Icons.add_circle_outline,
                              title: 'Sell Equipment',
                            ),

                            // BECOME A SELLER
                            _menuItem(
                              context,
                              icon: Icons.verified_user_outlined,
                              title: 'Become a Seller',
                            ),

                            // MY PROFILE
                            _menuItem(
                              context,
                              icon: Icons.person_outline,
                              title: 'My Profile',
                            ),

                            // HELP & CONTACT
                            _menuItem(
                              context,
                              icon: Icons.contact_support_outlined,
                              title: 'Help & Support',
                            ),

                            // ABOUT US
                            _menuItem(
                              context,
                              icon: Icons.info_outline,
                              title: 'About Us',
                            ),
                          ],
                        ),
                      ),
                    ),

                    // LOGOUT
                    _buildLogout(context),

                    // VERSION
                    const SizedBox(
                      height: 25,
                      child: Center(
                        child: Text(
                          'v 1.0.0',
                          style: TextStyle(
                            fontSize: 8,
                            color: Color(0xFF9CA8B3),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 68,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
        ),
        child: Row(
          children: [
            Image.asset(
              'assets/images/drskart_logo.jpg',
              width: 88,
              height: 55,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Row(
                  children: [
                    Icon(
                      Icons.medical_services,
                      color: Color(0xFF19B6B5),
                      size: 22,
                    ),
                    SizedBox(width: 5),
                    Text(
                      'DrsKart',
                      style: TextStyle(
                        color: blue,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                );
              },
            ),
            const Spacer(),
            GestureDetector(
              onTap: () {
                _closeMenu(context);
              },
              child: Container(
                width: 43,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F1FF),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.arrow_back,
                  color: navy,
                  size: 21,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PROFILE
  // ==========================================================

  Widget _buildProfile(BuildContext context) {
    final bool loggedIn = SessionManager.isLoggedIn;
    final user = SessionManager.currentUser;

    return InkWell(
      onTap: () {
        _openProfile(context);
      },
      child: Container(
        height: 79,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
        ),
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: border,
            ),
            bottom: BorderSide(
              color: border,
            ),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: loggedIn ? const Color(0xFFE5F0FF) : const Color(0xFFE0F7F6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                loggedIn ? Icons.person : Icons.login_rounded,
                color: loggedIn ? const Color(0xFF1E5CC8) : const Color(0xFF18B5B5),
                size: 23,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    loggedIn ? (user?.displayName ?? 'User') : 'Login / Sign In',
                    style: const TextStyle(
                      color: Color(0xFF26364A),
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    loggedIn
                        ? (user?.profession?.toLowerCase() == 'hospital admin'
                            ? 'Hospital Management'
                            : (user?.profession ??
                                (user?.role?.toLowerCase() == 'admin' ? 'Healthcare Partner' : user?.role) ??
                                'Buyer'))
                        : 'Tap to access your account',
                    style: TextStyle(
                      color: loggedIn ? const Color(0xFF00A878) : const Color(0xFF71849A),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF9AA8B5),
              size: 19,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // MENU ITEM
  // ==========================================================

  Widget _menuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    int badge = 0,
  }) {
    // Dynamic selection.
    final bool selected = _selectedMenu == title;

    return InkWell(
      onTap: () {
        _onMenuItem(
          context,
          title,
        );
      },
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
        ),

        // Only the currently selected item gets
        // the light blue background.
        color: selected
            ? const Color(0xFFEAF3FF)
            : Colors.transparent,
        child: Row(
          children: [
            SizedBox(
              width: 19,
              child: Icon(
                icon,
                size: 15,
                color: selected
                    ? blue
                    : const Color(0xFF687789),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: selected
                      ? blue
                      : const Color(0xFF3F4B5A),
                  fontWeight: selected
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
            if (badge > 0)
              Container(
                width: 19,
                height: 19,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF4D4D),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '$badge',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            else
              const Icon(
                Icons.chevron_right,
                size: 15,
                color: Color(0xFFB1BBC4),
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // LOGOUT
  // ==========================================================

  Widget _buildLogout(BuildContext context) {
    final bool loggedIn = SessionManager.isLoggedIn;

    return Container(
      height: 62,
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(
            color: border,
          ),
        ),
      ),
      child: InkWell(
        onTap: loggedIn
            ? _logout
            : () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
          ),
          child: Row(
            children: [
              Icon(
                loggedIn ? Icons.logout_rounded : Icons.login_rounded,
                size: 18,
                color: loggedIn ? const Color(0xFFFF3B3B) : navy,
              ),
              const SizedBox(width: 9),
              Text(
                loggedIn ? 'Logout' : 'Sign In / Register',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: loggedIn ? const Color(0xFFFF3B3B) : navy,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}