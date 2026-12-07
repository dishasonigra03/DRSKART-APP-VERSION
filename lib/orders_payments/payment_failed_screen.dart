import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import 'upi_payment_screen.dart';
import 'payment_methods_screen.dart';

class PaymentFailedScreen extends StatelessWidget {
  const PaymentFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },

              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ShoppingCartScreen(),
                  ),
                );
              },

              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),

            // --------------------------------------------------------
            // CONTENT
            // --------------------------------------------------------

            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 128),

                      // ------------------------------------------------
                      // PAYMENT FAILED ICON
                      // ------------------------------------------------

                      Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFE9ED),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFD5252A),
                                width: 3,
                              ),
                            ),
                            child: const Icon(
                              Icons.close,
                              color: Color(0xFFD5252A),
                              size: 22,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // ------------------------------------------------
                      // TITLE
                      // ------------------------------------------------

                      const Text(
                        'Payment Failed!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ------------------------------------------------
                      // DESCRIPTION
                      // ------------------------------------------------

                      const Text(
                        "We couldn't process your payment.\n"
                        'Please try again or use another payment method.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFF858585),
                          fontSize: 11,
                          height: 1.45,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                      const SizedBox(height: 21),

                      // ------------------------------------------------
                      // PAYMENT DETAILS
                      // ------------------------------------------------

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(10),
                          border: Border.all(
                            color: const Color(0xFFE5E5E5),
                            width: 1,
                          ),
                        ),
                        child: const Column(
                          children: [
                            _PaymentRow(
                              title: 'Total Amount',
                              value: '₹ 1,73,46,000',
                            ),
                            SizedBox(height: 11),
                            _PaymentRow(
                              title: 'Payment Method',
                              value: 'UPI',
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 27),

                      // ------------------------------------------------
                      // TRY AGAIN BUTTON
                      // REDIRECTS TO UPI PAYMENT SCREEN
                      // ------------------------------------------------

                      SizedBox(
                        width: double.infinity,
                        height: 39,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const UpiPaymentScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: websiteNavy,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Try Again',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      // ------------------------------------------------
                      // CHANGE PAYMENT METHOD
                      // REDIRECTS TO PAYMENT METHODS SCREEN
                      // ------------------------------------------------

                      SizedBox(
                        width: double.infinity,
                        height: 39,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const PaymentMethodsScreen(),
                              ),
                            );
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: websiteNavy,
                            elevation: 0,
                            padding: EdgeInsets.zero,
                            side: const BorderSide(
                              color: websiteNavy,
                              width: 1,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            'Change Payment Method',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),

            // --------------------------------------------------------
            // EXISTING WEBSITE BOTTOM NAVIGATION
            // --------------------------------------------------------

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// PAYMENT ROW
// ================================================================

class _PaymentRow extends StatelessWidget {
  final String title;
  final String value;

  const _PaymentRow({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF777777),
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}