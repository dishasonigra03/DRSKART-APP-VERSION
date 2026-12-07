import 'package:flutter/material.dart';

import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';

import '../website/website_widgets.dart';
import 'upi_payment_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';

class CardPaymentScreen extends StatefulWidget {
  final String amount;

  const CardPaymentScreen({
    super.key,
    this.amount = '₹ 1,73,46,000',
  });

  @override
  State<CardPaymentScreen> createState() =>
      _CardPaymentScreenState();
}

class _CardPaymentScreenState
    extends State<CardPaymentScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController cardController =
      TextEditingController(
    text: '1234 5678 9012 3456',
  );

  final TextEditingController nameController =
      TextEditingController(
    text: 'User',
  );

  final TextEditingController expiryController =
      TextEditingController();

  final TextEditingController cvvController =
      TextEditingController();

  bool saveCard = false;

  @override
  void dispose() {
    cardController.dispose();
    nameController.dispose();
    expiryController.dispose();
    cvvController.dispose();
    super.dispose();
  }

  // ============================================================
  // PAY
  // ============================================================

  void _pay() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const OrderSuccessScreen(
          paymentMethod: 'Card',
        ),
      ),
    );
  }

  // ============================================================
  // PAYMENT DETAILS
  // ============================================================

  void _showAmountDetails() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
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

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // WEBSITE HEADER
      // ========================================================

         appBar: PreferredSize(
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
    ),
  ),
),
      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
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
                      // ==================================================
                      // TITLE
                      // ==================================================

                      const Text(
                        'Card Payment',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight:
                              FontWeight.w800,
                          color: websiteNavy,
                        ),
                      ),

                      const SizedBox(height: 3),

                      const Text(
                        'Enter your card details to complete payment',
                        style: TextStyle(
                          fontSize: 9,
                          color: websiteTextGrey,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ==================================================
                      // AMOUNT CARD
                      // ==================================================

                      _PaymentAmountCard(
                        amount: widget.amount,
                        onDetails:
                            _showAmountDetails,
                      ),

                      const SizedBox(height: 18),

                      // ==================================================
                      // SECTION TITLE
                      // ==================================================

                      Row(
                        children: [
                          Container(
                            width: 4,
                            height: 18,
                            decoration:
                                BoxDecoration(
                              color: websiteTeal,
                              borderRadius:
                                  BorderRadius
                                      .circular(4),
                            ),
                          ),

                          const SizedBox(width: 7),

                          const Text(
                            'Enter Card Details',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // ==================================================
                      // CARD NUMBER
                      // ==================================================

                      const _FieldLabel(
                        text: 'Card Number',
                      ),

                      _CardTextField(
                        controller:
                            cardController,
                        hint:
                            '1234 5678 9012 3456',
                        keyboardType:
                            TextInputType.number,
                        validator: (value) {
                          final digits =
                              (value ?? '')
                                  .replaceAll(
                            ' ',
                            '',
                          );

                          if (digits.length !=
                              16) {
                            return 'Enter a valid 16 digit card number';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 7),

                      // ==================================================
                      // CARD BRANDS
                      // ==================================================

                      Row(
                        children: const [
                          _CardBrand(
                            text: 'VISA',
                            color:
                                Color(0xFF172B85),
                          ),
                          SizedBox(width: 6),
                          _CardBrand(
                            text: 'MC',
                            color:
                                Color(0xFFEB001B),
                          ),
                          SizedBox(width: 6),
                          _CardBrand(
                            text: 'RuPay',
                            color:
                                Color(0xFF159447),
                          ),
                        ],
                      ),

                      const SizedBox(height: 13),

                      // ==================================================
                      // CARDHOLDER NAME
                      // ==================================================

                      const _FieldLabel(
                        text: 'Cardholder Name',
                      ),

                      _CardTextField(
                        controller:
                            nameController,
                        hint: 'User',
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Enter cardholder name';
                          }

                          return null;
                        },
                      ),

                      const SizedBox(height: 11),

                      // ==================================================
                      // EXPIRY + CVV
                      // ==================================================

                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const _FieldLabel(
                                  text:
                                      'Expiry Date',
                                ),

                                _CardTextField(
                                  controller:
                                      expiryController,
                                  hint: 'MM/YY',
                                  keyboardType:
                                      TextInputType
                                          .datetime,
                                  validator:
                                      (value) {
                                    if (value ==
                                            null ||
                                        value
                                            .trim()
                                            .isEmpty) {
                                      return 'Required';
                                    }

                                    if (!RegExp(
                                      r'^\d{2}/\d{2}$',
                                    ).hasMatch(
                                      value.trim(),
                                    )) {
                                      return 'Use MM/YY';
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                const _FieldLabel(
                                  text: 'CVV',
                                ),

                                _CardTextField(
                                  controller:
                                      cvvController,
                                  hint: '123',
                                  obscureText: true,
                                  keyboardType:
                                      TextInputType
                                          .number,
                                  validator:
                                      (value) {
                                    if (value ==
                                            null ||
                                        value.length !=
                                            3) {
                                      return 'Invalid CVV';
                                    }

                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // ==================================================
                      // SAVE CARD
                      // ==================================================

                      Row(
                        children: [
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: Checkbox(
                              value: saveCard,
                              activeColor:
                                  websiteNavy,
                              materialTapTargetSize:
                                  MaterialTapTargetSize
                                      .shrinkWrap,
                              onChanged: (value) {
                                setState(() {
                                  saveCard =
                                      value ??
                                          false;
                                });
                              },
                            ),
                          ),

                          const SizedBox(width: 5),

                          const Text(
                            'Save card for future payments',
                            style: TextStyle(
                              fontSize: 9,
                              color:
                                  Colors.black87,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // ==================================================
                      // SECURITY MESSAGE
                      // ==================================================

                      Container(
                        width: double.infinity,
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        decoration:
                            BoxDecoration(
                          color:
                              const Color(
                            0xFFEAF8F5,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                            8,
                          ),
                          border: Border.all(
                            color:
                                const Color(
                              0xFFCBEDE6,
                            ),
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons
                                  .verified_user_outlined,
                              size: 16,
                              color:
                                  websiteTeal,
                            ),

                            SizedBox(width: 7),

                            Expanded(
                              child: Text(
                                'Your card details are protected with secure payment encryption.',
                                style: TextStyle(
                                  fontSize: 8,
                                  color:
                                      websiteNavy,
                                  fontWeight:
                                      FontWeight
                                          .w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 12),

                      // ==================================================
                      // SECURE PAYMENT TEXT
                      // ==================================================

                      const Center(
                        child: Text(
                          '🔒 Secure payments powered by DrsKart',
                          style: TextStyle(
                            fontSize: 8,
                            color:
                                websiteTextGrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ========================================================
              // PAY BUTTON
              //
              // Uses WebsiteBlueButton from website_widgets.dart.
              // Background = websiteNavy (#12345B)
              // ========================================================

              Padding(
                padding:
                    const EdgeInsets.fromLTRB(
                  14,
                  8,
                  14,
                  10,
                ),
                child: WebsiteBlueButton(
                  text:
                      'Pay ${widget.amount}',
                  onPressed: _pay,
                ),
              ),
            ],
          ),
        ),
      ),

      // ========================================================
      // WEBSITE BOTTOM NAVIGATION
      //
      // No tab is selected on the payment screen.
      // ========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }
}

// ============================================================
// PAYMENT AMOUNT CARD
// ============================================================

class _PaymentAmountCard
    extends StatelessWidget {
  final String amount;
  final VoidCallback onDetails;

  const _PaymentAmountCard({
    required this.amount,
    required this.onDetails,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 58,
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(9),
        border: Border.all(
          color: websiteBorder,
        ),
        boxShadow: [
          BoxShadow(
            color:
                Colors.black.withValues(alpha: .025),
            blurRadius: 5,
            offset:
                const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons
                  .account_balance_wallet_outlined,
              color: websiteTeal,
              size: 18,
            ),
          ),

          const SizedBox(width: 9),

          Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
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
                  letterSpacing: .4,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                amount,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight:
                      FontWeight.w800,
                  color: websiteNavy,
                ),
              ),
            ],
          ),

          const Spacer(),

          GestureDetector(
            onTap: onDetails,
            child: Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius:
                    BorderRadius.circular(6),
              ),
              child: const Text(
                'View Details ›',
                style: TextStyle(
                  fontSize: 8,
                  color: websiteTeal,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// FIELD LABEL
// ============================================================

class _FieldLabel
    extends StatelessWidget {
  final String text;

  const _FieldLabel({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 4,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 9,
          color: websiteTextGrey,
          fontWeight:
              FontWeight.w500,
        ),
      ),
    );
  }
}

// ============================================================
// CARD TEXT FIELD
// ============================================================

class _CardTextField
    extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final bool obscureText;
  final TextInputType? keyboardType;
  final String? Function(String?)?
      validator;

  const _CardTextField({
    required this.controller,
    required this.hint,
    this.obscureText = false,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(
        fontSize: 10,
        color: Colors.black87,
      ),
      decoration:
          InputDecoration(
        hintText: hint,
        hintStyle:
            const TextStyle(
          fontSize: 10,
          color: websiteTextGrey,
        ),
        contentPadding:
            const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 9,
        ),
        filled: true,
        fillColor: Colors.white,

        border:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(7),
          borderSide:
              const BorderSide(
            color: websiteBorder,
          ),
        ),

        enabledBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(7),
          borderSide:
              const BorderSide(
            color: websiteBorder,
          ),
        ),

        focusedBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(7),
          borderSide:
              const BorderSide(
            color: websiteTeal,
            width: 1.2,
          ),
        ),

        errorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(7),
          borderSide:
              const BorderSide(
            color: Colors.redAccent,
          ),
        ),

        focusedErrorBorder:
            OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(7),
          borderSide:
              const BorderSide(
            color: Colors.redAccent,
          ),
        ),

        errorStyle:
            const TextStyle(
          fontSize: 7,
          height: .8,
          color: Colors.redAccent,
        ),
      ),
    );
  }
}

// ============================================================
// CARD BRAND
// ============================================================

class _CardBrand
    extends StatelessWidget {
  final String text;
  final Color color;

  const _CardBrand({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 6,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius:
            BorderRadius.circular(3),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 7,
          color: Colors.white,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }
}
