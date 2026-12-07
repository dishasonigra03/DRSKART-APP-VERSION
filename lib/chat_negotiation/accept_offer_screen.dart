import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import '../chat_negotiation/reject_offer_screen.dart';

class AcceptOfferScreen extends StatefulWidget {
  final Map<String, dynamic> offer;

  const AcceptOfferScreen({
    super.key,
    required this.offer,
  });

  @override
  State<AcceptOfferScreen> createState() =>
      _AcceptOfferScreenState();
}

class _AcceptOfferScreenState
    extends State<AcceptOfferScreen> {
  bool accepted = false;
  bool _isProcessing = false;

  @override
  void initState() {
    super.initState();

    accepted =
        widget.offer['status']?.toString() == 'Accepted';
  }

  // ------------------------------------------------------------
  // ACCEPT OFFER
  // ------------------------------------------------------------

  void _acceptOffer() {
    if (accepted || _isProcessing) {
      return;
    }

    setState(() {
      _isProcessing = true;
    });

    // Update the same offer map immediately.
    widget.offer['status'] = 'Accepted';
    widget.offer['color'] = Colors.green;

    if (!mounted) {
      return;
    }

    setState(() {
      accepted = true;
      _isProcessing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Offer accepted successfully',
        ),
        backgroundColor: websiteTeal,
        duration: Duration(seconds: 2),
      ),
    );
  }

  // ------------------------------------------------------------
  // CANCEL / REJECT OFFER
  // ------------------------------------------------------------

  Future<void> _cancelOffer() async {
    if (_isProcessing || accepted) {
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => RejectOfferScreen(
          offer: widget.offer,
        ),
      ),
    );

    if (!mounted) {
      return;
    }

    if (result == true) {
      setState(() {});
    }
  }

  // ------------------------------------------------------------
  // HAMBURGER MENU
  // ------------------------------------------------------------

  void _openMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // CART
  // ------------------------------------------------------------
void _openCart() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const ShoppingCartScreen(),
    ),
  );
}

// ------------------------------------------------------------
// NOTIFICATION
// ------------------------------------------------------------

void _openNotifications() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const NotificationsScreen(),
    ),
  );
}

  // ------------------------------------------------------------
  // OFFER AMOUNT
  // ------------------------------------------------------------

  String _getOfferAmount(
    Map<String, dynamic> offer,
  ) {
    final value = offer['offer']?.toString();

    if (value == null ||
        value.trim().isEmpty ||
        value == '₹ 0' ||
        value == '0') {
      return '₹ 1,10,00,000';
    }

    return value;
  }

  // ------------------------------------------------------------
  // PRODUCT IMAGE
  // ------------------------------------------------------------

  String _getProductImage(
    Map<String, dynamic> offer,
  ) {
    final existingImage =
        offer['image']?.toString();

    if (existingImage != null &&
        existingImage.isNotEmpty) {
      return existingImage;
    }

    final name =
        offer['name']?.toString().toLowerCase() ?? '';

    final category =
        offer['category']?.toString().toLowerCase() ?? '';

    final combined =
        '$name $category';

    if (combined.contains('mri')) {
      return 'assets/images/mri_machine.png';
    }

    if (combined.contains('ultrasound')) {
      return 'assets/images/ultrasound.png';
    }

    if (combined.contains('x-ray') ||
        combined.contains('xray')) {
      return 'assets/images/xray_machine.png';
    }

    if (combined.contains('ct') ||
        combined.contains('scanner')) {
      return 'assets/images/somatom_ct_scanner.png';
    }

    if (combined.contains('ecg') ||
        combined.contains('cardiograph')) {
      return 'assets/images/ecg_cardiograph.png';
    }

    if (combined.contains('patient monitor') ||
        combined.contains('monitor')) {
      return 'assets/images/patient_monitor.png';
    }

    if (combined.contains('anaesthesia') ||
        combined.contains('anesthesia') ||
        combined.contains('ventilator')) {
      return 'assets/images/anesthesia_ventilator.png';
    }

    if (combined.contains('cath')) {
      return 'assets/images/philips_cath_lab.png';
    }

    return 'assets/images/mri_machine.png';
  }

  @override
  Widget build(BuildContext context) {
    final offer = widget.offer;

    final String amount =
        _getOfferAmount(offer);

    return Scaffold(
      backgroundColor: Colors.white,

      // --------------------------------------------------------
      // WEBSITE HEADER
      // --------------------------------------------------------

      appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: _openMenu,
        onCart: _openCart,
        onNotification: _openNotifications,
      ),
    ),
  ),
),

      // --------------------------------------------------------
      // BODY
      // --------------------------------------------------------

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.fromLTRB(
                  10,
                  7,
                  10,
                  15,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // ------------------------------------------------
                    // BACK BUTTON + HEADING
                    // ------------------------------------------------

                    Row(
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.pop(
                              context,
                            );
                          },
                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                          child: const Padding(
                            padding:
                                EdgeInsets.all(3),
                            child: Icon(
                              Icons.arrow_back,
                              size: 20,
                              color:
                                  Colors.black87,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        const Text(
                          'Accept Offer',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // ------------------------------------------------
                    // PRODUCT CARD WITH IMAGE
                    // ------------------------------------------------

                    _machineCard(offer),

                    const SizedBox(height: 14),

                    // ------------------------------------------------
                    // BUYER'S OFFER
                    // ------------------------------------------------

                    const Text(
                      "Buyer's Offer",
                      style: TextStyle(
                        fontSize: 8,
                        color: websiteTextGrey,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Container(
                      width: double.infinity,
                      height: 54,
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            websiteLightGrey,
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                        border: Border.all(
                          color: websiteBorder,
                        ),
                      ),
                      alignment:
                          Alignment.centerLeft,
                      child: Text(
                        amount,
                        style:
                            const TextStyle(
                          color: websiteTeal,
                          fontSize: 16,
                          fontWeight:
                              FontWeight.w800,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ------------------------------------------------
                    // YOU WILL RECEIVE
                    // ------------------------------------------------

                    const Text(
                      'You will receive',
                      style: TextStyle(
                        fontSize: 8,
                        color: websiteTextGrey,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Container(
                      width: double.infinity,
                      height: 54,
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                          0xFFE9F6EA,
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                        border: Border.all(
                          color:
                              const Color(
                            0xFFC9E8CC,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons
                                .account_balance_wallet_outlined,
                            color:
                                Color(
                              0xFF179447,
                            ),
                            size: 18,
                          ),

                          const SizedBox(
                            width: 9,
                          ),

                          Expanded(
                            child: Text(
                              amount,
                              style:
                                  const TextStyle(
                                color:
                                    Color(
                                  0xFF179447,
                                ),
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.w800,
                              ),
                            ),
                          ),

                          const Text(
                            'Amount',
                            style:
                                TextStyle(
                              fontSize: 8,
                              color:
                                  Color(
                                0xFF6D8A72,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 13),

                    // ------------------------------------------------
                    // MESSAGE FROM BUYER
                    // ------------------------------------------------

                    const Text(
                      'Message from Buyer',
                      style: TextStyle(
                        fontSize: 8,
                        color: websiteTextGrey,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Container(
                      width: double.infinity,
                      padding:
                          const EdgeInsets.all(
                        11,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            websiteLightGrey,
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                        border: Border.all(
                          color: websiteBorder,
                        ),
                      ),
                      child: Text(
                        offer['message']
                                    ?.toString()
                                    .isNotEmpty ==
                                true
                            ? offer['message']
                                .toString()
                            : 'Please consider this offer. Looking forward to your response.',
                        style:
                            const TextStyle(
                          fontSize: 9,
                          color:
                              Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ------------------------------------------------
                    // OFFER ACCEPTED MESSAGE
                    // ------------------------------------------------

                    if (accepted)
                      Container(
                        width:
                            double.infinity,
                        padding:
                            const EdgeInsets
                                .symmetric(
                          vertical: 11,
                          horizontal: 10,
                        ),
                        margin:
                            const EdgeInsets
                                .only(
                          bottom: 9,
                        ),
                        decoration:
                            BoxDecoration(
                          color:
                              const Color(
                            0xFFE8F6EB,
                          ),
                          borderRadius:
                              BorderRadius
                                  .circular(
                            7,
                          ),
                          border: Border.all(
                            color:
                                const Color(
                              0xFFC9E8CC,
                            ),
                          ),
                        ),
                        child: const Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                          children: [
                            Icon(
                              Icons
                                  .check_circle,
                              color:
                                  Colors.green,
                              size: 16,
                            ),
                            SizedBox(
                              width: 6,
                            ),
                            Text(
                              'Offer accepted successfully',
                              style:
                                  TextStyle(
                                color:
                                    Colors.green,
                                fontSize: 10,
                                fontWeight:
                                    FontWeight
                                        .w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                    // ------------------------------------------------
                    // ACCEPT OFFER BUTTON
                    // ------------------------------------------------

                    SizedBox(
                      width:
                          double.infinity,
                      height: 43,
                      child:
                          ElevatedButton(
                        onPressed:
                            accepted ||
                                    _isProcessing
                                ? null
                                : _acceptOffer,
                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              websiteTeal,
                          disabledBackgroundColor:
                              accepted
                                  ? websiteTeal
                                  : Colors
                                      .grey
                                      .shade300,
                          foregroundColor:
                              Colors.white,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              7,
                            ),
                          ),
                        ),
                        child: _isProcessing
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child:
                                    CircularProgressIndicator(
                                  strokeWidth:
                                      2,
                                  color:
                                      Colors
                                          .white,
                                ),
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment
                                        .center,
                                children: [
                                  if (accepted)
                                    const Icon(
                                      Icons
                                          .check_circle_outline,
                                      size: 16,
                                      color:
                                          Colors
                                              .white,
                                    ),

                                  if (accepted)
                                    const SizedBox(
                                      width: 5,
                                    ),

                                  Text(
                                    accepted
                                        ? 'Offer Accepted'
                                        : 'Accept Offer',
                                    style:
                                        const TextStyle(
                                      fontSize:
                                          10,
                                      fontWeight:
                                          FontWeight
                                              .w700,
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),

                    const SizedBox(height: 7),

                    // ------------------------------------------------
                    // CANCEL BUTTON
                    // ------------------------------------------------

                    SizedBox(
                      width:
                          double.infinity,
                      height: 38,
                      child:
                          OutlinedButton(
                        onPressed:
                            accepted ||
                                    _isProcessing
                                ? null
                                : _cancelOffer,
                        style:
                            OutlinedButton
                                .styleFrom(
                          foregroundColor:
                              websiteTeal,
                          disabledForegroundColor:
                              Colors.grey,
                          side:
                              const BorderSide(
                            color:
                                websiteTeal,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(
                              7,
                            ),
                          ),
                        ),
                        child:
                            const Text(
                          'Cancel',
                          style:
                              TextStyle(
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // --------------------------------------------------------
      // WEBSITE BOTTOM NAVIGATION
      // --------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ------------------------------------------------------------
  // PRODUCT CARD
  // ------------------------------------------------------------

  Widget _machineCard(
    Map<String, dynamic> offer,
  ) {
    final String imagePath =
        _getProductImage(offer);

    final String productName =
        offer['name']?.toString() ??
            'Medical Equipment';

    final String sellerPrice =
        offer['sellerPrice']?.toString() ??
            'Seller’s Price ₹ 1,25,00,000';

    final String category =
        offer['category']?.toString() ??
            'Medical Equipment';

    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.center,
        children: [
          // ------------------------------------------------------
          // PRODUCT IMAGE
          // ------------------------------------------------------

          Container(
            width: 82,
            height: 72,
            padding:
                const EdgeInsets.all(4),
            decoration:
                BoxDecoration(
              color:
                  websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(
                7,
              ),
            ),
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(
                5,
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return Container(
                    color:
                        websiteLightTeal,
                    alignment:
                        Alignment.center,
                    child: const Icon(
                      Icons
                          .medical_services_outlined,
                      color:
                          websiteTeal,
                      size: 28,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          // ------------------------------------------------------
          // PRODUCT DETAILS
          // ------------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  productName,
                  maxLines: 2,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      const TextStyle(
                    fontSize: 10,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(
                  height: 4,
                ),

                Text(
                  sellerPrice,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(
                  height: 3,
                ),

                Text(
                  category,
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTeal,
                    fontWeight:
                        FontWeight.w600,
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