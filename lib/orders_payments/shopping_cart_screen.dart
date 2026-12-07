import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/checkout_review_order_screen.dart';
import 'package:drskart/product_catalogue/product_details_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class ShoppingCartScreen extends StatefulWidget {
  const ShoppingCartScreen({super.key});

  @override
  State<ShoppingCartScreen> createState() =>
      _ShoppingCartScreenState();
}

class _ShoppingCartScreenState
    extends State<ShoppingCartScreen> {
  int mriQty = 1;
  int ultrasoundQty = 1;

  final double mriPrice = 12500000;
  final double ultrasoundPrice = 2200000;

  double get subtotal =>
      (mriPrice * mriQty) +
      (ultrasoundPrice * ultrasoundQty);

  double get gst => subtotal * 0.18;

  double get total => subtotal + gst;

  int get itemCount =>
      (mriQty > 0 ? 1 : 0) +
      (ultrasoundQty > 0 ? 1 : 0);

  String money(double value) {
    final number = value.round().toString();

    if (number.length <= 3) {
      return '₹ $number';
    }

    String result = '';
    int count = 0;

    for (int i = number.length - 1; i >= 0; i--) {
      result = number[i] + result;
      count++;

      if (i == 0) {
        break;
      }

      if (count == 3) {
        result = ',$result';
        count = 0;
      } else if (count > 3 &&
          (count - 3) % 2 == 0) {
        result = ',$result';
      }
    }

    return '₹ $result';
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const NotificationsScreen(),
      ),
    );
  }

  // MRI PRODUCT DETAILS

  void _openMriDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProductDetailsScreen(
          productName:
              'Siemens MAGNETOM Skyra 3T MRI Machine',
          category: 'Imaging Equipment',
          location: 'Mumbai',
          price: '₹ 1,25,00,000',
          image: 'assets/images/mri_machine.png',
          shortName: 'Siemens Skyra MRI',
          product: <String, String>{},
        ),
      ),
    );
  }

  // ULTRASOUND PRODUCT DETAILS

  void _openUltrasoundDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProductDetailsScreen(
          productName:
              'Philips Affiniti 70 Ultrasound System',
          category: 'Ultrasound Equipment',
          location: 'Bengaluru',
          price: '₹ 22,00,000',
          image: 'assets/images/ultrasound.png',
          shortName: 'Philips Affiniti 70',
          product: <String, String>{},
        ),
      ),
    );
  }

  void _goToCheckout() {
    if (subtotal <= 0) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const CheckoutReviewOrderScreen(),
      ),
    );
  }

  // SHOPPING CART HEADER

  Widget _buildShoppingCartHeader() {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: websiteBorder,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 52,
            height: 60,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const SideMenuScreen(),
                    ),
                  );
                },
                borderRadius:
                    BorderRadius.circular(30),
                child: const Center(
                  child: Icon(
                    Icons.menu,
                    color: Colors.black87,
                    size: 24,
                  ),
                ),
              ),
            ),
          ),
          Image.asset(
            'assets/images/drskart_logo.jpg',
            width: 82,
            fit: BoxFit.contain,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return const SizedBox(
                width: 82,
                child: Text(
                  'DrsKart',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: websiteNavy,
                  ),
                ),
              );
            },
          ),
          const Spacer(),
          SizedBox(
            width: 48,
            height: 60,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: _openNotifications,
                borderRadius:
                    BorderRadius.circular(30),
                child: const Center(
                  child: Icon(
                    Icons.notifications_none,
                    size: 24,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          PreferredSize(
            preferredSize:
                const Size.fromHeight(84),
            child: SafeArea(
              top: true,
              bottom: false,
              child: SizedBox(
                height: 60,
                child:
                    _buildShoppingCartHeader(),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(
                bottom: 20,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _buildTitle(),

                  if (mriQty > 0)
                    _buildCartProduct(
                      image:
                          'assets/images/mri_machine.png',
                      fallbackIcon:
                          Icons.medical_services_outlined,
                      name:
                          'Siemens MAGNETOM Skyra 3T MRI Machine',
                      category:
                          'Seller: MedEquip Solutions',
                      price: mriPrice,
                      quantity: mriQty,
                      onTap: _openMriDetails,
                      onMinus: () {
                        if (mriQty > 1) {
                          setState(() {
                            mriQty--;
                          });
                        }
                      },
                      onPlus: () {
                        setState(() {
                          mriQty++;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          mriQty = 0;
                        });
                      },
                    ),

                  if (ultrasoundQty > 0)
                    _buildCartProduct(
                      image:
                          'assets/images/ultrasound.png',
                      fallbackIcon:
                          Icons.monitor_heart_outlined,
                      name:
                          'Philips Affiniti 70 Ultrasound System',
                      category:
                          'Seller: HealthTech Medicals',
                      price: ultrasoundPrice,
                      quantity: ultrasoundQty,
                      onTap: _openUltrasoundDetails,
                      onMinus: () {
                        if (ultrasoundQty > 1) {
                          setState(() {
                            ultrasoundQty--;
                          });
                        }
                      },
                      onPlus: () {
                        setState(() {
                          ultrasoundQty++;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          ultrasoundQty = 0;
                        });
                      },
                    ),

                  const SizedBox(height: 8),

                  if (itemCount > 0)
                    _buildPriceDetails(),

                  if (itemCount == 0)
                    _buildEmptyCart(),
                ],
              ),
            ),
          ),
          _buildCheckoutButton(),
        ],
      ),
      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }

  Widget _buildTitle() {
    return SizedBox(
      height: 40,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          12,
          4,
          12,
          4,
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 28,
              height: 32,
              child: IconButton(
                onPressed: () =>
                    Navigator.pop(context),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 28,
                  minHeight: 32,
                ),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 18,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Shopping Cart',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              '($itemCount)',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildCartProduct({
    required String image,
    required IconData fallbackIcon,
    required String name,
    required String category,
    required double price,
    required int quantity,
    required VoidCallback onTap,
    required VoidCallback onMinus,
    required VoidCallback onPlus,
    required VoidCallback onRemove,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 64,
              height: 62,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius:
                    BorderRadius.circular(7),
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
                    fallbackIcon,
                    color: websiteTeal,
                    size: 32,
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: onTap,
                  child: Text(
                    name,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  category,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    color: websiteTextGrey,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  money(price),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight:
                        FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    _quantityButton(
                      icon: Icons.remove,
                      onTap: onMinus,
                    ),
                    SizedBox(
                      width: 28,
                      height: 22,
                      child: Center(
                        child: Text(
                          '$quantity',
                          style:
                              const TextStyle(
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    _quantityButton(
                      icon: Icons.add,
                      onTap: onPlus,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 5),
          GestureDetector(
            onTap: onRemove,
            child: const Padding(
              padding: EdgeInsets.only(
                top: 38,
              ),
              child: Text(
                'Remove',
                style: TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _quantityButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 21,
        height: 21,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: websiteBorder,
          ),
          borderRadius:
              BorderRadius.circular(4),
        ),
        child: Icon(
          icon,
          size: 15,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildPriceDetails() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      padding: const EdgeInsets.fromLTRB(
        9,
        8,
        9,
        10,
      ),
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
              fontSize: 12,
              fontWeight:
                  FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          _priceRow(
            'Subtotal ($itemCount items)',
            money(subtotal),
          ),
          const SizedBox(height: 7),
          _priceRow(
            'Shipping',
            'FREE',
          ),
          const SizedBox(height: 7),
          _priceRow(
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
          _priceRow(
            'Total Amount',
            money(total),
            bold: true,
          ),
        ],
      ),
    );
  }

  Widget _priceRow(
    String label,
    String value, {
    bool bold = false,
  }) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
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
            fontSize: 11,
            fontWeight: bold
                ? FontWeight.w700
                : FontWeight.w500,
            color: bold
                ? websiteNavy
                : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyCart() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(
        10,
        25,
        10,
        10,
      ),
      padding:
          const EdgeInsets.symmetric(
        vertical: 35,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(10),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration:
                const BoxDecoration(
              color: websiteLightTeal,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.shopping_cart_outlined,
              color: websiteTeal,
              size: 30,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your cart is empty',
            style: TextStyle(
              fontSize: 15,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Add medical equipment to continue.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton() {
    return SafeArea(
      top: false,
      child: Container(
        padding:
            const EdgeInsets.fromLTRB(
          10,
          7,
          10,
          7,
        ),
        color: Colors.white,
        child: WebsiteBlueButton(
          text: subtotal == 0
              ? 'Cart is Empty'
              : 'Proceed to Checkout',
          onPressed: subtotal == 0
              ? null
              : _goToCheckout,
        ),
      ),
    );
  }
}
