import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/notifications_sheet.dart';
import 'deal_funnel_screen.dart';
import 'fraud_reports_screen.dart';
import 'hero_banners_screen.dart';
import 'kyc_applications_screen.dart';
import 'listings_categories_screen.dart';
import 'overview_screen.dart';
import 'promotions_screen.dart';
import 'security_screen.dart';
import 'services_screen.dart';
import 'tickets_screen.dart';
import 'users_screen.dart';

class _NavItem {
  final String label;
  final IconData icon;
  final String? badgeKey;

  const _NavItem(this.label, this.icon, {this.badgeKey});
}

const List<_NavItem> _navItems = [
  _NavItem('Overview', Icons.dashboard_outlined),
  _NavItem('Hero Carousel', Icons.view_carousel_outlined),
  _NavItem('Promotions', Icons.auto_awesome_outlined, badgeKey: 'pendingPromotions'),
  _NavItem('KYC Applications', Icons.verified_user_outlined, badgeKey: 'pendingKyc'),
  _NavItem('Support Tickets', Icons.support_agent_outlined, badgeKey: 'openTickets'),
  _NavItem('Fraud Reports', Icons.report_gmailerrorred_outlined),
  _NavItem('Service Bookings', Icons.build_outlined),
  _NavItem('Deal Funnel', Icons.trending_up),
  _NavItem('Manage Users', Icons.people_outline),
  _NavItem('Security & IPs', Icons.security_outlined),
  _NavItem('Listings & Categories', Icons.inventory_2_outlined),
];

class AdminShellScreen extends StatefulWidget {
  const AdminShellScreen({super.key});

  @override
  State<AdminShellScreen> createState() => _AdminShellScreenState();
}

class _AdminShellScreenState extends State<AdminShellScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AuthProvider>().refreshDashboardBadges();
      }
    });
  }

  int _badgeCount(AuthProvider auth, String? key) {
    final s = auth.cachedStats;
    if (s == null || key == null) return 0;
    switch (key) {
      case 'pendingPromotions':
        return s.pendingPromotions;
      case 'pendingKyc':
        return s.pendingKyc;
      case 'openTickets':
        return s.openTickets;
      default:
        return 0;
    }
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return OverviewScreen(onNavigateTab: (i) => setState(() => _selectedIndex = i));
      case 1:
        return const HeroBannersScreen();
      case 2:
        return const PromotionsScreen();
      case 3:
        return const KycApplicationsScreen();
      case 4:
        return const TicketsScreen();
      case 5:
        return const FraudReportsScreen();
      case 6:
        return const ServicesScreen();
      case 7:
        return const DealFunnelScreen();
      case 8:
        return const UsersScreen();
      case 9:
        return const SecurityScreen();
      case 10:
        return const ListingsCategoriesScreen();
      default:
        return OverviewScreen(onNavigateTab: (i) => setState(() => _selectedIndex = i));
    }
  }

  Future<void> _openNotifications() async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => const NotificationsSheet(),
    );
  }

  Future<void> _openMarketplace() async {
    final url = Uri.tryParse(context.read<AuthProvider>().marketplaceUrl);
    if (url != null) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final isWide = MediaQuery.of(context).size.width >= 900;
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppColors.violet,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.verified_user, color: Colors.white, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _navItems[_selectedIndex].label,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: _openNotifications,
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: 'Backend Connectivity',
            onPressed: () => showServerConfigDialog(context),
            icon: const Icon(Icons.dns_outlined),
          ),
          if (isWide)
            TextButton.icon(
              onPressed: () async {
                final ok = await showConfirmDialog(
                  context,
                  title: 'Sign Out',
                  message: 'End your 2FA admin session?',
                  confirmLabel: 'Sign Out',
                );
                if (ok && mounted) await auth.logout();
              },
              icon: const Icon(Icons.logout, size: 18, color: AppColors.red),
              label: const Text('Sign Out', style: TextStyle(color: AppColors.red)),
            ),
        ],
      ),
      drawer: isWide
          ? null
          : Drawer(
              backgroundColor: AppColors.bg900,
              child: _SidebarContent(
                selectedIndex: _selectedIndex,
                userName: user?.displayName ?? 'Admin',
                userContact: user?.email ?? user?.phone ?? '',
                auth: auth,
                badgeCount: _badgeCount,
                onSelect: (i) {
                  setState(() => _selectedIndex = i);
                  Navigator.of(context).pop();
                },
                onOpenMarketplace: _openMarketplace,
                onLogout: () async {
                  Navigator.of(context).pop();
                  await auth.logout();
                },
              ),
            ),
      body: Row(
        children: [
          if (isWide)
            SizedBox(
              width: 256,
              child: Material(
                color: AppColors.bg900,
                child: Container(
                  decoration: const BoxDecoration(
                    border: Border(right: BorderSide(color: AppColors.border800)),
                  ),
                  child: _SidebarContent(
                    selectedIndex: _selectedIndex,
                    userName: user?.displayName ?? 'Admin',
                    userContact: user?.email ?? user?.phone ?? '',
                    auth: auth,
                    badgeCount: _badgeCount,
                    onSelect: (i) => setState(() => _selectedIndex = i),
                    onOpenMarketplace: _openMarketplace,
                    onLogout: () => auth.logout(),
                  ),
                ),
              ),
            ),
          Expanded(child: _buildBody()),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              backgroundColor: AppColors.bg900,
              indicatorColor: AppColors.violet.withValues(alpha: 0.25),
              selectedIndex: const [0, 3, 2, 4, 8].contains(_selectedIndex)
                  ? const [0, 3, 2, 4, 8].indexOf(_selectedIndex)
                  : 0,
              onDestinationSelected: (idx) {
                const map = [0, 3, 2, 4, 8];
                setState(() => _selectedIndex = map[idx]);
              },
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: 'Overview',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: _badgeCount(auth, 'pendingKyc') > 0,
                    label: Text('${_badgeCount(auth, 'pendingKyc')}'),
                    child: const Icon(Icons.verified_user_outlined),
                  ),
                  label: 'KYC',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: _badgeCount(auth, 'pendingPromotions') > 0,
                    label: Text('${_badgeCount(auth, 'pendingPromotions')}'),
                    child: const Icon(Icons.auto_awesome_outlined),
                  ),
                  label: 'Promos',
                ),
                NavigationDestination(
                  icon: Badge(
                    isLabelVisible: _badgeCount(auth, 'openTickets') > 0,
                    label: Text('${_badgeCount(auth, 'openTickets')}'),
                    child: const Icon(Icons.support_agent_outlined),
                  ),
                  label: 'Tickets',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.people_outline),
                  label: 'Users',
                ),
              ],
            ),
    );
  }
}

class _SidebarContent extends StatelessWidget {
  final int selectedIndex;
  final String userName;
  final String userContact;
  final AuthProvider auth;
  final int Function(AuthProvider, String?) badgeCount;
  final ValueChanged<int> onSelect;
  final VoidCallback onOpenMarketplace;
  final VoidCallback onLogout;

  const _SidebarContent({
    required this.selectedIndex,
    required this.userName,
    required this.userContact,
    required this.auth,
    required this.badgeCount,
    required this.onSelect,
    required this.onOpenMarketplace,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border800)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.violet.withValues(alpha: 0.25),
                  child: Text(
                    userName.isNotEmpty ? userName[0].toUpperCase() : 'A',
                    style: const TextStyle(
                        color: AppColors.violetLight, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userName,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14)),
                      Text(
                        userContact,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: Text(
                    'MANAGEMENT',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMuted,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                ...List.generate(_navItems.length, (i) {
                  final item = _navItems[i];
                  final active = i == selectedIndex;
                  final count = badgeCount(auth, item.badgeKey);
                  return ListTile(
                    dense: true,
                    selected: active,
                    selectedTileColor: AppColors.violet.withValues(alpha: 0.16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    leading: Icon(
                      item.icon,
                      size: 19,
                      color: active ? AppColors.violetLight : AppColors.textSecondary,
                    ),
                    title: Text(
                      item.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active ? AppColors.violetLight : AppColors.textSecondary,
                      ),
                    ),
                    trailing: count > 0
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.amber,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '$count',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          )
                        : null,
                    onTap: () => onSelect(i),
                  );
                }),
                const Divider(height: 24),
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.open_in_new,
                      size: 19, color: AppColors.textSecondary),
                  title: const Text('Open Marketplace',
                      style: TextStyle(
                          fontSize: 13, color: AppColors.textSecondary)),
                  onTap: onOpenMarketplace,
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.border800)),
            ),
            child: ListTile(
              dense: true,
              leading: const Icon(Icons.logout, size: 19, color: AppColors.red),
              title: const Text('Sign Out',
                  style: TextStyle(
                      fontSize: 13,
                      color: AppColors.red,
                      fontWeight: FontWeight.w600)),
              onTap: onLogout,
            ),
          ),
        ],
      ),
    );
  }
}
