import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  State<PrivacyPolicyScreen> createState() =>
      _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState
    extends State<PrivacyPolicyScreen> {
  final List<bool> _expandedSections = [
    true,
    true,
    true,
    true,
  ];

  final List<Map<String, String>> _sections = [
    {
      'title': '1. Information We Collect',
      'description':
          'We collect personal information such as name, email, phone number, business details, and transaction information.',
      'details':
          'The information you provide may be used to create and manage your account, respond to enquiries, process requests, and support transactions. Please avoid sharing unnecessary sensitive personal information.',
    },
    {
      'title': '2. How We Use Information',
      'description':
          'We use your information to provide and improve our services, process transactions, and communicate with you.',
      'details':
          'Information may be used to manage product enquiries, quotation requests, customer support, account-related notifications, and platform operations. Any additional use should be explained in the applicable privacy notice.',
    },
    {
      'title': '3. Data Security',
      'description':
          'We aim to use appropriate security measures to protect your data from unauthorized access or disclosure.',
      'details':
          'No online system can guarantee absolute security. Access controls, secure development practices, and appropriate safeguards should be applied to protect information. Users should keep their passwords and account credentials confidential.',
    },
    {
      'title': '4. Your Rights',
      'description':
          'You may request access to, correction of, or deletion of your personal information, subject to applicable law.',
      'details':
          'Contact the platform privacy team to ask about your information, request a correction, or raise a privacy concern. Requests may require verification and may be subject to legal or operational retention requirements.',
    },
  ];

  // Replace this placeholder with your actual support email.
  static const String privacySupportEmail =
      'support@drskart.com';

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
  // PRIVACY SUPPORT
  // ============================================================

  Future<void> _contactPrivacySupport() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: privacySupportEmail,
      queryParameters: {
        'subject': 'DrsKart Privacy Enquiry',
        'body':
            'Hello DrsKart Support,\n\n'
            'I have a question regarding the Privacy Policy.\n\n',
      },
    );

    try {
      final bool launched = await launchUrl(emailUri);

      if (!launched && mounted) {
        _showMessage(
          'Unable to open an email app. Please contact support directly.',
        );
      }
    } catch (_) {
      if (mounted) {
        _showMessage(
          'Unable to open an email app on this device.',
        );
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontSize: 12),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============================================================
  // PRIVACY SECTION
  // ============================================================

  Widget _privacySection(int index) {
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
                _expandedSections[index] =
                    !_expandedSections[index];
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
                    'Privacy Policy',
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
              'At DrsKart, we value your privacy and are committed to protecting your personal information.',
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

            // PRIVACY SECTIONS

            ...List.generate(
              _sections.length,
              (index) => _privacySection(index),
            ),

            const SizedBox(height: 8),

            // CONTACT SUPPORT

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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Questions about your privacy?',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Contact our support team for assistance with privacy-related enquiries.',
                    style: TextStyle(
                      fontSize: 10,
                      height: 1.5,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _contactPrivacySupport,
                      icon: const Icon(
                        Icons.email_outlined,
                        size: 16,
                      ),
                      label: const Text(
                        'Contact Privacy Support',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: websiteNavy,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          vertical: 11,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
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
