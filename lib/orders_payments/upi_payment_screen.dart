import 'package:flutter/material.dart';

import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

// ================================================================
// UPI PAYMENT SCREEN
// ================================================================

class UpiPaymentScreen extends StatefulWidget {
  final String amount;

  const UpiPaymentScreen({
    super.key,
    this.amount = '₹ 1,73,46,000',
  });

  @override
  State<UpiPaymentScreen> createState() =>
      _UpiPaymentScreenState();
}

class _UpiPaymentScreenState extends State<UpiPaymentScreen> {
  String? selectedApp;

  // ============================================================
  // UPI APPS
  // ============================================================

  final List<_UpiApp> apps = const [
    _UpiApp(
      name: 'Google Pay',
      color: Color(0xFF4285F4),
      lightColor: Color(0xFFEAF2FF),
      icon: 'G',
    ),
    _UpiApp(
      name: 'PhonePe',
      color: Color(0xFF673AB7),
      lightColor: Color(0xFFF1EAFF),
      icon: 'P',
    ),
    _UpiApp(
      name: 'Paytm',
      color: Color(0xFF00AEEF),
      lightColor: Color(0xFFE7F8FF),
      icon: 'P',
    ),
    _UpiApp(
      name: 'BHIM',
      color: Color(0xFF149BD7),
      lightColor: Color(0xFFE8F7FF),
      icon: 'B',
    ),
    _UpiApp(
      name: 'Amazon Pay',
      color: Color(0xFFFF9900),
      lightColor: Color(0xFFFFF3E0),
      icon: 'A',
    ),
    _UpiApp(
      name: 'Other UPI Apps',
      color: Color(0xFF7E57C2),
      lightColor: Color(0xFFF0E9FF),
      icon: '...',
    ),
  ];

  // ============================================================
  // MENU NAVIGATION
  // ============================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ============================================================
  // CART NAVIGATION
  // ============================================================

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ============================================================
  // NOTIFICATION NAVIGATION
  // ============================================================

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // SELECT UPI APP
  // ============================================================

  void _selectApp(String name) {
    setState(() {
      selectedApp = name;
    });

    if (name == 'Other UPI Apps') {
      _showOtherApps();
      return;
    }

    _showPaymentConfirmation(name);
  }

  // ============================================================
  // OTHER UPI APPS
  // ============================================================

  void _showOtherApps() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              18,
              20,
              20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Other UPI Apps',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 15),

                _bottomApp(
                  'CRED',
                  Colors.black,
                  const Color(0xFFF1F1F1),
                  sheetContext,
                ),

                _bottomApp(
                  'WhatsApp Pay',
                  Colors.green,
                  const Color(0xFFE9F9EF),
                  sheetContext,
                ),

                _bottomApp(
                  'Mobikwik',
                  Colors.blue,
                  const Color(0xFFEAF3FF),
                  sheetContext,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ============================================================
  // OTHER UPI APP ITEM
  // ============================================================

  Widget _bottomApp(
    String title,
    Color color,
    Color lightColor,
    BuildContext sheetContext,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 7,
      ),
      decoration: BoxDecoration(
        color: lightColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),

        leading: CircleAvatar(
          radius: 18,
          backgroundColor: color,
          child: const Icon(
            Icons.account_balance_wallet_outlined,
            color: Colors.white,
            size: 18,
          ),
        ),

        title: Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: websiteNavy,
          ),
        ),

        trailing: const Icon(
          Icons.chevron_right,
          size: 20,
          color: websiteTeal,
        ),

        onTap: () {
          Navigator.pop(sheetContext);

          if (!mounted) {
            return;
          }

          setState(() {
            selectedApp = title;
          });

          _showPaymentConfirmation(title);
        },
      ),
    );
  }

  // ============================================================
  // PAYMENT CONFIRMATION
  // ============================================================

  void _showPaymentConfirmation(String app) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),

          title: const Text(
            'Confirm Payment',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          content: Text(
            'Continue payment of ${widget.amount} using $app?',
            style: const TextStyle(
              fontSize: 12,
              color: websiteTextGrey,
            ),
          ),

          actions: [
            // ======================================================
            // CANCEL
            // ======================================================

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: websiteTextGrey,
                ),
              ),
            ),

            // ======================================================
            // PAY NOW
            // ======================================================

            ElevatedButton(
              onPressed: () {
                // Close dialog first.
                Navigator.pop(dialogContext);

                // Make sure the UPI screen is still mounted.
                if (!mounted) {
                  return;
                }

                // ==================================================
                // GO TO ORDER SUCCESS
                //
                // IMPORTANT:
                // We use PUSH, not POP.
                // The selected app is also passed.
                // ==================================================

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => OrderSuccessScreen(
                      paymentMethod: 'UPI - $app',
                      amount: widget.amount,
                    ),
                  ),
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),

              child: const Text(
                'Pay Now',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // BUILD UPI SCREEN
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),

      // ==========================================================
      // WEBSITE HEADER
      // ==========================================================

      appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: () {
          _openSideMenu();
        },

        onCart: () {
          _openCart();
        },

        onNotification: () {
          _openNotifications();
        },
      ),
    ),
  ),
),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        top: false,

        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            14,
            12,
            14,
            20,
          ),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              // ====================================================
              // TITLE
              // ====================================================

              const Text(
                'UPI Payment',

                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                'Choose your preferred UPI app',

                style: TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 12),

              // ====================================================
              // AMOUNT CARD
              // ====================================================

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9),

                  border: Border.all(
                    color: websiteBorder,
                  ),
                ),

                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,

                      decoration: BoxDecoration(
                        color: websiteLightTeal,
                        borderRadius:
                            BorderRadius.circular(8),
                      ),

                      child: const Icon(
                        Icons.account_balance_wallet_outlined,
                        color: websiteTeal,
                        size: 20,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [
                          const Text(
                            'TOTAL AMOUNT',

                            style: TextStyle(
                              fontSize: 7,
                              color: websiteTextGrey,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 3),

                          Text(
                            widget.amount,

                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.w800,
                              color: websiteNavy,
                            ),
                          ),
                        ],
                      ),
                    ),

                    TextButton(
                      onPressed: _showAmountDetails,

                      child: const Text(
                        'Details ›',

                        style: TextStyle(
                          fontSize: 9,
                          color: websiteTeal,
                          fontWeight:
                              FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ====================================================
              // PAY USING UPI
              // ====================================================

              Row(
                children: [
                  Container(
                    width: 4,
                    height: 18,

                    decoration: BoxDecoration(
                      color: websiteTeal,
                      borderRadius:
                          BorderRadius.circular(4),
                    ),
                  ),

                  const SizedBox(width: 7),

                  const Text(
                    'Pay using UPI',

                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 9),

              // ====================================================
              // UPI OPTIONS
              // ====================================================

              ...apps.map(
                (app) => _UpiOption(
                  app: app,
                  selected:
                      selectedApp == app.name,
                  onTap: () {
                    _selectApp(app.name);
                  },
                ),
              ),

              const SizedBox(height: 10),

              // ====================================================
              // SECURITY MESSAGE
              // ====================================================

              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 12,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xFFEAF8F5),
                  borderRadius:
                      BorderRadius.circular(9),

                  border: Border.all(
                    color: const Color(0xFFCBEDE6),
                  ),
                ),

                child: const Row(
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: 16,
                      color: websiteTeal,
                    ),

                    SizedBox(width: 7),

                    Expanded(
                      child: Text(
                        'Your payment is protected with secure UPI encryption.',

                        style: TextStyle(
                          fontSize: 8,
                          color: websiteNavy,
                          fontWeight:
                              FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  '🔒 Secure payments powered by UPI',

                  style: TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // ==========================================================
      // BOTTOM NAVIGATION
      // ==========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ============================================================
  // AMOUNT DETAILS
  // ============================================================

  void _showAmountDetails() {
    showModalBottomSheet(
      context: context,

      backgroundColor: Colors.white,

      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),

      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            20,
            20,
            20,
            25,
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [
              const Text(
                'Payment Details',

                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 18),

              _detailRow(
                'Product Amount',
                widget.amount,
              ),

              _detailRow(
                'Delivery Charges',
                '₹ 0',
              ),

              const Divider(
                height: 22,
                color: websiteBorder,
              ),

              _detailRow(
                'Total Amount',
                widget.amount,
                bold: true,
              ),
            ],
          ),
        );
      },
    );
  }

  // ============================================================
  // DETAIL ROW
  // ============================================================

  Widget _detailRow(
    String title,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),

      child: Row(
        children: [
          Expanded(
            child: Text(
              title,

              style: const TextStyle(
                fontSize: 11,
                color: websiteTextGrey,
              ),
            ),
          ),

          Text(
            value,

            style: TextStyle(
              fontSize: bold ? 13 : 11,

              fontWeight: bold
                  ? FontWeight.w800
                  : FontWeight.w500,

              color: bold
                  ? websiteTeal
                  : websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// UPI APP MODEL
// ================================================================

class _UpiApp {
  final String name;
  final Color color;
  final Color lightColor;
  final String icon;

  const _UpiApp({
    required this.name,
    required this.color,
    required this.lightColor,
    required this.icon,
  });
}

// ================================================================
// UPI OPTION
// ================================================================

class _UpiOption extends StatelessWidget {
  final _UpiApp app;
  final bool selected;
  final VoidCallback onTap;

  const _UpiOption({
    required this.app,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(
          milliseconds: 180,
        ),

        height: 48,

        margin: const EdgeInsets.only(
          bottom: 8,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),

        decoration: BoxDecoration(
          color: selected
              ? app.lightColor
              : Colors.white,

          borderRadius:
              BorderRadius.circular(9),

          border: Border.all(
            color: selected
                ? app.color
                : websiteBorder,

            width: selected
                ? 1.4
                : 1,
          ),
        ),

        child: Row(
          children: [
            // ======================================================
            // APP ICON
            // ======================================================

            Container(
              width: 29,
              height: 29,

              decoration: BoxDecoration(
                color: app.color,
                borderRadius:
                    BorderRadius.circular(8),
              ),

              alignment: Alignment.center,

              child: Text(
                app.icon,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight:
                      FontWeight.w800,
                ),
              ),
            ),

            const SizedBox(width: 10),

            // ======================================================
            // APP NAME
            // ======================================================

            Expanded(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.center,

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [
                  Text(
                    app.name,

                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w600,
                      color: websiteNavy,
                    ),
                  ),

                  if (selected) ...[
                    const SizedBox(height: 1),

                    Text(
                      'Selected',

                      style: TextStyle(
                        fontSize: 7,
                        color: app.color,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // ======================================================
            // RIGHT ICON
            // ======================================================

            if (selected)
              Container(
                width: 20,
                height: 20,

                decoration: BoxDecoration(
                  color: app.color,
                  shape: BoxShape.circle,
                ),

                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 13,
                ),
              )
            else
              Icon(
                Icons.chevron_right,
                size: 18,
                color: app.color,
              ),
          ],
        ),
      ),
    );
  }
}

// ================================================================
// ORDER SUCCESS SCREEN
// ================================================================

class OrderSuccessScreen extends StatelessWidget {
  final String paymentMethod;
  final String amount;

  const OrderSuccessScreen({
    super.key,
    this.paymentMethod = 'UPI',
    this.amount = '₹ 1,73,46,000',
  });

  // ============================================================
  // OPEN SIDE MENU
  // ============================================================

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ============================================================
  // OPEN CART
  // ============================================================

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ============================================================
  // OPEN NOTIFICATIONS
  // ============================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FAFA),

      // ==========================================================
      // WEBSITE HEADER
      // ==========================================================

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),

        child: WebsiteHeader(
          // ------------------------------------------------------
          // IMPORTANT:
          // DO NOT USE Navigator.pop() HERE.
          // ------------------------------------------------------

          onMenu: () {
            _openSideMenu(context);
          },

          // ------------------------------------------------------
          // CART
          // ------------------------------------------------------

          onCart: () {
            _openCart(context);
          },

          // ------------------------------------------------------
          // NOTIFICATION
          // ------------------------------------------------------

          onNotification: () {
            _openNotifications(context);
          },
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        top: false,

        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          child: Column(
            children: [
              const SizedBox(height: 65),

              // ==================================================
              // SUCCESS ICON
              // ==================================================

              Container(
                width: 82,
                height: 82,

                decoration: BoxDecoration(
                  color: const Color(0xFFE9F7EC),
                  shape: BoxShape.circle,

                  border: Border.all(
                    color: const Color(0xFFBFE7C7),
                    width: 2,
                  ),
                ),

                child: const Icon(
                  Icons.check_rounded,
                  color: Color(0xFF278A3D),
                  size: 48,
                ),
              ),

              const SizedBox(height: 18),

              // ==================================================
              // SUCCESS TITLE
              // ==================================================

              const Text(
                'Order Placed Successfully!',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Thank you for shopping with DrsKart.',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 25),

              // ==================================================
              // INFORMATION CARD
              // ==================================================

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(13),

                decoration: BoxDecoration(
                  color: websiteLightTeal,

                  borderRadius:
                      BorderRadius.circular(10),

                  border: Border.all(
                    color:
                        websiteTeal.withValues(alpha: 0.15),
                  ),
                ),

                child: const Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    Icon(
                      Icons.info_outline,
                      color: websiteTeal,
                      size: 17,
                    ),

                    SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        'Your order has been successfully placed. '
                        'You can track your order from My Orders.',

                        style: TextStyle(
                          fontSize: 9,
                          height: 1.4,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // ==================================================
              // ORDER DETAILS CARD
              // ==================================================

              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(10),

                  border: Border.all(
                    color: websiteBorder,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withValues(alpha: 0.03),

                      blurRadius: 6,

                      offset:
                          const Offset(0, 2),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    // ------------------------------------------------
                    // CARD HEADING
                    // ------------------------------------------------

                    const Row(
                      children: [
                        Icon(
                          Icons.receipt_long_outlined,
                          color: websiteTeal,
                          size: 16,
                        ),

                        SizedBox(width: 6),

                        Text(
                          'Order Details',

                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    const Divider(
                      height: 1,
                      color: websiteBorder,
                    ),

                    const SizedBox(height: 5),

                    // ------------------------------------------------
                    // ORDER ID
                    // ------------------------------------------------

                    const _DetailRow(
                      title: 'Order ID',
                      value: 'ORD12567890',
                    ),

                    // ------------------------------------------------
                    // ORDER DATE
                    // ------------------------------------------------

                    const _DetailRow(
                      title: 'Order Date',
                      value: '16 May 2024, 11:30 AM',
                    ),

                    // ------------------------------------------------
                    // TOTAL AMOUNT
                    // ------------------------------------------------

                    _DetailRow(
                      title: 'Total Amount',
                      value: amount,
                      highlight: true,
                    ),

                    // ------------------------------------------------
                    // PAYMENT METHOD
                    // ------------------------------------------------

                    _DetailRow(
                      title: 'Payment Method',
                      value: paymentMethod,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // ==================================================
              // VIEW MY ORDERS
              // ==================================================

              SizedBox(
                width: double.infinity,
                height: 44,

                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/orders',
                      (route) => false,
                    );
                  },

                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        websiteNavy,

                    foregroundColor:
                        Colors.white,

                    elevation: 0,

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        8,
                      ),
                    ),
                  ),

                  child: const Text(
                    'View My Orders',

                    style: TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // ==================================================
              // CONTINUE SHOPPING
              // ==================================================

              SizedBox(
                width: double.infinity,
                height: 44,

                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/home',
                      (route) => false,
                    );
                  },

                  style:
                      OutlinedButton.styleFrom(
                    foregroundColor:
                        websiteNavy,

                    backgroundColor:
                        Colors.white,

                    side:
                        const BorderSide(
                      color:
                          websiteNavy,
                    ),

                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                        8,
                      ),
                    ),
                  ),

                  child: const Text(
                    'Continue Shopping',

                    style: TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // ==================================================
              // DELIVERY MESSAGE
              // ==================================================

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 9,
                ),

                decoration:
                    BoxDecoration(
                  color:
                      const Color(0xFFEAF8F5),

                  borderRadius:
                      BorderRadius.circular(8),
                ),

                child: const Row(
                  mainAxisSize:
                      MainAxisSize.min,

                  children: [
                    Icon(
                      Icons.local_shipping_outlined,
                      color: websiteTeal,
                      size: 16,
                    ),

                    SizedBox(width: 6),

                    Text(
                      'We will keep you updated about your order',

                      style: TextStyle(
                        fontSize: 8,
                        color: websiteNavy,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),

      // ==========================================================
      // BOTTOM NAVIGATION
      // ==========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ================================================================
// ORDER DETAIL ROW
// ================================================================

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;
  final bool highlight;

  const _DetailRow({
    required this.title,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 6,
      ),

      child: Row(
        children: [
          Expanded(
            child: Text(
              title,

              style:
                  const TextStyle(
                fontSize: 8,
                color:
                    websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Flexible(
            child: Text(
              value,

              textAlign:
                  TextAlign.right,

              overflow:
                  TextOverflow.ellipsis,

              style: TextStyle(
                fontSize:
                    highlight ? 10 : 8,

                fontWeight:
                    FontWeight.w700,

                color: highlight
                    ? websiteTeal
                    : websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
