// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';

// class SaveProductScreen extends StatelessWidget {
//   const SaveProductScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ----------------------------------------------------------
//             // HEADER
//             // Keep shared WebsiteHeader.
//             // No onHome / onAdd parameters are passed.
//             // ----------------------------------------------------------
//             const WebsiteHeader(),

//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 15),

//                     Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: websiteTeal.withOpacity(0.12),
//                       ),
//                       child: const Icon(
//                         Icons.check_circle_outline,
//                         color: websiteTeal,
//                         size: 30,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     const Text(
//                       'Added to Wishlist!',
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: FontWeight.w700,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 15),

//                     _savedProduct(),

//                     const SizedBox(height: 12),

//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 10,
//                         vertical: 10,
//                       ),
//                       decoration: BoxDecoration(
//                         color: websiteTextGrey.withOpacity(0.10),
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                       child: const Row(
//                         children: [
//                           Icon(
//                             Icons.favorite,
//                             size: 14,
//                             color: websiteTeal,
//                           ),
//                           SizedBox(width: 6),
//                           Expanded(
//                             child: Text(
//                               'View Wishlist',
//                               style: TextStyle(
//                                 fontSize: 10,
//                                 fontWeight: FontWeight.w600,
//                                 color: websiteTeal,
//                               ),
//                             ),
//                           ),
//                           Icon(
//                             Icons.chevron_right,
//                             size: 16,
//                             color: websiteTeal,
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 18),

//                     const Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         'You may also like',
//                         style: TextStyle(
//                           fontSize: 10,
//                           fontWeight: FontWeight.w700,
//                           color: websiteNavy,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 9),

//                     Row(
//                       children: [
//                         Expanded(
//                           child: _similarProduct(
//                             title:
//                                 'GE Optima MR450w 1.5T MRI Machine',
//                             price: '₹ 85,00,000',
//                             brand: 'GE',
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: _similarProduct(
//                             title:
//                                 'Philips Ingenia 1.5T MRI Machine',
//                             price: '₹ 78,00,000',
//                             brand: 'Philips',
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // ----------------------------------------------------------
//             // BOTTOM NAVIGATION
//             // Keep shared WebsiteBottomNavigation.
//             // No onHome / onAdd parameters are passed.
//             // ----------------------------------------------------------
//             const WebsiteBottomNavigation(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _savedProduct() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: websiteTextGrey.withOpacity(0.10),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         children: [
//           Container(
//             width: 48,
//             height: 48,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               color: websiteTextGrey.withOpacity(0.25),
//               borderRadius: BorderRadius.circular(6),
//             ),
//             child: const Text(
//               'Skyra',
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: FontWeight.w600,
//                 color: websiteTeal,
//               ),
//             ),
//           ),

//           const SizedBox(width: 9),

//           const Expanded(
//             child: Text(
//               'Siemens MAGNETOM Skyra 3T MRI Machine\n₹ 1,25,00,000',
//               style: TextStyle(
//                 fontSize: 10,
//                 fontWeight: FontWeight.w600,
//                 color: websiteNavy,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _similarProduct({
//     required String title,
//     required String price,
//     required String brand,
//   }) {
//     return Container(
//       height: 135,
//       padding: const EdgeInsets.all(8),
//       decoration: BoxDecoration(
//         color: websiteTextGrey.withOpacity(0.10),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Stack(
//         children: [
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 height: 55,
//                 width: double.infinity,
//                 alignment: Alignment.center,
//                 decoration: BoxDecoration(
//                   color: websiteTextGrey.withOpacity(0.22),
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 child: Text(
//                   brand,
//                   style: const TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w700,
//                     color: websiteTeal,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 6),

//               Text(
//                 title,
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//                 style: const TextStyle(
//                   fontSize: 8,
//                   fontWeight: FontWeight.w600,
//                   color: websiteNavy,
//                 ),
//               ),

//               const SizedBox(height: 3),

//               Text(
//                 price,
//                 style: const TextStyle(
//                   fontSize: 9,
//                   fontWeight: FontWeight.w700,
//                   color: websiteNavy,
//                 ),
//               ),
//             ],
//           ),

//           const Positioned(
//             right: 2,
//             top: 2,
//             child: Icon(
//               Icons.favorite_border,
//               size: 15,
//               color: websiteTextGrey,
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

class SaveProductScreen extends StatefulWidget {
  const SaveProductScreen({super.key});

  @override
  State<SaveProductScreen> createState() =>
      _SaveProductScreenState();
}

class _SaveProductScreenState
    extends State<SaveProductScreen> {
  bool isSaved = true;
  bool similarProductOneSaved = false;
  bool similarProductTwoSaved = false;

  // ================================================================
  // HEADER NAVIGATION
  // ================================================================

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

  // ================================================================
  // WISHLIST
  // ================================================================

  void _toggleMainWishlist() {
    setState(() {
      isSaved = !isSaved;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isSaved
              ? 'Added to Wishlist.'
              : 'Removed from Wishlist.',
          style: const TextStyle(fontSize: 11),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _toggleSimilarProductOne() {
    setState(() {
      similarProductOneSaved =
          !similarProductOneSaved;
    });
  }

  void _toggleSimilarProductTwo() {
    setState(() {
      similarProductTwoSaved =
          !similarProductTwoSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ==========================================================
            // SHARED WEBSITE HEADER
            // ==========================================================

            WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            // ==========================================================
            // CONTENT
            // ==========================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    const SizedBox(height: 15),

                    // ==================================================
                    // SUCCESS ICON
                    // ==================================================

                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: websiteTeal.withValues(alpha: 0.12),
                      ),
                      child: const Icon(
                        Icons.check_circle_outline,
                        color: websiteTeal,
                        size: 30,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // TITLE
                    // ==================================================

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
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
                          'Added to Wishlist!',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 15),

                    // ==================================================
                    // SAVED PRODUCT
                    // ==================================================

                    _savedProduct(),

                    const SizedBox(height: 12),

                    // ==================================================
                    // VIEW WISHLIST
                    // ==================================================

                    InkWell(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Wishlist opened.',
                              style: TextStyle(fontSize: 11),
                            ),
                            backgroundColor: websiteNavy,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(7),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color:
                              websiteTextGrey.withValues(alpha: 0.10),
                          borderRadius:
                              BorderRadius.circular(7),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.favorite,
                              size: 14,
                              color: websiteTeal,
                            ),
                            SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                'View Wishlist',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: websiteTeal,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              size: 16,
                              color: websiteTeal,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ==================================================
                    // SIMILAR PRODUCTS
                    // ==================================================

                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'You may also like',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ),

                    const SizedBox(height: 9),

                    Row(
                      children: [
                        Expanded(
                          child: _similarProduct(
                            title:
                                'GE Optima MR450w 1.5T MRI Machine',
                            price: '₹ 85,00,000',
                            brand: 'GE',
                            image:
                                'assets/images/ge_mri_machine.png',
                            isSaved:
                                similarProductOneSaved,
                            onHeartTap:
                                _toggleSimilarProductOne,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _similarProduct(
                            title:
                                'Philips Ingenia 1.5T MRI Machine',
                            price: '₹ 78,00,000',
                            brand: 'Philips',
                            image:
                                'assets/images/philips_mri_machine.png',
                            isSaved:
                                similarProductTwoSaved,
                            onHeartTap:
                                _toggleSimilarProductTwo,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ==========================================================
            // SHARED WEBSITE BOTTOM NAVIGATION
            // ==========================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // SAVED PRODUCT
  // ================================================================

  Widget _savedProduct() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color:
                  websiteTextGrey.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(6),
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset(
              'assets/images/mri_machine.png',
              fit: BoxFit.contain,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return const Center(
                  child: Text(
                    'Skyra',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: websiteTeal,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 9),

          const Expanded(
            child: Text(
              'Siemens MAGNETOM Skyra 3T MRI Machine\n₹ 1,25,00,000',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),

          // ==========================================================
          // INTERACTIVE HEART
          // ==========================================================

          InkWell(
            onTap: _toggleMainWishlist,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(5),
              child: Icon(
                isSaved
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: 19,
                color: isSaved
                    ? websiteTeal
                    : websiteTextGrey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================================================================
  // SIMILAR PRODUCT
  // ================================================================

  Widget _similarProduct({
    required String title,
    required String price,
    required String brand,
    required String image,
    required bool isSaved,
    required VoidCallback onHeartTap,
  }) {
    return Container(
      height: 135,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              // ========================================================
              // PRODUCT IMAGE
              // ========================================================

              Container(
                height: 55,
                width: double.infinity,
                decoration: BoxDecoration(
                  color:
                      websiteTextGrey.withValues(alpha: 0.22),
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
                    return Center(
                      child: Text(
                        brand,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight:
                              FontWeight.w700,
                          color: websiteTeal,
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 6),

              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                price,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
            ],
          ),

          // ============================================================
          // INTERACTIVE HEART
          // ============================================================

          Positioned(
            right: 2,
            top: 2,
            child: InkWell(
              onTap: onHeartTap,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Icon(
                  isSaved
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 15,
                  color: isSaved
                      ? websiteTeal
                      : websiteTextGrey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
