// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';

// class ShareProductScreen extends StatelessWidget {
//   const ShareProductScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Column(
//           children: [
//             // ----------------------------------------------------------
//             // HEADER
//             // ----------------------------------------------------------
//             const WebsiteHeader(),

//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _productCard(),

//                     const SizedBox(height: 15),

//                     const Text(
//                       'Share via',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 10),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         _shareIcon(
//                           Icons.phone_android,
//                           'WhatsApp',
//                         ),
//                         _shareIcon(
//                           Icons.send,
//                           'Telegram',
//                         ),
//                         _shareIcon(
//                           Icons.email_outlined,
//                           'Email',
//                         ),
//                         _shareIcon(
//                           Icons.sms_outlined,
//                           'SMS',
//                         ),
//                         _shareIcon(
//                           Icons.more_horiz,
//                           'More',
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 18),

//                     const Text(
//                       'Share Link',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 7),

//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 5,
//                       ),
//                       decoration: BoxDecoration(
//                         color: websiteTextGrey.withOpacity(0.10),
//                         borderRadius: BorderRadius.circular(6),
//                       ),
//                       child: Row(
//                         children: [
//                           const Expanded(
//                             child: Text(
//                               'https://drskart.com/product/12345',
//                               style: TextStyle(
//                                 fontSize: 8,
//                                 color: websiteTextGrey,
//                               ),
//                             ),
//                           ),
//                           SizedBox(
//                             height: 27,
//                             child: ElevatedButton(
//                               onPressed: () {},
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: websiteTeal,
//                                 foregroundColor: Colors.white,
//                                 elevation: 0,
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                 ),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(5),
//                                 ),
//                               ),
//                               child: const Text(
//                                 'Copy',
//                                 style: TextStyle(
//                                   fontSize: 8,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 18),

//                     const Text(
//                       'Share to Social Media',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         _socialIcon(
//                           Icons.facebook,
//                           'Facebook',
//                         ),
//                         _socialIcon(
//                           Icons.business_center,
//                           'LinkedIn',
//                         ),
//                         _socialIcon(
//                           Icons.alternate_email,
//                           'Twitter',
//                         ),
//                         _socialIcon(
//                           Icons.camera_alt_outlined,
//                           'Instagram',
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // ----------------------------------------------------------
//             // BOTTOM NAVIGATION
//             // ----------------------------------------------------------
//             const WebsiteBottomNavigation(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _productCard() {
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
//             width: 50,
//             height: 50,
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
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Siemens MAGNETOM Skyra 3T MRI Machine',
//                   style: TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w600,
//                     color: websiteNavy,
//                   ),
//                 ),
//                 SizedBox(height: 4),
//                 Text(
//                   '₹ 1,25,00,000',
//                   style: TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),
//                 SizedBox(height: 2),
//                 Text(
//                   'Listed by MedEquip Solutions',
//                   style: TextStyle(
//                     fontSize: 8,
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

//   Widget _shareIcon(
//     IconData icon,
//     String label,
//   ) {
//     return Column(
//       children: [
//         Container(
//           width: 36,
//           height: 36,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: websiteTeal.withOpacity(0.10),
//           ),
//           child: Icon(
//             icon,
//             size: 18,
//             color: websiteTeal,
//           ),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 8,
//             color: websiteTextGrey,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _socialIcon(
//     IconData icon,
//     String label,
//   ) {
//     return Column(
//       children: [
//         Container(
//           width: 34,
//           height: 34,
//           decoration: BoxDecoration(
//             shape: BoxShape.circle,
//             color: websiteTeal.withOpacity(0.10),
//           ),
//           child: Icon(
//             icon,
//             size: 17,
//             color: websiteTeal,
//           ),
//         ),
//         const SizedBox(height: 5),
//         Text(
//           label,
//           style: const TextStyle(
//             fontSize: 8,
//             color: websiteTextGrey,
//           ),
//         ),
//       ],
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class ShareProductScreen extends StatelessWidget {
  const ShareProductScreen({super.key});

  // ================================================================
  // HEADER NAVIGATION
  // ================================================================

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ================================================================
  // SHARE ACTION
  // ================================================================

  void _shareAction(
    BuildContext context,
    String platform,
  ) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Share via $platform selected.',
          style: const TextStyle(
            fontSize: 11,
          ),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // ================================================================
  // COPY LINK
  // ================================================================

  void _copyLink(BuildContext context) {
    Clipboard.setData(
      const ClipboardData(
        text: 'https://drskart.com/product/12345',
      ),
    );

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Product link copied.',
          style: TextStyle(
            fontSize: 11,
          ),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 1),
      ),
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
            // ==========================================================
            // SHARED WEBSITE HEADER
            // ==========================================================

            WebsiteHeader(
              onMenu: () => _openSideMenu(context),
              onCart: () => _openCart(context),
              onNotification: () =>
                  _openNotifications(context),
            ),

            // ==========================================================
            // CONTENT
            // ==========================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // ==================================================
                    // HEADING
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
                          'Share Product',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // PRODUCT CARD
                    // ==================================================

                    _productCard(),

                    const SizedBox(height: 15),

                    // ==================================================
                    // SHARE VIA
                    // ==================================================

                    const Text(
                      'Share via',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                      children: [
                        _shareIcon(
                          context,
                          Icons.phone_android,
                          'WhatsApp',
                        ),
                        _shareIcon(
                          context,
                          Icons.send,
                          'Telegram',
                        ),
                        _shareIcon(
                          context,
                          Icons.email_outlined,
                          'Email',
                        ),
                        _shareIcon(
                          context,
                          Icons.sms_outlined,
                          'SMS',
                        ),
                        _shareIcon(
                          context,
                          Icons.more_horiz,
                          'More',
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // ==================================================
                    // SHARE LINK
                    // ==================================================

                    const Text(
                      'Share Link',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 7),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color:
                            websiteTextGrey.withValues(alpha: 0.10),
                        borderRadius:
                            BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Text(
                              'https://drskart.com/product/12345',
                              overflow:
                                  TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 8,
                                color: websiteTextGrey,
                              ),
                            ),
                          ),

                          const SizedBox(width: 5),

                          SizedBox(
                            height: 27,
                            child: ElevatedButton(
                              onPressed: () =>
                                  _copyLink(context),
                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    websiteTeal,
                                foregroundColor:
                                    Colors.white,
                                elevation: 0,
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 10,
                                ),
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(5),
                                ),
                              ),
                              child: const Text(
                                'Copy',
                                style: TextStyle(
                                  fontSize: 8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    // ==================================================
                    // SOCIAL MEDIA
                    // ==================================================

                    const Text(
                      'Share to Social Media',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                      children: [
                        _socialIcon(
                          context,
                          Icons.facebook,
                          'Facebook',
                        ),
                        _socialIcon(
                          context,
                          Icons.business_center,
                          'LinkedIn',
                        ),
                        _socialIcon(
                          context,
                          Icons.alternate_email,
                          'Twitter',
                        ),
                        _socialIcon(
                          context,
                          Icons.camera_alt_outlined,
                          'Instagram',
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
  // PRODUCT CARD
  // ================================================================

  Widget _productCard() {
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
            width: 50,
            height: 50,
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
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Siemens MAGNETOM Skyra 3T MRI Machine',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  '₹ 1,25,00,000',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                SizedBox(height: 2),

                Text(
                  'Listed by MedEquip Solutions',
                  style: TextStyle(
                    fontSize: 8,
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

  // ================================================================
  // SHARE ICON
  // ================================================================

  Widget _shareIcon(
    BuildContext context,
    IconData icon,
    String label,
  ) {
    return InkWell(
      onTap: () => _shareAction(
        context,
        label,
      ),
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    websiteTeal.withValues(alpha: 0.10),
              ),
              child: Icon(
                icon,
                size: 18,
                color: websiteTeal,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // SOCIAL ICON
  // ================================================================

  Widget _socialIcon(
    BuildContext context,
    IconData icon,
    String label,
  ) {
    return InkWell(
      onTap: () => _shareAction(
        context,
        label,
      ),
      borderRadius: BorderRadius.circular(30),
      child: Padding(
        padding: const EdgeInsets.all(3),
        child: Column(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    websiteTeal.withValues(alpha: 0.10),
              ),
              child: Icon(
                icon,
                size: 17,
                color: websiteTeal,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
