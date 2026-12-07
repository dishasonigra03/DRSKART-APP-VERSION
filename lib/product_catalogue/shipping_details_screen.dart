import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
class ShippingDetailsScreen extends StatelessWidget {
  const ShippingDetailsScreen({super.key});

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
                  14,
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
                        const Text(
                          'Shipping Details',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 9),

                    // ====================================================
                    // PRODUCT SUMMARY
                    // ====================================================

                    _productSummary(),

                    const SizedBox(height: 10),

                    // ====================================================
                    // DELIVERY INFORMATION
                    // ====================================================

                    _deliveryInformation(),

                    const SizedBox(height: 1),

                    // ====================================================
                    // ADDITIONAL CHARGES
                    // ====================================================

                    _additionalCharges(),

                    const SizedBox(height: 8),

                    // ====================================================
                    // DELIVERY NOTE
                    // ====================================================

                    _deliveryNote(),

                    const SizedBox(height: 78),

                    // ====================================================
                    // BOTTOM ACTION BUTTONS
                    // ====================================================

                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 36,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                _callSeller(context);
                              },
                              icon: const Icon(
                                Icons.phone,
                                size: 14,
                              ),
                              label: const Text(
                                'Call Seller',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: websiteNavy,
                                side: const BorderSide(
                                  color: websiteTeal,
                                ),
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(7),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 5),

                        Expanded(
                          child: SizedBox(
                            height: 36,
                            child: ElevatedButton(
                              onPressed: () {
                                _requestQuote(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: websiteTeal,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(7),
                                ),
                              ),
                              child: const Text(
                                'Request Quote',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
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
  // PRODUCT SUMMARY
  // ==================================================================

  Widget _productSummary() {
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
          // PRODUCT IMAGE / BRAND
          // ------------------------------------------------------------

          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Text(
              'Skyra',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: websiteTeal,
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
  // DELIVERY INFORMATION
  // ==================================================================

  Widget _deliveryInformation() {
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
          // ------------------------------------------------------------
          // SECTION TITLE
          // ------------------------------------------------------------

          const Row(
            children: [
              Text(
                '🚚',
                style: TextStyle(
                  fontSize: 10,
                ),
              ),
              SizedBox(width: 3),
              Text(
                'Delivery Information',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
            ],
          ),

          const SizedBox(height: 9),

          // ------------------------------------------------------------
          // DELIVERY TYPE
          // ------------------------------------------------------------

          _informationRow(
            'Delivery Type',
            'Freight / Logistics',
          ),

          // ------------------------------------------------------------
          // SHIPPING FROM
          // ------------------------------------------------------------

          _informationRow(
            'Shipping From',
            'Mumbai, Maharashtra',
          ),

          // ------------------------------------------------------------
          // SHIPPING TO
          // ------------------------------------------------------------

          _informationRow(
            'Shipping To',
            'All India',
          ),

          // ------------------------------------------------------------
          // ESTIMATED DELIVERY
          // ------------------------------------------------------------

          _informationRow(
            'Estimated Delivery',
            '7 – 10 Working Days',
          ),

          // ------------------------------------------------------------
          // PACKAGING
          // ------------------------------------------------------------

          _informationRow(
            'Packaging',
            'Wooden Crate / Secure Packing',
          ),

          // ------------------------------------------------------------
          // TRANSIT INSURANCE
          // ------------------------------------------------------------

          _informationRow(
            'Transit Insurance',
            'Available (Optional)',
            isLast: true,
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // ADDITIONAL CHARGES
  // ==================================================================

  Widget _additionalCharges() {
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
            'Additional Charges',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          // ------------------------------------------------------------
          // GST
          // ------------------------------------------------------------

          _informationRow(
            'GST',
            '18%',
          ),

          // ------------------------------------------------------------
          // LOGISTICS
          // ------------------------------------------------------------

          _informationRow(
            'Logistics Charges',
            '₹ 45,000',
          ),

          // ------------------------------------------------------------
          // INSTALLATION
          // ------------------------------------------------------------

          _informationRow(
            'Installation Charges',
            '₹ 25,000',
          ),

          // ------------------------------------------------------------
          // INSURANCE
          // ------------------------------------------------------------

          _informationRow(
            'Insurance (Optional)',
            '₹ 15,000 – ₹ 25,000',
            isLast: true,
          ),
        ],
      ),
    );
  }

  // ==================================================================
  // INFORMATION ROW
  // ==================================================================

  Widget _informationRow(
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
  // DELIVERY NOTE
  // ==================================================================

  Widget _deliveryNote() {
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
        'Note: Delivery timeline may vary depending on your location.',
        style: TextStyle(
          fontSize: 7.5,
          color: websiteTextGrey,
        ),
      ),
    );
  }

  // ==================================================================
  // CALL SELLER
  // ==================================================================

  void _callSeller(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Calling seller...',
          style: TextStyle(
            fontSize: 10,
          ),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: Duration(
          seconds: 1,
        ),
      ),
    );
  }

  // ==================================================================
  // REQUEST QUOTE
  // ==================================================================

  void _requestQuote(BuildContext context) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Quote request started.',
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