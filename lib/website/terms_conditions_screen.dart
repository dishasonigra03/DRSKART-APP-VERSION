import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({super.key});

  @override
  State<TermsConditionsScreen> createState() =>
      _TermsConditionsScreenState();
}

class _TermsConditionsScreenState
    extends State<TermsConditionsScreen> {
  final List<bool> _expandedSections = [
    true,
    true,
    true,
    true,
  ];

  final List<Map<String, String>> _sections = [
    {
      'title': '1. Use of Platform',
      'description':
          'You must be at least 18 years old to use DrsKart. You agree to use the platform only for lawful purposes.',
      'details':
          'You must comply with applicable laws and regulations when accessing the platform. You must not misuse the service, interfere with its operation, or provide misleading information. Access to particular features may be subject to additional requirements.',
    },
    {
      'title': '2. User Accounts',
      'description':
          'You are responsible for maintaining the confidentiality of your account credentials and providing accurate information.',
      'details':
          'Keep your login details secure and notify the platform if you suspect unauthorized access. You are responsible for activity carried out through your account, subject to applicable law. Account information should be kept accurate and updated when necessary.',
    },
    {
      'title': '3. Buying & Selling',
      'description':
          'All listings must be accurate and genuine. DrsKart is not responsible for the quality or legality of equipment listed by users.',
      'details':
          'Buyers should verify product specifications, condition, pricing, seller credentials, warranty, delivery arrangements, and payment terms before completing a transaction. Sellers should ensure their listings and supporting documents are accurate and that they have the right to offer the listed equipment. Any platform verification should not be treated as a substitute for independent due diligence.',
    },
    {
      'title': '4. Limitation of Liability',
      'description':
          'The platform is provided subject to applicable law and the terms governing its use.',
      'details':
          'To the extent permitted by applicable law, DrsKart may limit responsibility for indirect or consequential losses arising from platform use. Nothing in these terms excludes liability that cannot legally be excluded. Buyers and sellers should resolve transaction-specific arrangements directly and retain relevant records.',
    },
  ];

  // ============================================================
  // HEADER NAVIGATION
  // ============================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // TERMS SECTION
  // ============================================================

  Widget _termsSection(int index) {
    final Map<String, String> section = _sections[index];
    final bool isExpanded = _expandedSections[index];

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(7),
            onTap: () {
              setState(() {
                _expandedSections[index] = !isExpanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 12,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      section['title']!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    size: 20,
                    color: websiteTextGrey,
                  ),
                ],
              ),
            ),
          ),

          // EXPANDABLE DESCRIPTION

          AnimatedCrossFade(
            firstChild: const SizedBox(
              width: double.infinity,
            ),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                0,
                10,
                12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    section['description']!,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.5,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    section['details']!,
                    style: const TextStyle(
                      fontSize: 10,
                      height: 1.5,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),
            crossFadeState: isExpanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // HEADER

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

      // BODY

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          12,
          18,
          12,
          25,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PAGE TITLE

            SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () {
                        Navigator.maybePop(context);
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 18,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Terms & Conditions',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 6),

            // EFFECTIVE DATE

            const Center(
              child: Text(
                'Effective Date: 01 May 2024',
                style: TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // INTRODUCTION

            const Text(
              'Welcome to DrsKart. By using our platform, you agree to the following terms and conditions.',
              style: TextStyle(
                fontSize: 10,
                height: 1.5,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 18),

            // EXPAND / COLLAPSE ALL

            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  final bool expandAll =
                      _expandedSections.any((value) => !value);

                  setState(() {
                    for (int i = 0;
                        i < _expandedSections.length;
                        i++) {
                      _expandedSections[i] = expandAll;
                    }
                  });
                },
                child: Text(
                  _expandedSections.every((value) => value)
                      ? 'Collapse All'
                      : 'Expand All',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: websiteBlue,
                  ),
                ),
              ),
            ),

            // TERMS SECTIONS

            ...List.generate(
              _sections.length,
              (index) => _termsSection(index),
            ),

            const SizedBox(height: 8),

            // INFORMATION NOTE

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: websiteTeal.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(7),
                border: Border.all(
                  color: websiteTeal.withValues(alpha: 0.18),
                ),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    size: 18,
                    color: websiteTeal,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Please review these terms carefully before using DrsKart. Transaction-specific terms, applicable policies, and legal requirements may also apply.',
                      style: TextStyle(
                        fontSize: 10,
                        height: 1.5,
                        color: websiteTextGrey,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION

      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}
