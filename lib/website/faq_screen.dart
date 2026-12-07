import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  final List<String> questions = [
    'How can I buy equipment on DrsKart?',
    'Is the equipment quality verified?',
    'Can I sell my used equipment?',
    'How do I become a verified seller?',
    'What payment methods are accepted?',
    'How is delivery handled?',
    'Can I return the equipment?',
    'How is my data protected?',
  ];

  final List<String> answers = [
    'Browse the equipment categories, select a product, review its details, and contact the seller or submit a quotation request to discuss pricing and availability.',
    'Review the product details and seller information before purchasing. Verification and inspection options may vary by listing. Contact the seller to confirm the equipment condition and available documentation.',
    'Yes. You can list used medical equipment by providing its details, condition, images, and asking price. Seller registration and listing features depend on the available platform functionality.',
    'Create a seller account and provide the required business and verification documents. The verification process and requirements should be confirmed with DrsKart support.',
    'Available payment methods depend on the seller and transaction arrangements. Contact the seller to confirm payment options and terms before placing an order.',
    'Delivery arrangements, shipping charges, and delivery timelines should be confirmed with the seller before purchase. Special handling may be required for large medical equipment.',
    'Return eligibility depends on the seller return policy and the terms agreed upon before purchase. Confirm the return conditions and warranty details before placing an order.',
    'Keep your account credentials private and share personal information only through appropriate channels. Review the platform privacy policy for details about data collection, use, and protection.',
  ];

  int? opened;

  // ================================================================
  // HEADER NAVIGATION
  // ================================================================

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

  // ================================================================
  // FAQ ITEM
  // ================================================================

  Widget _buildFaqItem(int index) {
    final bool isOpen = opened == index;

    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: [
          ListTile(
            dense: true,
            title: Text(
              questions[index],
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
            trailing: Icon(
              isOpen
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
              size: 19,
              color: websiteTextGrey,
            ),
            onTap: () {
              setState(() {
                opened = isOpen ? null : index;
              });
            },
          ),

          // EXPANDABLE ANSWER

          AnimatedCrossFade(
            firstChild: const SizedBox(
              width: double.infinity,
            ),
            secondChild: Padding(
              padding: const EdgeInsets.fromLTRB(
                12,
                0,
                12,
                12,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  answers[index],
                  style: const TextStyle(
                    fontSize: 10,
                    height: 1.4,
                    color: websiteTextGrey,
                  ),
                ),
              ),
            ),
            crossFadeState: isOpen
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 220),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // BUILD
  // ================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // FAQ HEADING

          Padding(
            padding: const EdgeInsets.fromLTRB(
              8,
              8,
              12,
              0,
            ),
            child: SizedBox(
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
                    'FAQ',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // FAQ LIST

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
              ),
              itemCount: questions.length,
              itemBuilder: (context, index) {
                return _buildFaqItem(index);
              },
            ),
          ),
        ],
      ),

      // SHARED WEBSITE BOTTOM NAVIGATION

      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}
