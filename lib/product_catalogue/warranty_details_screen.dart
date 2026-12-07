import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'availability_screen.dart';
import 'request_quotation_screen.dart';

class WarrantyDetailsScreen extends StatelessWidget {
  const WarrantyDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ==========================================================
            // WEBSITE HEADER
            // ==========================================================

            WebsiteHeader(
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
                    builder: (context) => const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationsScreen(),
                  ),
                );
              },
            ),

            // ==========================================================
            // CONTENT
            // ==========================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  12,
                  10,
                  12,
                  16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ====================================================
                    // PAGE TITLE
                    // ====================================================

                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Warranty Details',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 30,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              _openAvailability(context);
                            },
                            icon: const Icon(
                              Icons.event_available_outlined,
                              size: 13,
                            ),
                            label: const Text(
                              'Check Availability',
                              style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: websiteNavy,
                              side: const BorderSide(
                                color: websiteNavy,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ====================================================
                    // PRODUCT CARD
                    // ====================================================

                    _productCard(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // WARRANTY STATUS
                    // ====================================================

                    _warrantyStatus(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // WARRANTY INFORMATION
                    // ====================================================

                    _warrantyInformation(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // COVERAGE
                    // ====================================================

                    _coverageCard(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // NOT COVERED
                    // ====================================================

                    _notCoveredCard(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // WARRANTY TERMS
                    // ====================================================

                    _termsCard(),

                    const SizedBox(height: 12),

                    // ====================================================
                    // NOTE
                    // ====================================================

                    _noteCard(),

                    const SizedBox(height: 15),

                    // ====================================================
                    // SELLER ACTIONS
                    // ====================================================

                    Padding(
                      padding: const EdgeInsets.fromLTRB(
                        10,
                        6,
                        10,
                        7,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: SizedBox(
                              height: 29,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  _contactSeller(context);
                                },
                                icon: const Icon(
                                  Icons.phone,
                                  size: 12,
                                  color: Colors.white,
                                ),
                                label: const Text(
                                  'Call Seller',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: websiteNavy,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: SizedBox(
                              height: 29,
                              child: ElevatedButton(
                                onPressed: () {
                                  _openQuotation(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: websiteNavy,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  padding: EdgeInsets.zero,
                                ),
                                child: const Text(
                                  'Request Quote',
                                  style: TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                  ),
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
            ),

            // ==========================================================
            // WEBSITE BOTTOM NAVIGATION
            // ==========================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }

  // ==================================================================
  // PRODUCT CARD
  // ==================================================================

  Widget _productCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          // ------------------------------------------------------------
          // PRODUCT IMAGE
          // ------------------------------------------------------------

          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius: BorderRadius.circular(7),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                'assets/images/mri_machine.png',
                width: 52,
                height: 52,
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 9),

          // ------------------------------------------------------------
          // PRODUCT INFORMATION
          // ------------------------------------------------------------

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Siemens MAGNETOM Skyra 3T MRI',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                Text(
                  'Machine',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  '₹ 1,25,00,000',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // WARRANTY STATUS
  // ==================================================================

  Widget _warrantyStatus() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteLightTeal,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: websiteTeal.withValues(alpha: 0.25),
        ),
      ),
      child: const Row(
        children: [
          // ------------------------------------------------------------
          // ICON
          // ------------------------------------------------------------

          Icon(
            Icons.verified_outlined,
            color: websiteTeal,
            size: 23,
          ),

          SizedBox(width: 9),

          // ------------------------------------------------------------
          // STATUS
          // ------------------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Warranty Available',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Seller warranty available for this product.',
                  style: TextStyle(
                    fontSize: 7.5,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // WARRANTY INFORMATION
  // ==================================================================

  Widget _warrantyInformation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        11,
        10,
        9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Warranty Information',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          _infoRow(
            'Warranty Type',
            'Seller Warranty',
          ),

          _infoRow(
            'Warranty Period',
            '12 Months',
          ),

          _infoRow(
            'Warranty Start',
            'From Date of Installation',
          ),

          _infoRow(
            'Warranty Provider',
            'MedEquip Solutions',
          ),

          _infoRow(
            'Service Location',
            'On-site / Service Centre',
            isLast: true,
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // COVERAGE
  // ==================================================================

  Widget _coverageCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        11,
        10,
        10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Warranty Coverage',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          _coverageItem(
            'Parts replacement due to manufacturing defects',
          ),

          _coverageItem(
            'Technical service and troubleshooting',
          ),

          _coverageItem(
            'Labour charges for covered repairs',
          ),

          _coverageItem(
            'Product inspection during warranty period',
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // COVERAGE ITEM
  // ==================================================================

  Widget _coverageItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 7,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.check_circle_outline,
            size: 14,
            color: websiteTeal,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // NOT COVERED
  // ==================================================================

  Widget _notCoveredCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        11,
        10,
        10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Not Covered',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          _notCoveredItem(
            'Damage caused by improper use',
          ),

          _notCoveredItem(
            'Physical or accidental damage',
          ),

          _notCoveredItem(
            'Damage caused by unauthorised modifications',
          ),

          _notCoveredItem(
            'Consumable items and accessories',
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // NOT COVERED ITEM
  // ==================================================================

  Widget _notCoveredItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 7,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.remove_circle_outline,
            size: 14,
            color: websiteTextGrey,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // WARRANTY TERMS
  // ==================================================================

  Widget _termsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        11,
        10,
        10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Warranty Terms',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Warranty coverage is subject to the seller warranty terms and conditions. The buyer should contact the seller for complete warranty documentation, service procedures and claim requirements.',
            style: TextStyle(
              fontSize: 8,
              height: 1.45,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // NOTE
  // ==================================================================

  Widget _noteCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(7),
      ),
      child: const Text(
        'Note: Warranty terms may vary depending on the seller, product condition and installation requirements.',
        style: TextStyle(
          fontSize: 7.5,
          color: websiteTextGrey,
          height: 1.3,
        ),
      ),
    );
  }

  // ==================================================================
  // INFORMATION ROW
  // ==================================================================

  Widget _infoRow(
    String label,
    String value, {
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : 7,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // SELLER ACTIONS
  // ==================================================================

  void _openAvailability(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AvailabilityScreen(
          productName: 'Siemens MAGNETOM Skyra 3T MRI Machine',
          category: 'MRI Machine',
          price: '₹ 1,25,00,000',
          image: 'assets/images/mri_machine.png',
          location: 'Mumbai, Maharashtra',
        ),
      ),
    );
  }

  void _openQuotation(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RequestQuotationScreen(),
      ),
    );
  }

  void _contactSeller(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Contact seller option selected.',
          style: TextStyle(
            fontSize: 10,
          ),
        ),
        backgroundColor: websiteTeal,
        behavior: SnackBarBehavior.floating,
        duration: Duration(
          seconds: 1,
        ),
      ),
    );
  }
}
