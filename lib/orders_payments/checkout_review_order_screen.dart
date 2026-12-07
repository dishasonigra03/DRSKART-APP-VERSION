import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/delivery_address_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';


class CheckoutReviewOrderScreen extends StatelessWidget {
  const CheckoutReviewOrderScreen({super.key});

  final double subtotal = 14700000;
  final double gst = 2646000;
  final double total = 17346000;

  String money(double value) {
    final rounded = value.round().toString();

    String result = '';
    int count = 0;

    for (int i = rounded.length - 1; i >= 0; i--) {
      result = rounded[i] + result;
      count++;

      if (count == 3 && i != 0) {
        result = ',$result';
        count = 0;
      } else if (
          count > 3 &&
          (count - 3) % 2 == 0 &&
          i != 0
      ) {
        result = ',$result';
      }
    }

    return '₹ $result';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------------------------------------------
      // EXISTING WEBSITE HEADER
      // ------------------------------------------------------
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

      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: 15,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildCheckoutProgress(),

                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      12,
                      6,
                      12,
                      8,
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
                          'Review Your Order',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                      ),
                  ),

                  _buildProduct(
                    image:
                        'assets/images/mri_machine.png',
                    icon:
                        Icons.medical_services_outlined,
                    name:
                        'Siemens MAGNETOM Skyra 3T MRI Machine',
                    category:
                        'Seller: MedEquip Solutions',
                    price: '₹ 1,25,00,000',
                  ),

                  _buildProduct(
                    image:
                        'assets/images/ultrasound.png',
                    icon:
                        Icons.monitor_heart_outlined,
                    name:
                        'Philips Affiniti 70 Ultrasound System',
                    category:
                        'Seller: HealthTech Medicals',
                    price: '₹ 22,00,000',
                  ),

                  const SizedBox(height: 6),

                  _buildPriceDetails(),
                ],
              ),
            ),
          ),

          // --------------------------------------------------
          // CONTINUE BUTTON
          // --------------------------------------------------
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(
                10,
                7,
                10,
                7,
              ),
              color: Colors.white,
              child: WebsiteBlueButton(
                text: 'Continue to Address',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const DeliveryAddressScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // ------------------------------------------------------
      // EXISTING WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------
      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }

  // ==========================================================
  // CHECKOUT PROGRESS
  // ==========================================================

  // ==========================================================
// CHECKOUT PROGRESS
// ==========================================================

Widget _buildCheckoutProgress() {
  const int currentStep = 1;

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
            _circle(
              1,
              currentStep,
            ),
            _line(
              1,
              currentStep,
            ),
            _circle(
              2,
              currentStep,
            ),
            _line(
              2,
              currentStep,
            ),
            _circle(
              3,
              currentStep,
            ),
            _line(
              3,
              currentStep,
            ),
            _circle(
              4,
              currentStep,
            ),
          ],
        ),

        const SizedBox(height: 4),

        Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceBetween,
          children: [
            _stepLabel('Cart', 1, currentStep),
            _stepLabel('Address', 2, currentStep),
            _stepLabel('Payment', 3, currentStep),
            _stepLabel('Confirm', 4, currentStep),
          ],
        ),
      ],
    ),
  );
}

Widget _circle(
  int step,
  int currentStep,
) {
  final bool completed = step < currentStep;
  final bool active = step == currentStep;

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

Widget _stepLabel(
  String label,
  int step,
  int currentStep,
) {
  final bool completed = step < currentStep;
  final bool active = step == currentStep;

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
  // PRODUCT
  // ==========================================================

  Widget _buildProduct({
    required String image,
    required IconData icon,
    required String name,
    required String category,
    required String price,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 3,
      ),
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 55,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(6),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              image,
              fit: BoxFit.contain,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return Icon(
                  icon,
                  color: websiteTeal,
                  size: 27,
                );
              },
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9,
                    fontWeight:
                        FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  category,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight:
                        FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(height: 2),

                const Text(
                  'Qty: 1',
                  style: TextStyle(
                    fontSize: 7,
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

  // ==========================================================
  // PRICE DETAILS
  // ==========================================================

  Widget _buildPriceDetails() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Price Details',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          _row(
            'Subtotal (2 items)',
            money(subtotal),
          ),

          const SizedBox(height: 7),

          _row(
            'Shipping',
            'FREE',
          ),

          const SizedBox(height: 7),

          _row(
            'GST (18%)',
            money(gst),
          ),

          const Padding(
            padding:
                EdgeInsets.symmetric(
              vertical: 7,
            ),
            child: Divider(
              height: 1,
              color: websiteBorder,
            ),
          ),

          _row(
            'Total Amount',
            money(total),
            bold: true,
          ),
        ],
      ),
    );
  }

  Widget _row(
    String title,
    String value, {
    bool bold = false,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 9,
              fontWeight: bold
                  ? FontWeight.w700
                  : FontWeight.w400,
              color: Colors.black87,
            ),
          ),
        ),

        Text(
          value,
          style: TextStyle(
            fontSize: 9,
            fontWeight: bold
                ? FontWeight.w700
                : FontWeight.w500,
            color: bold
                ? websiteTeal
                : Colors.black87,
          ),
        ),
      ],
    );
  }
}