// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'ask_seller_screen.dart';

// class SpecificationsScreen extends StatelessWidget {
//   const SpecificationsScreen({super.key});

//   // ============================================================
//   // CALL SELLER
//   // ============================================================

//   void _callSeller(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (dialogContext) {
//         return AlertDialog(
//           title: const Text(
//             'Call Seller',
//             style: TextStyle(
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),
//           content: const Text(
//             'Would you like to contact the seller regarding this MRI machine?',
//             style: TextStyle(
//               fontSize: 12,
//             ),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext);
//               },
//               child: const Text(
//                 'Cancel',
//                 style: TextStyle(
//                   color: websiteTextGrey,
//                 ),
//               ),
//             ),
//             ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.pop(dialogContext);

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(
//                     content: Text(
//                       'Seller contact functionality will open here.',
//                     ),
//                     duration: Duration(seconds: 2),
//                     behavior: SnackBarBehavior.floating,
//                   ),
//                 );
//               },
//               icon: const Icon(
//                 Icons.phone,
//                 size: 14,
//               ),
//               label: const Text(
//                 'Call',
//                 style: TextStyle(
//                   fontSize: 11,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: websiteTeal,
//                 foregroundColor: Colors.white,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ============================================================
//   // REQUEST QUOTE
//   // ============================================================

//   void _requestQuote(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const AskSellerScreen(productName: '', category: '', price: '', image: '', location: '',),
//       ),
//     );
//   }

//   // ============================================================
//   // CART
//   // ============================================================

//   void _openCart(BuildContext context) {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(18),
//         ),
//       ),
//       builder: (sheetContext) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(
//               20,
//               16,
//               20,
//               20,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Container(
//                   width: 40,
//                   height: 4,
//                   decoration: BoxDecoration(
//                     color: websiteTextGrey.withOpacity(0.35),
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 const Icon(
//                   Icons.shopping_cart_outlined,
//                   size: 35,
//                   color: websiteTeal,
//                 ),

//                 const SizedBox(height: 10),

//                 const Text(
//                   'Your Cart',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 7),

//                 const Text(
//                   'Your cart is currently empty.',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: websiteTextGrey,
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 SizedBox(
//                   width: double.infinity,
//                   height: 38,
//                   child: OutlinedButton(
//                     onPressed: () {
//                       Navigator.pop(sheetContext);
//                     },
//                     style: OutlinedButton.styleFrom(
//                       side: const BorderSide(
//                         color: websiteTeal,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                     ),
//                     child: const Text(
//                       'Continue Browsing',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: websiteTeal,
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ============================================================
//   // NOTIFICATIONS
//   // ============================================================

//   void _openNotifications(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (dialogContext) {
//         return AlertDialog(
//           title: const Text(
//             'Notifications',
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),
//           content: const Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(
//                 Icons.notifications_none,
//                 size: 42,
//                 color: websiteTeal,
//               ),
//               SizedBox(height: 12),
//               Text(
//                 'You have no new notifications.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 11,
//                   color: websiteTextGrey,
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(dialogContext);
//               },
//               child: const Text(
//                 'Close',
//                 style: TextStyle(
//                   color: websiteTeal,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   // ============================================================
//   // BUILD
//   // ============================================================

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       body: SafeArea(
//         child: Column(
//           children: [
//             // ======================================================
//             // EXISTING WEBSITE HEADER
//             // ======================================================

//             WebsiteHeader(
//               onMenu: () {
//                 Navigator.pop(context);
//               },
//               onCart: () {
//                 _openCart(context);
//               },
//               onNotification: () {
//                 _openNotifications(context);
//               },
//             ),

//             // ======================================================
//             // MAIN CONTENT
//             // ======================================================

//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // ------------------------------------------------
//                     // PAGE TITLE
//                     // ------------------------------------------------

//                     const Padding(
//                       padding: EdgeInsets.fromLTRB(
//                         10,
//                         7,
//                         10,
//                         6,
//                       ),
//                       child: Align(
//                         alignment: Alignment.centerLeft,
//                         child: Text(
//                           'Specifications',
//                           style: TextStyle(
//                             fontSize: 10,
//                             fontWeight: FontWeight.w700,
//                             color: websiteNavy,
//                           ),
//                         ),
//                       ),
//                     ),

//                     // ------------------------------------------------
//                     // SPECIFICATIONS
//                     // ------------------------------------------------

//                     const _SpecificationItem(
//                       icon: Icons.access_time,
//                       title: 'Magnet Type',
//                       value: 'Superconducting',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.bolt_outlined,
//                       title: 'Magnet Strength',
//                       value: '3 Tesla',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.circle_outlined,
//                       title: 'Bore Size',
//                       value: '70 cm',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.bar_chart,
//                       title: 'Gradient',
//                       value: '45 mT/m',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.monitor_heart_outlined,
//                       title: 'RF System',
//                       value: 'Tim (32 Channel)',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.business_center_outlined,
//                       title: 'Patient Table',
//                       value: 'Motorized',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.desktop_windows_outlined,
//                       title: 'Software',
//                       value: 'syngo MR XA11',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.bolt_outlined,
//                       title: 'Power Requirement',
//                       value: '415V, 3 Phase, 50Hz',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.home_outlined,
//                       title: 'Installation',
//                       value: 'Floor Mounted',
//                     ),

//                     const _SpecificationItem(
//                       icon: Icons.check_circle_outline,
//                       title: 'Condition',
//                       value: 'Excellent',
//                     ),

//                     const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//             ),

//             // ======================================================
//             // CALL SELLER + REQUEST QUOTE
//             // ======================================================

//             Padding(
//               padding: const EdgeInsets.fromLTRB(
//                 10,
//                 3,
//                 10,
//                 7,
//               ),
//               child: Row(
//                 children: [
//                   // --------------------------------------------------
//                   // CALL SELLER
//                   // --------------------------------------------------

//                   Expanded(
//                     child: SizedBox(
//                       height: 30,
//                       child: OutlinedButton.icon(
//                         onPressed: () {
//                           _callSeller(context);
//                         },
//                         icon: const Icon(
//                           Icons.phone,
//                           size: 11,
//                           color: websiteTeal,
//                         ),
//                         label: const Text(
//                           'Call Seller',
//                           style: TextStyle(
//                             fontSize: 8,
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

//                   const SizedBox(width: 5),

//                   // --------------------------------------------------
//                   // REQUEST QUOTE
//                   // --------------------------------------------------

//                   Expanded(
//                     child: SizedBox(
//                       height: 30,
//                       child: ElevatedButton(
//                         onPressed: () {
//                           _requestQuote(context);
//                         },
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
//                             fontSize: 8,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ======================================================
//             // EXISTING WEBSITE BOTTOM NAVIGATION
//             // ======================================================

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
// // SPECIFICATION ITEM
// // ======================================================================

// class _SpecificationItem extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _SpecificationItem({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 42,
//       margin: const EdgeInsets.symmetric(
//         horizontal: 10,
//       ),
//       decoration: BoxDecoration(
//         border: Border(
//           bottom: BorderSide(
//             color: websiteTextGrey.withOpacity(0.18),
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           // ----------------------------------------------------------
//           // ICON
//           // ----------------------------------------------------------

//           SizedBox(
//             width: 25,
//             child: Icon(
//               icon,
//               size: 18,
//               color: websiteTeal,
//             ),
//           ),

//           const SizedBox(width: 5),

//           // ----------------------------------------------------------
//           // TITLE
//           // ----------------------------------------------------------

//           Expanded(
//             child: Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 8,
//                 color: websiteTextGrey,
//               ),
//             ),
//           ),

//           // ----------------------------------------------------------
//           // VALUE
//           // ----------------------------------------------------------

//           Flexible(
//             child: Text(
//               value,
//               textAlign: TextAlign.right,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                 fontSize: 7.5,
//                 fontWeight: FontWeight.w600,
//                 color: websiteNavy,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import 'warranty_details_screen.dart';

class SpecificationsScreen extends StatelessWidget {
  final String productName;
  final String image;
  final int? imageIndex;

  const SpecificationsScreen({
    super.key,
    required this.productName,
    required this.image,
    this.imageIndex,
  });

  // ============================================================
  // IMAGE PATH
  // ============================================================

  static const String mriMachineImage =
      'assets/images/mri_machine.png';

  // ============================================================
  // GET SPECIFICATION TITLE
  // ============================================================

  String _getSpecificationTitle() {
    if (imageIndex == null) {
      return 'Product Specifications';
    }

    switch (imageIndex) {
      case 0:
        return 'Machine Specifications';

      case 1:
        return 'Control Panel Specifications';

      case 2:
        return 'Patient Table Specifications';

      case 3:
        return 'Magnet Specifications';

      case 4:
        return 'Cooling System Specifications';

      default:
        return 'Product Specifications';
    }
  }

  // ============================================================
  // GET SPECIFICATION DESCRIPTION
  // ============================================================

  String _getSpecificationDescription() {
    if (imageIndex == null) {
      return 'Complete technical specifications and equipment details.';
    }

    switch (imageIndex) {
      case 0:
        return 'Technical specifications of the complete equipment.';

      case 1:
        return 'Details and specifications of the control panel.';

      case 2:
        return 'Details and specifications of the patient table.';

      case 3:
        return 'Technical information about the magnet system.';

      case 4:
        return 'Technical information about the cooling system.';

      default:
        return 'Technical specifications and equipment details.';
    }
  }

  // ============================================================
  // OPEN CART
  // ============================================================

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ============================================================
  // OPEN NOTIFICATIONS
  // ============================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // OPEN WARRANTY DETAILS
  // ============================================================

  void _openWarrantyDetails(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const WarrantyDetailsScreen(),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final String displayProductName =
        productName.isEmpty
            ? 'Siemens MAGNETOM Skyra 3T MRI Machine'
            : productName;

    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // HEADER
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
                    builder: (_) =>
                        const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                _openCart(context);
              },
              onNotification: () {
                _openNotifications(context);
              },
            ),
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    // ==================================================
                    // BACK + TITLE + WARRANTY BUTTON
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 4,
                      ),
                      child: SizedBox(
                        height: 40,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 28,
                            height: 32,
                            child: IconButton(
                              onPressed: () => Navigator.pop(context),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(
                                minWidth: 28,
                                minHeight: 32,
                              ),
                              icon: const Icon(
                                Icons.chevron_left,
                                size: 22,
                                color: websiteNavy,
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Text(
                              _getSpecificationTitle(),
                              style:
                                  const TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    FontWeight.w700,
                                color: websiteNavy,
                              ),
                            ),
                          ),

                          // ==================================================
                          // CHECK WARRANTY DETAILS
                          // ==================================================

                          SizedBox(
                            height: 30,
                            child: OutlinedButton.icon(
                              onPressed: () {
                                _openWarrantyDetails(
                                  context,
                                );
                              },
                              icon: const Icon(
                                Icons.verified_outlined,
                                size: 13,
                              ),
                              label: const Text(
                                'Check Warranty Details',
                                style: TextStyle(
                                  fontSize: 8,
                                  fontWeight:
                                      FontWeight.w700,
                                ),
                              ),
                              style:
                                  OutlinedButton.styleFrom(
                                foregroundColor:
                                    websiteNavy,
                                side:
                                    const BorderSide(
                                  color: websiteNavy,
                                ),
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 7,
                                ),
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(6),
                                ),
                              ),
                            ),
                          ),
                        ],
                        ),
                      ),
                    ),

                    // ==================================================
                    // PRODUCT IMAGE
                    // ==================================================

                    _buildProductImage(),

                    const SizedBox(height: 12),

                    // ==================================================
                    // PRODUCT NAME
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Text(
                        displayProductName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight:
                              FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    // ==================================================
                    // DESCRIPTION
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Text(
                        _getSpecificationDescription(),
                        style: const TextStyle(
                          fontSize: 8,
                          height: 1.5,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    // ==================================================
                    // SPECIFICATION CARD
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child:
                          _buildSpecificationCard(),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // ADDITIONAL INFORMATION
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child:
                          _buildAdditionalInformation(),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ======================================================
            // BOTTOM NAVIGATION
            // ======================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // PRODUCT IMAGE
  // ============================================================

  Widget _buildProductImage() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      width: double.infinity,
      height: 190,
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(10),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: ClipRRect(
        borderRadius:
            BorderRadius.circular(10),
        child: image.isEmpty
            ? Image.asset(
                mriMachineImage,
                fit: BoxFit.contain,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Center(
                    child: Icon(
                      Icons
                          .medical_services_outlined,
                      color: websiteTeal,
                      size: 55,
                    ),
                  );
                },
              )
            : Image.asset(
                image,
                fit: BoxFit.contain,
                errorBuilder:
                    (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Center(
                    child: Icon(
                      Icons
                          .medical_services_outlined,
                      color: websiteTeal,
                      size: 55,
                    ),
                  );
                },
              ),
      ),
    );
  }

  // ============================================================
  // SPECIFICATION CARD
  // ============================================================

  Widget _buildSpecificationCard() {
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
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            _getSpecificationTitle(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          _specificationRow(
            'Manufacturer',
            'Siemens',
          ),

          _specificationRow(
            'Model',
            'MAGNETOM Skyra',
          ),

          _specificationRow(
            'Equipment Type',
            'MRI Machine',
          ),

          _specificationRow(
            'Magnetic Field',
            '3.0 Tesla',
          ),

          _specificationRow(
            'System Type',
            'Whole Body MRI',
          ),

          _specificationRow(
            'Condition',
            'Used',
          ),

          _specificationRow(
            'Age',
            '3 Years Old',
          ),

          _specificationRow(
            'Application',
            'Diagnostic Imaging',
          ),

          _specificationRow(
            'Availability',
            'In Stock',
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ADDITIONAL INFORMATION
  // ============================================================

  Widget _buildAdditionalInformation() {
    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Additional Information',
            style: TextStyle(
              fontSize: 11,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          _additionalRow(
            Icons.check_circle_outline,
            'Equipment inspection available',
          ),

          _additionalRow(
            Icons.build_outlined,
            'Installation support available',
          ),

          _additionalRow(
            Icons.description_outlined,
            'Technical documents available',
          ),

          _additionalRow(
            Icons.local_shipping_outlined,
            'Shipping and delivery can be arranged',
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SPECIFICATION ROW
  // ============================================================

  Widget _specificationRow(
    String label,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style:
                  const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            flex: 1,
            child: Text(
              value,
              textAlign:
                  TextAlign.right,
              style:
                  const TextStyle(
                fontSize: 8,
                fontWeight:
                    FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ADDITIONAL ROW
  // ============================================================

  Widget _additionalRow(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding:
          const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 15,
            color: websiteTeal,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              text,
              style:
                  const TextStyle(
                fontSize: 8,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
