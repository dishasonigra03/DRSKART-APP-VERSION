import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';
class ReturnRequestScreen extends StatefulWidget {
  const ReturnRequestScreen({super.key});

  @override
  State<ReturnRequestScreen> createState() =>
      _ReturnRequestScreenState();
}

class _ReturnRequestScreenState
    extends State<ReturnRequestScreen> {
  String selectedReason = 'Product not as described';

  String selectedItem =
      'Siemens MAGNETOM Skyra 3T MRI Machine';

  final TextEditingController descriptionController =
      TextEditingController();

  int uploadedImages = 0;

  @override
  void dispose() {
    descriptionController.dispose();
    super.dispose();
  }

  // ================================================================
  // ADD IMAGE
  // ================================================================

  void _addImage() {
    if (uploadedImages >= 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Maximum 3 images allowed',
          ),
        ),
      );
      return;
    }

    setState(() {
      uploadedImages++;
    });
  }

  // ================================================================
  // REMOVE IMAGE
  // ================================================================

  void _removeImage(int index) {
    if (uploadedImages <= 0) {
      return;
    }

    setState(() {
      uploadedImages--;
    });
  }

  // ================================================================
  // SUBMIT RETURN REQUEST
  // ================================================================

  void _submitRequest() {
    final description =
        descriptionController.text.trim();

    // Description is optional, so the request can be submitted
    // without entering anything.

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Return Request Submitted',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            description.isEmpty
                ? 'We will review your request and get back to you within 2-3 business days.'
                : 'We will review your request and get back to you within 2-3 business days.\n\nYour description has been submitted successfully.',
            style: const TextStyle(
              fontSize: 12,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                }
              },
              child: const Text(
                'Done',
                style: TextStyle(
                  color: websiteTeal,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ================================================================
  // BUILD
  // ================================================================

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
                padding: const EdgeInsets.fromLTRB(
                  10,
                  8,
                  10,
                  20,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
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
                          'Return Request',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 9),

                    // ------------------------------------------------
                    // PRODUCT SUMMARY
                    // ------------------------------------------------

                    const _ProductSummary(),

                    const SizedBox(height: 13),

                    // ------------------------------------------------
                    // SELECT ITEM
                    // ------------------------------------------------

                    const _FieldLabel(
                      text: 'Select Item',
                    ),

                    _DropdownBox(
                      value: selectedItem,
                      items: const [
                        'Siemens MAGNETOM Skyra 3T MRI Machine',
                        'Philips Affiniti 70 Ultrasound System',
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }

                        setState(() {
                          selectedItem = value;
                        });
                      },
                    ),

                    const SizedBox(height: 11),

                    // ------------------------------------------------
                    // SELECT REASON
                    // ------------------------------------------------

                    const _FieldLabel(
                      text: 'Select Reason',
                    ),

                    _DropdownBox(
                      value: selectedReason,
                      items: const [
                        'Product not as described',
                        'Product damaged',
                        'Product not working',
                        'Wrong product received',
                        'Other',
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }

                        setState(() {
                          selectedReason = value;
                        });
                      },
                    ),

                    const SizedBox(height: 11),

                    // ------------------------------------------------
                    // DESCRIPTION
                    // ------------------------------------------------

                    const _FieldLabel(
                      text: 'Description (Optional)',
                    ),

                    TextField(
                      controller: descriptionController,
                      maxLines: 3,
                      textInputAction:
                          TextInputAction.newline,
                      style: const TextStyle(
                        fontSize: 9,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Please describe your issue...',
                        hintStyle: const TextStyle(
                          fontSize: 9,
                          color: websiteTextGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                            const EdgeInsets.all(10),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(8),
                          borderSide:
                              const BorderSide(
                            color: websiteTeal,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 11),

                    // ------------------------------------------------
                    // UPLOAD IMAGES
                    // ------------------------------------------------

                    const _FieldLabel(
                      text: 'Upload Images (Optional)',
                    ),

                    Row(
                      children: [
                        // Existing uploaded image placeholders
                        for (int i = 0;
                            i < uploadedImages;
                            i++)
                          GestureDetector(
                            onTap: () =>
                                _removeImage(i),
                            child: Container(
                              width: 40,
                              height: 40,
                              margin:
                                  const EdgeInsets.only(
                                right: 7,
                              ),
                              decoration:
                                  BoxDecoration(
                                color:
                                    websiteLightTeal,
                                borderRadius:
                                    BorderRadius
                                        .circular(7),
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Text(
                                      '${i + 1}',
                                      style:
                                          const TextStyle(
                                        fontSize: 16,
                                        fontWeight:
                                            FontWeight
                                                .w700,
                                        color:
                                            websiteTeal,
                                      ),
                                    ),
                                  ),

                                  const Positioned(
                                    top: 2,
                                    right: 2,
                                    child: Icon(
                                      Icons.close,
                                      size: 11,
                                      color:
                                          websiteTextGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                        // Add image button
                        GestureDetector(
                          onTap: _addImage,
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration:
                                BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                                  BorderRadius.circular(
                                7,
                              ),
                              border: Border.all(
                                color:
                                    websiteBorder,
                              ),
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 18,
                              color:
                                  websiteTextGrey,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ------------------------------------------------
                    // INFORMATION BOX
                    // ------------------------------------------------

                    Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: websiteLightGrey,
                        borderRadius:
                            BorderRadius.circular(7),
                      ),
                      child: const Text(
                        'We will review your request and get back to you within 2-3 business days.',
                        style: TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    // ------------------------------------------------
                    // SUBMIT BUTTON
                    // ------------------------------------------------

                    WebsiteBlueButton(
                      text: 'Submit Return Request',
                      onPressed: _submitRequest,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ================================================================
// PRODUCT SUMMARY
// ================================================================

class _ProductSummary extends StatelessWidget {
  const _ProductSummary();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: websiteLightTeal,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(6),
            ),
            child: const Text(
              'Skyra',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w800,
                color: websiteTeal,
              ),
            ),
          ),

          const SizedBox(width: 8),

          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Siemens MAGNETOM Skyra 3T MRI Machine',
                  maxLines: 2,
                  overflow:
                      TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Order ID: ORD12567890',
                  style: TextStyle(
                    fontSize: 7,
                    color: websiteTextGrey,
                  ),
                ),

                Text(
                  'Delivered: 18 May 2024',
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
}

// ================================================================
// FIELD LABEL
// ================================================================

class _FieldLabel extends StatelessWidget {
  final String text;

  const _FieldLabel({
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 5,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}

// ================================================================
// DROPDOWN
// ================================================================

class _DropdownBox extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownBox({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 39,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(
            Icons.keyboard_arrow_down,
            size: 17,
          ),
          style: const TextStyle(
            fontSize: 8,
            color: Colors.black87,
          ),
          items: items
              .map(
                (item) =>
                    DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    overflow:
                        TextOverflow.ellipsis,
                  ),
                ),
              )
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
