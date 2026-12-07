import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class OffersSentScreen extends StatefulWidget {
  const OffersSentScreen({super.key});

  @override
  State<OffersSentScreen> createState() => _OffersSentScreenState();
}

class _OffersSentScreenState extends State<OffersSentScreen> {
  String _selectedFilter = 'All';

  final List<Map<String, dynamic>> _offers = [
    {
      'company': 'MedEquip Solutions',
      'product': 'Siemens MAGNETOM Skyra 3T MRI Machine',
      'price': '₹ 1,10,00,000',
      'status': 'Pending',
      'date': 'Offered on 16 May 2024',
      'initial': 'MRI',
      'image': 'assets/images/mri_machine.png',
    },
    {
      'company': 'GE Machine',
      'product': 'GE Optima XR220am X-Ray Machine',
      'price': '₹ 8,50,000',
      'status': 'Accepted',
      'date': 'Offered on 14 May 2024',
      'initial': 'GE',
      'image': 'assets/images/xray_machine.png',
    },
    {
      'company': 'Philips Affiniti 70 Ultrasound',
      'product': 'Philips Affiniti 70 Ultrasound',
      'price': '₹ 20,000',
      'status': 'Rejected',
      'date': 'Offered on 10 May 2024',
      'initial': 'Philips',
      'image': 'assets/images/ultrasound.png',
    },
  ];

  List<Map<String, dynamic>> get _filteredOffers {
    if (_selectedFilter == 'All') {
      return _offers;
    }

    return _offers.where((offer) {
      return offer['status'] == _selectedFilter;
    }).toList();
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Accepted':
        return Colors.green;

      case 'Rejected':
        return Colors.red;

      case 'Pending':
      default:
        return Colors.orange;
    }
  }

  void _selectFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // ------------------------------------------------------
            // WEBSITE HEADER
            // ------------------------------------------------------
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
                          builder: (_) =>
                              const SideMenuScreen(),
                        ),
                      );
                    },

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
              ),
            ),

            // ------------------------------------------------------
            // PAGE CONTENT
            // ------------------------------------------------------
            Expanded(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 6, 10, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Offers Sent',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ------------------------------------------------
                  // FILTERS
                  // ------------------------------------------------
                  SizedBox(
                    height: 43,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      children: [
                        _FilterChip(
                          text: 'All',
                          selected: _selectedFilter == 'All',
                          onTap: () => _selectFilter('All'),
                        ),
                        _FilterChip(
                          text: 'Pending',
                          selected:
                              _selectedFilter == 'Pending',
                          onTap: () =>
                              _selectFilter('Pending'),
                        ),
                        _FilterChip(
                          text: 'Accepted',
                          selected:
                              _selectedFilter == 'Accepted',
                          onTap: () =>
                              _selectFilter('Accepted'),
                        ),
                        _FilterChip(
                          text: 'Rejected',
                          selected:
                              _selectedFilter == 'Rejected',
                          onTap: () =>
                              _selectFilter('Rejected'),
                        ),
                      ],
                    ),
                  ),

                  // ------------------------------------------------
                  // OFFERS LIST
                  // ------------------------------------------------
                  Expanded(
                    child: _filteredOffers.isEmpty
                        ? const Center(
                            child: Text(
                              'No offers found',
                              style: TextStyle(
                                fontSize: 11,
                                color: websiteTextGrey,
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.only(
                              top: 4,
                            ),
                            itemCount:
                                _filteredOffers.length,
                            separatorBuilder: (_, _) =>
                                const Divider(
                              height: 1,
                              color: websiteBorder,
                            ),
                            itemBuilder:
                                (context, index) {
                              final offer =
                                  _filteredOffers[index];

                              final String status =
                                  offer['status']
                                      as String;

                              final String image =
                                  offer['image']
                                      as String;

                              return InkWell(
                                onTap: () {
                                  _showOfferDetails(
                                    context,
                                    offer,
                                  );
                                },
                                child: Padding(
                                  padding:
                                      const EdgeInsets
                                          .symmetric(
                                    horizontal: 11,
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,
                                    children: [
                                      // ------------------------------------------------
                                      // PRODUCT IMAGE
                                      // ------------------------------------------------
                                      Container(
                                        width: 58,
                                        height: 58,
                                        decoration:
                                            BoxDecoration(
                                          color:
                                              websiteLightTeal,
                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                            7,
                                          ),
                                          border:
                                              Border.all(
                                            color:
                                                websiteBorder,
                                          ),
                                        ),
                                        clipBehavior:
                                            Clip.antiAlias,
                                        child:
                                            Image.asset(
                                          image,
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
                                                  Alignment
                                                      .center,
                                              child: Text(
                                                offer[
                                                        'initial']
                                                    as String,
                                                maxLines: 1,
                                                overflow:
                                                    TextOverflow
                                                        .ellipsis,
                                                style:
                                                    const TextStyle(
                                                  fontSize: 7,
                                                  fontWeight:
                                                      FontWeight
                                                          .w700,
                                                  color:
                                                      websiteTeal,
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      const SizedBox(
                                        width: 9,
                                      ),

                                      // ------------------------------------------------
                                      // OFFER INFORMATION
                                      // ------------------------------------------------
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,
                                          children: [
                                            Text(
                                              offer[
                                                      'company']
                                                  as String,
                                              maxLines: 1,
                                              overflow:
                                                  TextOverflow
                                                      .ellipsis,
                                              style:
                                                  const TextStyle(
                                                fontSize: 9,
                                                fontWeight:
                                                    FontWeight
                                                        .w700,
                                                color:
                                                    websiteNavy,
                                              ),
                                            ),

                                            const SizedBox(
                                              height: 3,
                                            ),

                                            Text(
                                              offer[
                                                      'product']
                                                  as String,
                                              maxLines: 2,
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
                                              height: 4,
                                            ),

                                            Text(
                                              offer[
                                                      'price']
                                                  as String,
                                              style:
                                                  const TextStyle(
                                                fontSize: 10,
                                                fontWeight:
                                                    FontWeight
                                                        .w800,
                                                color:
                                                    Colors.black,
                                              ),
                                            ),

                                            const SizedBox(
                                              height: 3,
                                            ),

                                            Text(
                                              offer[
                                                      'date']
                                                  as String,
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

                                      const SizedBox(
                                        width: 5,
                                      ),

                                      // ------------------------------------------------
                                      // STATUS
                                      // ------------------------------------------------
                                      Container(
                                        padding:
                                            const EdgeInsets
                                                .symmetric(
                                          horizontal: 6,
                                          vertical: 3,
                                        ),
                                        decoration:
                                            BoxDecoration(
                                          color:
                                              _statusColor(
                                            status,
                                          ).withValues(alpha: .1),
                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          status,
                                          style: TextStyle(
                                            fontSize: 7,
                                            fontWeight:
                                                FontWeight
                                                    .w700,
                                            color:
                                                _statusColor(
                                              status,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------
      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ============================================================
  // OFFER DETAILS
  // ============================================================

  void _showOfferDetails(
    BuildContext context,
    Map<String, dynamic> offer,
  ) {
    final String company =
        offer['company'] as String;

    final String product =
        offer['product'] as String;

    final String price =
        offer['price'] as String;

    final String status =
        offer['status'] as String;

    final String initial =
        offer['initial'] as String;

    final String image =
        offer['image'] as String;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                // ------------------------------------------------
                // PRODUCT IMAGE + COMPANY
                // ------------------------------------------------
                Row(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: websiteLightTeal,
                        borderRadius:
                            BorderRadius.circular(8),
                        border: Border.all(
                          color: websiteBorder,
                        ),
                      ),
                      clipBehavior:
                          Clip.antiAlias,
                      child: Image.asset(
                        image,
                        fit: BoxFit.contain,
                        errorBuilder:
                            (
                          context,
                          error,
                          stackTrace,
                        ) {
                          return Center(
                            child: Text(
                              initial,
                              maxLines: 1,
                              overflow:
                                  TextOverflow.ellipsis,
                              style:
                                  const TextStyle(
                                fontSize: 9,
                                fontWeight:
                                    FontWeight.w700,
                                color:
                                    websiteTeal,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(
                      width: 10,
                    ),

                    Expanded(
                      child: Text(
                        company,
                        maxLines: 2,
                        overflow:
                            TextOverflow.ellipsis,
                        style:
                            const TextStyle(
                          fontSize: 13,
                          fontWeight:
                              FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 16,
                ),

                // ------------------------------------------------
                // PRODUCT
                // ------------------------------------------------
                Text(
                  product,
                  style: const TextStyle(
                    fontSize: 11,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                // ------------------------------------------------
                // PRICE
                // ------------------------------------------------
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                // ------------------------------------------------
                // STATUS
                // ------------------------------------------------
                Text(
                  'Status: $status',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: _statusColor(
                      status,
                    ),
                  ),
                ),

                const SizedBox(
                  height: 16,
                ),

                // ------------------------------------------------
                // CLOSE
                // ------------------------------------------------
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        sheetContext,
                      );
                    },
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          websiteTeal,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.white,
                        fontWeight:
                            FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ============================================================
// FILTER CHIP
// ============================================================

class _FilterChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(
          right: 6,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 5,
        ),
        decoration: BoxDecoration(
          color: selected
              ? websiteTeal
              : const Color(0xFFF3F5F5),
          borderRadius:
              BorderRadius.circular(13),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : websiteTextGrey,
          ),
        ),
      ),
    );
  }
}
