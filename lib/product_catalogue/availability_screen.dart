// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'ask_seller_screen.dart';

// class AvailabilityScreen extends StatefulWidget {
//   const AvailabilityScreen({super.key});

//   @override
//   State<AvailabilityScreen> createState() =>
//       _AvailabilityScreenState();
// }

// class _AvailabilityScreenState extends State<AvailabilityScreen> {
//   // ================================================================
//   // CALL SELLER
//   // ================================================================

//   void _callSeller() {
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text(
//             'Call Seller',
//             style: TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),
//           content: const Text(
//             'Would you like to call MedEquip Solutions?',
//             style: TextStyle(
//               fontSize: 13,
//               color: websiteTextGrey,
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//               },
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(
//                   color: websiteTextGrey,
//                 ),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text(
//                       'Calling MedEquip Solutions...',
//                     ),
//                   ),
//                 );
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: websiteTeal,
//                 foregroundColor: Colors.white,
//               ),
//               child: const Text('Call'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ================================================================
//   // REQUEST QUOTE / ASK SELLER
//   // ================================================================

//   void _openAskSeller() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const AskSellerScreen(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ============================================================
//             // TOP HEADER
//             // ============================================================

//             WebsiteHeader(
//               onMenu: () {
//                 Navigator.pop(context);
//               },
//               onCart: () {},
//               onNotification: () {},
//             ),

//             // ============================================================
//             // MAIN CONTENT
//             // ============================================================

//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 10,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Availability',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w700,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 8),

//                     const _ProductCard(),

//                     const SizedBox(height: 8),

//                     // ====================================================
//                     // STOCK STATUS
//                     // ====================================================

//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 5,
//                       ),
//                       decoration: BoxDecoration(
//                         color: websiteTeal.withOpacity(0.10),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: const Text(
//                         '🟢 In Stock • Ready to ship',
//                         style: TextStyle(
//                           fontSize: 7,
//                           fontWeight: FontWeight.w600,
//                           color: websiteTeal,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 8),

//                     // ====================================================
//                     // STOCK DETAILS
//                     // ====================================================

//                     _InfoCard(
//                       title: 'Stock Details',
//                       children: const [
//                         _InfoRow(
//                           label: 'Available Quantity',
//                           value: '1 Unit',
//                         ),
//                         _InfoRow(
//                           label: 'Reserved',
//                           value: '0 Unit',
//                         ),
//                         _InfoRow(
//                           label: 'Sold',
//                           value: '24 Units',
//                         ),
//                         _InfoRow(
//                           label: 'Last Updated',
//                           value: '10 May 2024',
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 7),

//                     // ====================================================
//                     // DELIVERY TIMELINE
//                     // ====================================================

//                     _InfoCard(
//                       title: 'Delivery Timeline',
//                       children: const [
//                         _InfoRow(
//                           label: 'Ready to Ship',
//                           value: 'Within 3-5 Days',
//                         ),
//                         _InfoRow(
//                           label: 'Estimated Delivery',
//                           value: '7-10 Days',
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 7),

//                     // ====================================================
//                     // NOTE
//                     // ====================================================

//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: websiteTextGrey.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(5),
//                       ),
//                       child: const Text(
//                         'Note: Availability can change. Please connect with the seller for latest status.',
//                         style: TextStyle(
//                           fontSize: 6.5,
//                           color: websiteTextGrey,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 14),
//                   ],
//                 ),
//               ),
//             ),

//             // ============================================================
//             // CALL SELLER + REQUEST QUOTE
//             // ============================================================

//             Padding(
//               padding: const EdgeInsets.fromLTRB(
//                 10,
//                 6,
//                 10,
//                 7,
//               ),
//               child: Row(
//                 children: [
//                   // ======================================================
//                   // CALL SELLER
//                   // ======================================================

//                   Expanded(
//                     child: SizedBox(
//                       height: 29,
//                       child: OutlinedButton.icon(
//                         onPressed: _callSeller,
//                         icon: const Icon(
//                           Icons.phone,
//                           size: 12,
//                           color: websiteTeal,
//                         ),
//                         label: const Text(
//                           'Call Seller',
//                           style: TextStyle(
//                             fontSize: 9,
//                             fontWeight: FontWeight.w600,
//                             color: websiteTeal,
//                           ),
//                         ),
//                         style: OutlinedButton.styleFrom(
//                           side: const BorderSide(
//                             color: websiteTeal,
//                           ),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(width: 6),

//                   // ======================================================
//                   // REQUEST QUOTE
//                   // ======================================================

//                   Expanded(
//                     child: SizedBox(
//                       height: 29,
//                       child: ElevatedButton(
//                         onPressed: _openAskSeller,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: websiteTeal,
//                           foregroundColor: Colors.white,
//                           elevation: 0,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(6),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: const Text(
//                           'Request Quote',
//                           style: TextStyle(
//                             fontSize: 9,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ============================================================
//             // EXISTING WEBSITE BOTTOM NAVIGATION
//             // ============================================================

//             const WebsiteBottomNavigation(
//               selectedIndex: 0,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ======================================================================
// // PRODUCT CARD
// // ======================================================================

// class _ProductCard extends StatelessWidget {
//   const _ProductCard();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(7),
//       decoration: BoxDecoration(
//         color: websiteTextGrey.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(7),
//       ),
//       child: Row(
//         children: [
//           // ============================================================
//           // PRODUCT IMAGE
//           // ============================================================

//           ProductImage(
//             image: 'assets/images/mri_machine.png',
//             width: 48,
//             height: 48,
//           ),

//           const SizedBox(width: 8),

//           // ============================================================
//           // PRODUCT DETAILS
//           // ============================================================

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Siemens MAGNETOM Skyra 3T MRI Machine',
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(
//                     fontSize: 7.5,
//                     fontWeight: FontWeight.w600,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 2),

//                 const Text(
//                   '₹ 1,25,00,000',
//                   style: TextStyle(
//                     fontSize: 9,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const Text(
//                   'Listed by MedEquip Solutions • Verified Seller',
//                   style: TextStyle(
//                     fontSize: 6,
//                     color: websiteTextGrey,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ======================================================================
// // INFO CARD
// // ======================================================================

// class _InfoCard extends StatelessWidget {
//   final String title;
//   final List<Widget> children;

//   const _InfoCard({
//     required this.title,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: websiteTextGrey.withOpacity(0.18),
//         ),
//         borderRadius: BorderRadius.circular(7),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 8,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 7),

//           ...children,
//         ],
//       ),
//     );
//   }
// }

// // ======================================================================
// // INFO ROW
// // ======================================================================

// class _InfoRow extends StatelessWidget {
//   final String label;
//   final String value;

//   const _InfoRow({
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         vertical: 3,
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 7,
//                 color: websiteTextGrey,
//               ),
//             ),
//           ),

//           Text(
//             value,
//             textAlign: TextAlign.right,
//             style: const TextStyle(
//               fontSize: 7,
//               fontWeight: FontWeight.w600,
//               color: websiteNavy,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/auth_guard.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

import 'ask_seller_screen.dart';

class AvailabilityScreen extends StatefulWidget {
  final String productName;
  final String category;
  final String price;
  final String image;
  final String location;
  final String sellerName;

  const AvailabilityScreen({
    super.key,
    required this.productName,
    required this.category,
    required this.price,
    required this.image,
    required this.location,
    this.sellerName = 'MedEquip Solutions',
  });

  @override
  State<AvailabilityScreen> createState() =>
      _AvailabilityScreenState();
}

class _AvailabilityScreenState extends State<AvailabilityScreen> {
  // ============================================================
  // HAMBURGER / SIDE MENU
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
  // CART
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
  // NOTIFICATIONS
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
  // CALL SELLER
  // ============================================================

  void _callSeller() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Call Seller',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: Text(
            'Would you like to call ${widget.sellerName}?',
            style: const TextStyle(
              fontSize: 13,
              color: websiteTextGrey,
            ),
          ),
          actions: [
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
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Calling ${widget.sellerName}...',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
              ),
              child: const Text('Call'),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // ASK SELLER / REQUEST QUOTE
  // ============================================================

  void _openAskSeller() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AskSellerScreen(
              productName:
                  'Siemens MAGNETOM Skyra 3T MRI Machine',
              category: widget.category,
              price: '₹ 1,25,00,000',
              image: 'assets/images/mri_machine.png',
              location: widget.location,
              sellerName: widget.sellerName,
            ),
          ),
        );
      },
      title: 'Contact Seller',
      message: 'Please log in or register to contact the seller regarding availability.',
    )) return;
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ======================================================
            // SHARED WEBSITE HEADER
            // ======================================================

            WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            // ======================================================
            // CONTENT
            // ======================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),

                    // ==================================================
                    // TITLE
                    // ==================================================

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
                          'Availability',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // ==================================================
                    // PRODUCT CARD
                    // ==================================================

                    const _ProductCard(),

                    const SizedBox(height: 8),

                    // ==================================================
                    // STOCK STATUS
                    // ==================================================

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: websiteTeal.withValues(alpha: 0.10),
                        borderRadius:
                            BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '🟢 In Stock • Ready to ship',
                        style: TextStyle(
                          fontSize: 7,
                          fontWeight: FontWeight.w600,
                          color: websiteTeal,
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ==================================================
                    // STOCK DETAILS
                    // ==================================================

                    const _InfoCard(
                      title: 'Stock Details',
                      children: [
                        _InfoRow(
                          label: 'Available Quantity',
                          value: '1 Unit',
                        ),
                        _InfoRow(
                          label: 'Reserved',
                          value: '0 Unit',
                        ),
                        _InfoRow(
                          label: 'Sold',
                          value: '24 Units',
                        ),
                        _InfoRow(
                          label: 'Last Updated',
                          value: '10 May 2024',
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    // ==================================================
                    // DELIVERY
                    // ==================================================

                    const _InfoCard(
                      title: 'Delivery Timeline',
                      children: [
                        _InfoRow(
                          label: 'Ready to Ship',
                          value: 'Within 3-5 Days',
                        ),
                        _InfoRow(
                          label: 'Estimated Delivery',
                          value: '7-10 Days',
                        ),
                      ],
                    ),

                    const SizedBox(height: 7),

                    // ==================================================
                    // LOCATION
                    // ==================================================

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: websiteTextGrey
                              .withValues(alpha: 0.18),
                        ),
                        borderRadius:
                            BorderRadius.circular(7),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: websiteTeal,
                          ),

                          const SizedBox(width: 6),

                          const Text(
                            'Seller Location',
                            style: TextStyle(
                              fontSize: 7,
                              color: websiteTextGrey,
                            ),
                          ),

                          const Spacer(),

                          Flexible(
                            child: Text(
                              widget.location,
                              textAlign: TextAlign.right,
                              overflow:
                                  TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 7,
                                fontWeight:
                                    FontWeight.w600,
                                color: websiteNavy,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 7),

                    // ==================================================
                    // NOTE
                    // ==================================================

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: websiteTextGrey
                            .withValues(alpha: 0.08),
                        borderRadius:
                            BorderRadius.circular(5),
                      ),
                      child: const Text(
                        'Note: Availability can change. Please connect with the seller for latest status.',
                        style: TextStyle(
                          fontSize: 6.5,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            // ============================================================
            // BUTTONS
            // ============================================================

            Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                6,
                10,
                7,
              ),
              child: Row(
                children: [
                  // ======================================================
                  // CALL SELLER
                  // ======================================================

                  Expanded(
                    child: SizedBox(
                      height: 29,
                      child: OutlinedButton.icon(
                        onPressed: _callSeller,
                        icon: const Icon(
                          Icons.phone,
                          size: 12,
                          color: websiteTeal,
                        ),
                        label: const Text(
                          'Call Seller',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: websiteTeal,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: websiteTeal,
                          ),
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 6),

                  // ======================================================
                  // REQUEST QUOTE
                  // ======================================================

                  Expanded(
                    child: SizedBox(
                      height: 29,
                      child: ElevatedButton(
                        onPressed: _openAskSeller,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteTeal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Text(
                          'Request Quote',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ============================================================
            // BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================================
// PRODUCT CARD
// ======================================================================

class _ProductCard extends StatelessWidget {
  const _ProductCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ============================================================
          // MRI IMAGE
          // ============================================================

          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: websiteTextGrey.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                'assets/images/mri_machine.png',
                width: 58,
                height: 58,
                fit: BoxFit.contain,
                errorBuilder:
                    (context, error, stackTrace) {
                  return const Icon(
                    Icons.medical_services_outlined,
                    size: 26,
                    color: websiteTeal,
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 9),

          // ============================================================
          // MACHINE NAME + PRICE
          // ============================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Siemens MAGNETOM Skyra 3T MRI Machine',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  '₹ 1,25,00,000',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Listed by MedEquip Solutions • Verified Seller',
                  style: TextStyle(
                    fontSize: 6,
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

// ======================================================================
// INFO CARD
// ======================================================================

class _InfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _InfoCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteTextGrey.withValues(alpha: 0.18),
        ),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 7),

          ...children,
        ],
      ),
    );
  }
}

// ======================================================================
// INFO ROW
// ======================================================================

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 3,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),
          ),

          Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 7,
              fontWeight: FontWeight.w600,
              color: websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}
