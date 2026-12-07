import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import 'upi_payment_screen.dart';
import 'card_payment_screen.dart';
import 'net_banking_screen.dart';

class PaymentMethodsScreen extends StatefulWidget {
  const PaymentMethodsScreen({super.key});

  @override
  State<PaymentMethodsScreen> createState() =>
      _PaymentMethodsScreenState();
}

class _PaymentMethodsScreenState
    extends State<PaymentMethodsScreen> {
  String selectedPayment = '';

  final List<_PaymentMethod> methods = const [
    _PaymentMethod(
      id: 'upi',
      title: 'UPI',
      subtitle: 'Pay using UPI Apps',
      icon: Icons.qr_code_2,
      color: Color(0xFFE8F6EA),
      iconColor: Color(0xFF269B45),
    ),
    _PaymentMethod(
      id: 'card',
      title: 'Credit / Debit Card',
      subtitle:
          'Pay using Visa, Mastercard, Rupay',
      icon: Icons.credit_card,
      color: Color(0xFFEAF2FA),
      iconColor: Color(0xFF0869A5),
    ),
    _PaymentMethod(
      id: 'netbanking',
      title: 'Net Banking',
      subtitle:
          'All major banks supported',
      icon: Icons.account_balance,
      color: Color(0xFFFFF4DD),
      iconColor: Color(0xFFD18A00),
    ),
    _PaymentMethod(
      id: 'emi',
      title: 'EMI / Cards EMI',
      subtitle:
          'Easy monthly installments',
      icon: Icons.payments_outlined,
      color: Color(0xFFF6E9F7),
      iconColor: Color(0xFF9B4AA5),
    ),
    _PaymentMethod(
      id: 'wallet',
      title: 'Wallets',
      subtitle: 'Pay using Wallets',
      icon:
          Icons.account_balance_wallet_outlined,
      color: Color(0xFFE4F7F7),
      iconColor: Color(0xFF18B5B5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ==========================================================
      // WEBSITE HEADER
      // ==========================================================

      appBar: PreferredSize(
        preferredSize:
            const Size.fromHeight(60),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const SideMenuScreen(),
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
          ),
        ),
      ),

      // ==========================================================
      // CONTENT
      // ==========================================================

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildCheckoutProgress(),

                  Padding(
                    padding:
                        EdgeInsets.fromLTRB(
                      12,
                      7,
                      12,
                      2,
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Payment Methods',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                      ),
                  ),

                  const Padding(
                    padding:
                        EdgeInsets.fromLTRB(
                      12,
                      0,
                      12,
                      8,
                    ),
                    child: Text(
                      'Choose a payment option',
                      style: TextStyle(
                        fontSize: 8,
                        color:
                            websiteTextGrey,
                      ),
                    ),
                  ),

                  ...methods.map(
                    _buildPaymentMethod,
                  ),

                  const SizedBox(
                    height: 9,
                  ),

                  _buildSecurityNote(),
                ],
              ),
            ),
          ),

          // ========================================================
          // CONTINUE BUTTON
          // ========================================================

          SafeArea(
            top: false,
            child: Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                10,
                7,
                10,
                7,
              ),
              child: WebsiteBlueButton(
                text: 'Continue',
                onPressed:
                    selectedPayment.isEmpty
                        ? null
                        : _continuePayment,
              ),
            ),
          ),
        ],
      ),

      // ==========================================================
      // WEBSITE BOTTOM NAVIGATION
      // ==========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }

  // ==========================================================
  // DYNAMIC CHECKOUT PROGRESS
  // ==========================================================

  Widget _buildCheckoutProgress() {
    const int currentStep = 3;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        16,
        12,
        16,
        6,
      ),
      child: Column(
        children: [
          Row(
            children: [
              _circle(1, currentStep),
              _line(1, currentStep),

              _circle(2, currentStep),
              _line(2, currentStep),

              _circle(3, currentStep),
              _line(3, currentStep),

              _circle(4, currentStep),
            ],
          ),

          const SizedBox(height: 4),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              _stepLabel(
                'Cart',
                1,
                currentStep,
              ),
              _stepLabel(
                'Address',
                2,
                currentStep,
              ),
              _stepLabel(
                'Payment',
                3,
                currentStep,
              ),
              _stepLabel(
                'Confirm',
                4,
                currentStep,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PROGRESS CIRCLE
  // ==========================================================

  Widget _circle(
    int step,
    int currentStep,
  ) {
    final bool completed =
        step < currentStep;

    final bool active =
        step == currentStep;

    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: completed || active
            ? websiteTeal
            : const Color(0xFFE3E3E3),
        shape: BoxShape.circle,
      ),
      child: Text(
        completed ? '✓' : '$step',
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w700,
          color: completed || active
              ? Colors.white
              : Colors.grey,
        ),
      ),
    );
  }

  // ==========================================================
  // PROGRESS LINE
  // ==========================================================

  Widget _line(
    int beforeStep,
    int currentStep,
  ) {
    final bool completed =
        beforeStep < currentStep;

    return Expanded(
      child: Container(
        height: 1,
        color: completed
            ? websiteTeal
            : websiteBorder,
      ),
    );
  }

  // ==========================================================
  // PROGRESS LABEL
  // ==========================================================

  Widget _stepLabel(
    String label,
    int step,
    int currentStep,
  ) {
    final bool completed =
        step < currentStep;

    final bool active =
        step == currentStep;

    return Text(
      label,
      style: TextStyle(
        fontSize: 7,
        color: completed || active
            ? websiteTeal
            : websiteTextGrey,
      ),
    );
  }

  // ==========================================================
  // PAYMENT METHOD
  // ==========================================================

  Widget _buildPaymentMethod(
    _PaymentMethod method,
  ) {
    final bool selected =
        selectedPayment == method.id;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPayment = method.id;
        });
      },
      child: AnimatedContainer(
        duration:
            const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding:
            const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(8),
          border: Border.all(
            color: selected
                ? websiteTeal
                : websiteBorder,
            width:
                selected ? 1.2 : 1,
          ),
        ),
        child: Row(
          children: [
            // ======================================================
            // COLORED PAYMENT VISUAL
            // ======================================================

            Container(
              width: 31,
              height: 31,
              decoration: BoxDecoration(
                color: method.color,
                borderRadius:
                    BorderRadius.circular(7),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    method.icon,
                    size: 17,
                    color:
                        method.iconColor,
                  ),

                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      width: 4,
                      height: 4,
                      decoration:
                          BoxDecoration(
                        color:
                            method.iconColor,
                        shape:
                            BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 9),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    method.title,
                    style:
                        const TextStyle(
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w700,
                      color:
                          Colors.black87,
                    ),
                  ),

                  const SizedBox(
                    height: 2,
                  ),

                  Text(
                    method.subtitle,
                    style:
                        const TextStyle(
                      fontSize: 7,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            if (selected)
              const Icon(
                Icons.check_circle,
                size: 17,
                color: websiteTeal,
              )
            else
              const Icon(
                Icons.chevron_right,
                size: 17,
                color: websiteTextGrey,
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // SECURITY NOTE
  // ==========================================================

  Widget _buildSecurityNote() {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.center,
      children: const [
        Icon(
          Icons.lock_outline,
          size: 10,
          color: Color(0xFF9A9A9A),
        ),

        SizedBox(width: 3),

        Text(
          'Your payment information is 100% secure with us.',
          style: TextStyle(
            fontSize: 7,
            color: Color(0xFF9A9A9A),
          ),
        ),
      ],
    );
  }

  // ==========================================================
  // CONTINUE PAYMENT
  // ==========================================================

  void _continuePayment() {
    switch (selectedPayment) {
      // ========================================================
      // UPI
      // ========================================================

      case 'upi':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const UpiPaymentScreen(),
          ),
        );
        break;

      // ========================================================
      // CARD
      // ========================================================

      case 'card':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const CardPaymentScreen(),
          ),
        );
        break;

      // ========================================================
      // NET BANKING
      // ========================================================

      case 'netbanking':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                const NetBankingScreen(),
          ),
        );
        break;

      // ========================================================
      // EMI
      // ========================================================

      case 'emi':
        _showComingSoon(
          'EMI payment option will be available soon.',
        );
        break;

      // ========================================================
      // WALLET
      // ========================================================

      case 'wallet':
        _showComingSoon(
          'Wallet payment option will be available soon.',
        );
        break;
    }
  }

  // ==========================================================
  // COMING SOON
  // ==========================================================

  void _showComingSoon(
    String message,
  ) {
    ScaffoldMessenger.of(context)
        .hideCurrentSnackBar();

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 10,
          ),
        ),
        backgroundColor:
            websiteNavy,
        behavior:
            SnackBarBehavior.floating,
        duration:
            const Duration(seconds: 2),
      ),
    );
  }
}

// ======================================================================
// PAYMENT METHOD MODEL
// ======================================================================

class _PaymentMethod {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color iconColor;

  const _PaymentMethod({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.iconColor,
  });
}
