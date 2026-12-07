import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class RejectOfferScreen extends StatefulWidget {
  final Map<String, dynamic> offer;

  const RejectOfferScreen({
    super.key,
    required this.offer,
  });

  @override
  State<RejectOfferScreen> createState() =>
      _RejectOfferScreenState();
}

class _RejectOfferScreenState
    extends State<RejectOfferScreen> {
  final TextEditingController reasonController =
      TextEditingController();

  final TextEditingController messageController =
      TextEditingController();

  bool isRejecting = false;

  @override
  void dispose() {
    reasonController.dispose();
    messageController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // OPEN SIDE MENU
  // ------------------------------------------------------------

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // IMAGE PATH
  // ------------------------------------------------------------

  String _getImagePath(
    String equipmentName,
    String category,
  ) {
    final String name =
        equipmentName.toLowerCase();

    final String type =
        category.toLowerCase();

    // MRI
    if (name.contains('mri') ||
        type.contains('mri')) {
      return 'assets/images/mri_machine.png';
    }

    // Ultrasound
    if (name.contains('ultrasound') ||
        type.contains('ultrasound') ||
        type.contains('philips')) {
      return 'assets/images/ultrasound.png';
    }

    // Anaesthesia
    if (name.contains('anaesthesia') ||
        name.contains('anesthesia') ||
        name.contains('dräger') ||
        name.contains('drager') ||
        type.contains('dräger') ||
        type.contains('drager')) {
      return 'assets/images/anesthesia_ventilator.png';
    }

    // X-Ray
    if (name.contains('x-ray') ||
        name.contains('xray') ||
        type.contains('x-ray') ||
        type.contains('xray')) {
      return 'assets/images/xray_machine.png';
    }

    // CT
    if (name.contains('ct scanner') ||
        name.contains('ct scan') ||
        type.contains('ct')) {
      return 'assets/images/somatom_ct_scanner.png';
    }

    // Patient Monitor
    if (name.contains('patient monitor') ||
        type.contains('patient monitor')) {
      return 'assets/images/patient_monitor.png';
    }

    // ECG
    if (name.contains('ecg') ||
        name.contains('cardiograph') ||
        type.contains('ecg')) {
      return 'assets/images/ecg_cardiograph.png';
    }

    // Cath Lab
    if (name.contains('cath lab') ||
        type.contains('cath lab')) {
      return 'assets/images/philips_cath_lab.png';
    }

    // Default
    return 'assets/images/mri_machine.png';
  }

  // ------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> offer =
        widget.offer;

    final String equipmentName =
        (offer['name'] ?? 'Medical Equipment')
            .toString();

    final String offerPrice =
        (offer['offer'] ?? '₹ 0')
            .toString();

    final String category =
        (offer['category'] ?? 'Medical')
            .toString();

    return Scaffold(
      backgroundColor: Colors.white,

      // --------------------------------------------------------
      // WEBSITE HEADER
      // --------------------------------------------------------

      appBar: PreferredSize(
        preferredSize:
            const Size.fromHeight(60),
        child: WebsiteHeader(
          onMenu: _openSideMenu,

           onCart: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const ShoppingCartScreen(),
              ),
            );
          },

          onNotification: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const NotificationsScreen(),
              ),
            );
          },
        ),
      ),

      // --------------------------------------------------------
      // BODY
      // --------------------------------------------------------

      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),

              // ------------------------------------------------
              // PAGE HEADING
              // ------------------------------------------------

              Align(
                alignment:
                    Alignment.centerLeft,
                child: Row(
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints(
                        minWidth: 30,
                        minHeight: 30,
                      ),
                      onPressed: () {
                        Navigator.pop(
                          context,
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 20,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Text(
                      'Reject Offer',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                            FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 6),

              // ------------------------------------------------
              // EQUIPMENT CARD
              // ------------------------------------------------

              _machineCard(
                equipmentName:
                    equipmentName,
                category: category,
                offerPrice: offerPrice,
              ),

              const SizedBox(height: 13),

              // ------------------------------------------------
              // BUYER'S OFFER
              // ------------------------------------------------

              _fieldLabel(
                "Buyer's Offer",
              ),

              const SizedBox(height: 5),

              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 10,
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
                    color:
                        websiteBorder,
                  ),
                ),
                child: Text(
                  offerPrice,
                  style:
                      const TextStyle(
                    color:
                        websiteTeal,
                    fontSize: 15,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 13),

              // ------------------------------------------------
              // REASON
              // ------------------------------------------------

              _fieldLabel(
                'Reason for rejection (Optional)',
              ),

              const SizedBox(height: 5),

              TextField(
                controller:
                    reasonController,
                textInputAction:
                    TextInputAction.next,
                style:
                    const TextStyle(
                  fontSize: 10,
                ),
                decoration:
                    InputDecoration(
                  hintText:
                      'Price is too low',
                  hintStyle:
                      const TextStyle(
                    fontSize: 10,
                    color:
                        websiteTextGrey,
                  ),
                  contentPadding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 10,
                    vertical: 11,
                  ),
                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                  ),
                  enabledBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                  ),
                  focusedBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteTeal,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 13),

              // ------------------------------------------------
              // MESSAGE
              // ------------------------------------------------

              _fieldLabel(
                'Message to Buyer (Optional)',
              ),

              const SizedBox(height: 5),

              TextField(
                controller:
                    messageController,
                maxLines: 4,
                maxLength: 200,
                style:
                    const TextStyle(
                  fontSize: 10,
                ),
                decoration:
                    InputDecoration(
                  hintText:
                      'Thank you for your offer. Unfortunately, it is lower than our expected price.',
                  hintStyle:
                      const TextStyle(
                    fontSize: 9,
                    color:
                        websiteTextGrey,
                  ),
                  contentPadding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  counterStyle:
                      const TextStyle(
                    fontSize: 7,
                    color:
                        websiteTextGrey,
                  ),
                  border:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                  ),
                  enabledBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                  ),
                  focusedBorder:
                      OutlineInputBorder(
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                    borderSide:
                        const BorderSide(
                      color:
                          websiteTeal,
                    ),
                  ),
                ),
              ),

              const Spacer(),

              // ------------------------------------------------
              // REJECT BUTTON
              // ------------------------------------------------

              SizedBox(
                width: double.infinity,
                height: 43,
                child: ElevatedButton(
                  onPressed:
                      isRejecting
                          ? null
                          : _rejectOffer,
                  style:
                      ElevatedButton
                          .styleFrom(
                    backgroundColor:
                        const Color(
                      0xFFD92929,
                    ),
                    disabledBackgroundColor:
                        Colors.grey.shade300,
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
                  child: isRejecting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                            color:
                                Colors.white,
                          ),
                        )
                      : const Text(
                          'Reject Offer',
                          style:
                              TextStyle(
                            fontSize: 10,
                            fontWeight:
                                FontWeight
                                    .w600,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),

      // --------------------------------------------------------
      // BOTTOM NAVIGATION
      // --------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),

      // --------------------------------------------------------
      // FLOATING SELL BUTTON
      // --------------------------------------------------------

      floatingActionButton:
          FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/sell',
          );
        },
        backgroundColor:
            websiteTeal,
        elevation: 2,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation
              .centerDocked,
    );
  }

  // ------------------------------------------------------------
  // FIELD LABEL
  // ------------------------------------------------------------

  Widget _fieldLabel(
    String text,
  ) {
    return Align(
      alignment:
          Alignment.centerLeft,
      child: Text(
        text,
        style:
            const TextStyle(
          fontSize: 8,
          color:
              websiteTextGrey,
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // EQUIPMENT CARD
  // ------------------------------------------------------------

  Widget _machineCard({
    required String equipmentName,
    required String category,
    required String offerPrice,
  }) {
    final String imagePath =
        _getImagePath(
      equipmentName,
      category,
    );

    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(10),
      decoration:
          BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: [
          // ----------------------------------------------------
          // PRODUCT IMAGE
          // ----------------------------------------------------

          Container(
            width: 75,
            height: 65,
            decoration:
                BoxDecoration(
              color:
                  websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(
                7,
              ),
            ),
            clipBehavior:
                Clip.antiAlias,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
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
                  child:
                      const Icon(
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

          const SizedBox(width: 10),

          // ----------------------------------------------------
          // EQUIPMENT DETAILS
          // ----------------------------------------------------

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                Text(
                  equipmentName,
                  maxLines: 2,
                  overflow:
                      TextOverflow
                          .ellipsis,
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
                  'Seller’s Price ₹ 1,25,00,000',
                  maxLines: 1,
                  overflow:
                      TextOverflow
                          .ellipsis,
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
                      TextOverflow
                          .ellipsis,
                  style:
                      const TextStyle(
                    fontSize: 8,
                    fontWeight:
                        FontWeight.w600,
                    color:
                        websiteTeal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // REJECT OFFER
  // ------------------------------------------------------------

  Future<void> _rejectOffer() async {
    if (isRejecting) {
      return;
    }

    setState(() {
      isRejecting = true;
    });

    await Future.delayed(
      const Duration(
        milliseconds: 300,
      ),
    );

    if (!mounted) {
      return;
    }

    // ----------------------------------------------------------
    // UPDATE OFFER
    // ----------------------------------------------------------

    widget.offer['status'] =
        'Rejected';

    widget.offer['color'] =
        Colors.red;

    widget.offer[
            'rejectionReason'] =
        reasonController.text.trim();

    widget.offer[
            'rejectionMessage'] =
        messageController.text.trim();

    setState(() {
      isRejecting = false;
    });

    // ----------------------------------------------------------
    // RETURN TO OFFERS RECEIVED
    // ----------------------------------------------------------

    Navigator.pop(
      context,
      true,
    );
  }
}