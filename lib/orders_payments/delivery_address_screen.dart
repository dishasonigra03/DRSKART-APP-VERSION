import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/payment_methods_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class DeliveryAddressScreen extends StatefulWidget {
  const DeliveryAddressScreen({super.key});

  @override
  State<DeliveryAddressScreen> createState() =>
      _DeliveryAddressScreenState();
}

class _DeliveryAddressScreenState
    extends State<DeliveryAddressScreen> {
  int selectedAddress = 0;

  final List<Map<String, String>> addresses = [
    {
      'name': 'User',
      'address':
          'C-108, Sector 15,\nVashi, Navi Mumbai,\nMaharashtra - 400703',
      'phone': 'Phone: +91 98765 43210',
    },
    {
      'name': 'User',
      'address':
          'B-23, Sanpada,\nNavi Mumbai,\nMaharashtra - 400705',
      'phone': 'Phone: +91 98765 43210',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ==========================================================
      // EXISTING WEBSITE HEADER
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

      // ==========================================================
      // BODY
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

                  _buildAddressTitle(),

                  ...List.generate(
                    addresses.length,
                    (index) =>
                        _buildAddressCard(index),
                  ),

                  _buildInstructions(),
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
                text: 'Continue to Payment',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const PaymentMethodsScreen(),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // ==========================================================
      // EXISTING WEBSITE BOTTOM NAVIGATION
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
    const int currentStep = 2;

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
  // ADDRESS TITLE
  // ==========================================================

  Widget _buildAddressTitle() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        12,
        7,
        12,
        6,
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
            'Delivery Address',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),

          const Spacer(),

          GestureDetector(
            onTap: _showAddAddressDialog,
            child: const Text(
              '+ Add New Address',
              style: TextStyle(
                fontSize: 8,
                color: websiteTeal,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // ADDRESS CARD
  // ==========================================================

  Widget _buildAddressCard(int index) {
    final address = addresses[index];

    final isSelected =
        selectedAddress == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAddress = index;
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? websiteTeal
                : websiteBorder,
            width: 1,
          ),
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Container(
              margin:
                  const EdgeInsets.only(top: 2),
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? websiteTeal
                      : Colors.black54,
                  width: 1.5,
                ),
                color: isSelected
                    ? websiteTeal
                    : Colors.transparent,
              ),
              child: isSelected
                  ? const Icon(
                      Icons.circle,
                      size: 4,
                      color: Colors.white,
                    )
                  : null,
            ),

            const SizedBox(width: 6),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    address['name']!,
                    style:
                        const TextStyle(
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    address['address']!,
                    style:
                        const TextStyle(
                      fontSize: 8,
                      height: 1.35,
                      color:
                          websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    address['phone']!,
                    style:
                        const TextStyle(
                      fontSize: 8,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            GestureDetector(
              onTap: () {
                _showEditAddressDialog(index);
              },
              child: const Text(
                'Edit',
                style: TextStyle(
                  fontSize: 8,
                  color: websiteTeal,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // DELIVERY INSTRUCTIONS
  // ==========================================================

  Widget _buildInstructions() {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        10,
        4,
        10,
        12,
      ),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Delivery Instructions (Optional)',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 7),

          TextField(
            maxLines: 2,
            style: TextStyle(
              fontSize: 9,
            ),
            decoration: InputDecoration(
              hintText:
                  'E.g. Please call before delivery',
              hintStyle: TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
              contentPadding:
                  EdgeInsets.all(9),
              border:
                  OutlineInputBorder(
                borderRadius:
                    BorderRadius.all(
                  Radius.circular(6),
                ),
                borderSide:
                    BorderSide(
                  color: websiteBorder,
                ),
              ),
              enabledBorder:
                  OutlineInputBorder(
                borderRadius:
                    BorderRadius.all(
                  Radius.circular(6),
                ),
                borderSide:
                    BorderSide(
                  color: websiteBorder,
                ),
              ),
              focusedBorder:
                  OutlineInputBorder(
                borderRadius:
                    BorderRadius.all(
                  Radius.circular(6),
                ),
                borderSide:
                    BorderSide(
                  color: websiteTeal,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // ADD ADDRESS
  // ==========================================================

  void _showAddAddressDialog() {
    final nameController =
        TextEditingController();

    final addressController =
        TextEditingController();

    final phoneController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Add New Address',
            style: TextStyle(
              fontSize: 16,
            ),
          ),

          content:
              SingleChildScrollView(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                _dialogField(
                  nameController,
                  'Name',
                ),

                _dialogField(
                  addressController,
                  'Address',
                  maxLines: 3,
                ),

                _dialogField(
                  phoneController,
                  'Phone',
                  keyboardType:
                      TextInputType.phone,
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(
                dialogContext,
              ),
              child:
                  const Text('Cancel'),
            ),

            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    websiteTeal,
              ),
              onPressed: () {
                if (nameController.text
                        .trim()
                        .isEmpty ||
                    addressController.text
                        .trim()
                        .isEmpty) {
                  return;
                }

                setState(() {
                  addresses.add({
                    'name':
                        nameController
                            .text
                            .trim(),
                    'address':
                        addressController
                            .text
                            .trim(),
                    'phone': phoneController
                            .text
                            .trim()
                            .isEmpty
                        ? 'Phone: Not provided'
                        : 'Phone: ${phoneController.text.trim()}',
                  });

                  selectedAddress =
                      addresses.length - 1;
                });

                Navigator.pop(
                  dialogContext,
                );
              },
              child: const Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // DIALOG FIELD
  // ==========================================================

  Widget _dialogField(
    TextEditingController controller,
    String hint, {
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 10,
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration:
            InputDecoration(
          hintText: hint,
          border:
              const OutlineInputBorder(),
          contentPadding:
              const EdgeInsets.all(10),
        ),
      ),
    );
  }

  // ==========================================================
  // EDIT ADDRESS
  // ==========================================================

  void _showEditAddressDialog(
    int index,
  ) {
    final address = addresses[index];

    final nameController =
        TextEditingController(
      text: address['name'],
    );

    final addressController =
        TextEditingController(
      text: address['address'],
    );

    final phoneController =
        TextEditingController(
      text: address['phone']!
          .replaceFirst(
        'Phone: ',
        '',
      ),
    );

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Edit Address',
            style: TextStyle(
              fontSize: 16,
            ),
          ),

          content:
              SingleChildScrollView(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                _dialogField(
                  nameController,
                  'Name',
                ),

                _dialogField(
                  addressController,
                  'Address',
                  maxLines: 3,
                ),

                _dialogField(
                  phoneController,
                  'Phone',
                  keyboardType:
                      TextInputType.phone,
                ),
              ],
            ),
          ),

          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(
                dialogContext,
              ),
              child:
                  const Text('Cancel'),
            ),

            ElevatedButton(
              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    websiteTeal,
              ),
              onPressed: () {
                setState(() {
                  addresses[index] = {
                    'name':
                        nameController
                            .text
                            .trim(),
                    'address':
                        addressController
                            .text
                            .trim(),
                    'phone':
                        'Phone: ${phoneController.text.trim()}',
                  };
                });

                Navigator.pop(
                  dialogContext,
                );
              },
              child: const Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
