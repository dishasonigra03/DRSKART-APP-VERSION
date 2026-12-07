import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';


class ReportListingScreen extends StatefulWidget {
  const ReportListingScreen({super.key});

  @override
  State<ReportListingScreen> createState() =>
      _ReportListingScreenState();
}

class _ReportListingScreenState
    extends State<ReportListingScreen> {
  String? selectedReason;

  final TextEditingController detailsController =
      TextEditingController();

  final List<String> reasons = [
    'Incorrect Information',
    'Fake / Duplicate Listing',
    'Misleading Images',
    'Inappropriate Content',
    'Spam / Irrelevant',
    'Other',
  ];

  @override
  void dispose() {
    detailsController.dispose();
    super.dispose();
  }

  Widget _productCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(7),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/images/mri_machine.png',
              width: 48,
              height: 48,
              fit: BoxFit.contain,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return Text(
                  'Skyra',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: websiteTeal,
                  ),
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
                  'Siemens MAGNETOM Skyra 3T MRI\nMachine',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  '₹ 1,25,00,000',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  'Listed by MedEquip Solutions',
                  style: TextStyle(
                    fontSize: 8,
                    color: websiteNavy.withValues(
                      alpha: 0.55,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _reasonItem(String reason) {
    final bool selected = selectedReason == reason;

    return InkWell(
      onTap: () {
        setState(() {
          selectedReason = reason;
        });
      },
      child: Container(
        height: 31,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: websiteNavy.withValues(
                alpha: 0.08,
              ),
            ),
          ),
        ),
        child: Row(
          children: [
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              size: 16,
              color: selected
                  ? websiteTeal
                  : websiteNavy.withValues(
                      alpha: 0.55,
                    ),
            ),

            const SizedBox(width: 8),

            Text(
              reason,
              style: TextStyle(
                fontSize: 10,
                color: websiteNavy,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // HEADER NAVIGATION
  // ------------------------------------------------------------

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Shared website header
            WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  11,
                  10,
                  11,
                  15,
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
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Report Listing',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 10),

                    _productCard(),

                    const SizedBox(height: 13),

                    Text(
                      'Reason for Reporting',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 5),

                    ...reasons.map(_reasonItem),

                    const SizedBox(height: 12),

                    Text(
                      'Additional Details (Optional)',
                      style: TextStyle(
                        fontSize: 9,
                        color: websiteNavy.withValues(
                          alpha: 0.7,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Container(
                      height: 66,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: websiteNavy.withValues(
                            alpha: 0.15,
                          ),
                        ),
                        borderRadius:
                            BorderRadius.circular(7),
                      ),
                      child: TextField(
                        controller: detailsController,
                        maxLines: 4,
                        style: TextStyle(
                          fontSize: 9,
                          color: websiteNavy,
                        ),
                        decoration: InputDecoration(
                          hintText:
                              'Please provide more details...',
                          hintStyle: TextStyle(
                            fontSize: 9,
                            color: websiteNavy.withValues(
                              alpha: 0.4,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.all(9),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 33,
                      child: ElevatedButton(
                        onPressed: () {
                          // UI only
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteTeal,
                          foregroundColor:
                              Theme.of(context)
                                  .colorScheme
                                  .surface,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                        ),
                        child: const Text(
                          'Submit Report',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Shared website bottom navigation
            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }
}
