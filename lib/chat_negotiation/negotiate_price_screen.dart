// import 'package:drskart/buyer_dashboard/notifications_screen.dart';
// import 'package:drskart/orders_payments/shopping_cart_screen.dart';
// import 'package:drskart/website/side_menu_screen.dart';
// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'offers_sent_screen.dart';

// class NegotiatePriceScreen extends StatefulWidget {
//   const NegotiatePriceScreen({super.key});

//   @override
//   State<NegotiatePriceScreen> createState() =>
//       _NegotiatePriceScreenState();
// }

// class _NegotiatePriceScreenState
//     extends State<NegotiatePriceScreen> {
//   final TextEditingController _priceController =
//       TextEditingController(text: '11000000');

//   final TextEditingController _messageController =
//       TextEditingController(
//     text:
//         'Please consider this offer. Looking forward to your response.',
//   );

//   bool _sending = false;

//   @override
//   void dispose() {
//     _priceController.dispose();
//     _messageController.dispose();
//     super.dispose();
//   }

//   Future<void> _sendOffer() async {
//     final price = _priceController.text.trim();

//     if (price.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter your offer price'),
//         ),
//       );
//       return;
//     }

//     final parsedPrice = int.tryParse(
//       price.replaceAll(',', ''),
//     );

//     if (parsedPrice == null || parsedPrice <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please enter a valid offer price'),
//         ),
//       );
//       return;
//     }

//     setState(() {
//       _sending = true;
//     });

//     await Future.delayed(
//       const Duration(milliseconds: 500),
//     );

//     if (!mounted) return;

//     setState(() {
//       _sending = false;
//     });

//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const OffersSentScreen(),
//       ),
//     );
//   }

//   String _formatPrice(String value) {
//     final number = int.tryParse(
//       value.replaceAll(',', ''),
//     );

//     if (number == null) {
//       return value;
//     }

//     final formatted = number.toString().replaceAllMapped(
//           RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
//           (match) => '${match[1]},',
//         );

//     return '₹ $formatted';
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       // ------------------------------------------------------
//       // WEBSITE HEADER + LOGO
//       // ------------------------------------------------------
//       body: SafeArea(
//         child: Column(
//           children: [
//             WebsiteHeader(
//               onMenu: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) =>
//                     const SideMenuScreen(),
//               ),
//             );
//           },
//             onCart: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) =>
//                     const ShoppingCartScreen(),
//               ),
//             );
//           },

//           onNotification: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder: (_) =>
//                     const NotificationsScreen(),
//               ),
//             );
//           },
//             ),

//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(10),
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     // PRODUCT
//                     Container(
//                       padding: const EdgeInsets.all(8),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         border: Border.all(
//                           color: websiteBorder,
//                         ),
//                         borderRadius:
//                             BorderRadius.circular(8),
//                       ),
//                       child: Row(
//                         children: [
//                           Container(
//                             width: 43,
//                             height: 43,
//                             decoration: BoxDecoration(
//                               color: websiteLightTeal,
//                               borderRadius:
//                                   BorderRadius.circular(6),
//                             ),
//                             alignment: Alignment.center,
//                             child: const Text(
//                               'MRI',
//                               style: TextStyle(
//                                 fontSize: 9,
//                                 fontWeight:
//                                     FontWeight.w700,
//                                 color: websiteTeal,
//                               ),
//                             ),
//                           ),

//                           const SizedBox(width: 9),

//                           const Expanded(
//                             child: Column(
//                               crossAxisAlignment:
//                                   CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   'Siemens MAGNETOM Skyra 3T MRI Machine',
//                                   maxLines: 2,
//                                   overflow:
//                                       TextOverflow.ellipsis,
//                                   style: TextStyle(
//                                     fontSize: 9,
//                                     fontWeight:
//                                         FontWeight.w700,
//                                     color: websiteNavy,
//                                   ),
//                                 ),
//                                 SizedBox(height: 4),
//                                 Text(
//                                   '₹ 1,25,00,000',
//                                   style: TextStyle(
//                                     fontSize: 11,
//                                     fontWeight:
//                                         FontWeight.w800,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           GestureDetector(
//                             onTap: () {
//                               Navigator.pushNamed(
//                                 context,
//                                 '/product-details',
//                               );
//                             },
//                             child: const Text(
//                               'View Product',
//                               style: TextStyle(
//                                 fontSize: 8,
//                                 color: websiteTeal,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     const Text(
//                       "Seller's Price",
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: websiteTextGrey,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     Container(
//                       width: double.infinity,
//                       height: 42,
//                       padding:
//                           const EdgeInsets.symmetric(
//                         horizontal: 11,
//                       ),
//                       alignment: Alignment.centerLeft,
//                       decoration: BoxDecoration(
//                         color: websiteLightGrey,
//                         borderRadius:
//                             BorderRadius.circular(6),
//                       ),
//                       child: const Text(
//                         '₹ 1,25,00,000',
//                         style: TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 17),

//                     const Text(
//                       'Your Offer',
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: websiteTextGrey,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     TextField(
//                       controller: _priceController,
//                       keyboardType:
//                           TextInputType.number,
//                       onChanged: (_) {
//                         setState(() {});
//                       },
//                       style: const TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       decoration: InputDecoration(
//                         prefixText: '₹ ',
//                         prefixStyle:
//                             const TextStyle(
//                           fontSize: 11,
//                           color: Colors.black,
//                           fontWeight:
//                               FontWeight.w600,
//                         ),
//                         filled: true,
//                         fillColor: Colors.white,
//                         contentPadding:
//                             const EdgeInsets.symmetric(
//                           horizontal: 11,
//                           vertical: 12,
//                         ),
//                         border: OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(6),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteBorder,
//                           ),
//                         ),
//                         enabledBorder:
//                             OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(6),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteBorder,
//                           ),
//                         ),
//                         focusedBorder:
//                             OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(6),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteTeal,
//                           ),
//                         ),
//                       ),
//                     ),

//                     if (_priceController.text
//                         .trim()
//                         .isNotEmpty) ...[
//                       const SizedBox(height: 5),
//                       Text(
//                         _formatPrice(
//                           _priceController.text,
//                         ),
//                         style: const TextStyle(
//                           fontSize: 8,
//                           color: websiteTeal,
//                         ),
//                       ),
//                     ],

//                     const SizedBox(height: 17),

//                     const Text(
//                       'Message (Optional)',
//                       style: TextStyle(
//                         fontSize: 10,
//                         color: websiteTextGrey,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),

//                     const SizedBox(height: 6),

//                     TextField(
//                       controller: _messageController,
//                       maxLines: 5,
//                       maxLength: 200,
//                       style: const TextStyle(
//                         fontSize: 10,
//                       ),
//                       decoration: InputDecoration(
//                         hintText:
//                             'Write a message to the seller...',
//                         hintStyle: const TextStyle(
//                           fontSize: 9,
//                           color: websiteTextGrey,
//                         ),
//                         filled: true,
//                         fillColor: Colors.white,
//                         contentPadding:
//                             const EdgeInsets.all(11),
//                         border: OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(7),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteBorder,
//                           ),
//                         ),
//                         enabledBorder:
//                             OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(7),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteBorder,
//                           ),
//                         ),
//                         focusedBorder:
//                             OutlineInputBorder(
//                           borderRadius:
//                               BorderRadius.circular(7),
//                           borderSide:
//                               const BorderSide(
//                             color: websiteTeal,
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 2),

//                     const Center(
//                       child: Text(
//                         '🔒 Offers are private and secure.',
//                         style: TextStyle(
//                           fontSize: 8,
//                           color: websiteTextGrey,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             Padding(
//               padding: const EdgeInsets.fromLTRB(
//                 10,
//                 5,
//                 10,
//                 10,
//               ),
//               child: SizedBox(
//                 width: double.infinity,
//                 height: 43,
//                 child: ElevatedButton(
//                   onPressed:
//                       _sending ? null : _sendOffer,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: websiteTeal,
//                     disabledBackgroundColor:
//                         websiteTeal.withOpacity(.6),
//                     elevation: 0,
//                     shape: RoundedRectangleBorder(
//                       borderRadius:
//                           BorderRadius.circular(7),
//                     ),
//                   ),
//                   child: _sending
//                       ? const SizedBox(
//                           width: 18,
//                           height: 18,
//                           child:
//                               CircularProgressIndicator(
//                             strokeWidth: 2,
//                             color: Colors.white,
//                           ),
//                         )
//                       : const Text(
//                           'Send Offer',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 10,
//                             fontWeight:
//                                 FontWeight.w700,
//                           ),
//                         ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // ------------------------------------------------------
//       // WEBSITE BOTTOM NAVIGATION
//       // ------------------------------------------------------
//       bottomNavigationBar:
//           const WebsiteBottomNavigation(
//         selectedIndex: 3,
//       ),
//     );
//   }
// }


import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'offers_sent_screen.dart';

class NegotiatePriceScreen extends StatefulWidget {
  const NegotiatePriceScreen({super.key});

  @override
  State<NegotiatePriceScreen> createState() =>
      _NegotiatePriceScreenState();
}

class _NegotiatePriceScreenState
    extends State<NegotiatePriceScreen> {
  final TextEditingController _priceController =
      TextEditingController(text: '11000000');

  final TextEditingController _messageController =
      TextEditingController(
    text:
        'Please consider this offer. Looking forward to your response.',
  );

  bool _sending = false;

  @override
  void dispose() {
    _priceController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _sendOffer() async {
    final price = _priceController.text.trim();

    if (price.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your offer price'),
        ),
      );
      return;
    }

    final parsedPrice = int.tryParse(
      price.replaceAll(',', ''),
    );

    if (parsedPrice == null || parsedPrice <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid offer price'),
        ),
      );
      return;
    }

    setState(() {
      _sending = true;
    });

    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    if (!mounted) return;

    setState(() {
      _sending = false;
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OffersSentScreen(),
      ),
    );
  }

  String _formatPrice(String value) {
    final number = int.tryParse(
      value.replaceAll(',', ''),
    );

    if (number == null) {
      return value;
    }

    final formatted = number.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (match) => '${match[1]},',
        );

    return '₹ $formatted';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------------------------------------------
      // WEBSITE HEADER + LOGO
      // ------------------------------------------------------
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

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // PRODUCT
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: websiteBorder,
                        ),
                        borderRadius:
                            BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 43,
                            height: 43,
                            decoration: BoxDecoration(
                              color: websiteLightTeal,
                              borderRadius:
                                  BorderRadius.circular(6),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'MRI',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight:
                                    FontWeight.w700,
                                color: websiteTeal,
                              ),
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
                                SizedBox(height: 4),
                                Text(
                                  '₹ 1,25,00,000',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight:
                                        FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          GestureDetector(
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                '/product-details',
                              );
                            },
                            child: const Text(
                              'View Product',
                              style: TextStyle(
                                fontSize: 8,
                                color: websiteTeal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Seller's Price",
                      style: TextStyle(
                        fontSize: 10,
                        color: websiteTextGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Container(
                      width: double.infinity,
                      height: 42,
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 11,
                      ),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: websiteLightGrey,
                        borderRadius:
                            BorderRadius.circular(6),
                      ),
                      child: const Text(
                        '₹ 1,25,00,000',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    const SizedBox(height: 17),

                    const Text(
                      'Your Offer',
                      style: TextStyle(
                        fontSize: 10,
                        color: websiteTextGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    TextField(
                      controller: _priceController,
                      keyboardType:
                          TextInputType.number,
                      onChanged: (_) {
                        setState(() {});
                      },
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                      decoration: InputDecoration(
                        prefixText: '₹ ',
                        prefixStyle:
                            const TextStyle(
                          fontSize: 11,
                          color: Colors.black,
                          fontWeight:
                              FontWeight.w600,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(6),
                          borderSide:
                              const BorderSide(
                            color: websiteTeal,
                          ),
                        ),
                      ),
                    ),

                    if (_priceController.text
                        .trim()
                        .isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        _formatPrice(
                          _priceController.text,
                        ),
                        style: const TextStyle(
                          fontSize: 8,
                          color: websiteTeal,
                        ),
                      ),
                    ],

                    const SizedBox(height: 17),

                    const Text(
                      'Message (Optional)',
                      style: TextStyle(
                        fontSize: 10,
                        color: websiteTextGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    TextField(
                      controller: _messageController,
                      maxLines: 5,
                      maxLength: 200,
                      style: const TextStyle(
                        fontSize: 10,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Write a message to the seller...',
                        hintStyle: const TextStyle(
                          fontSize: 9,
                          color: websiteTextGrey,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                            const EdgeInsets.all(11),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide:
                              const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        focusedBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide:
                              const BorderSide(
                            color: websiteTeal,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 2),

                    const Center(
                      child: Text(
                        '🔒 Offers are private and secure.',
                        style: TextStyle(
                          fontSize: 8,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(
                10,
                5,
                10,
                10,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 43,
                child: ElevatedButton(
                  onPressed:
                      _sending ? null : _sendOffer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteTeal,
                    disabledBackgroundColor:
                        websiteTeal.withValues(alpha: .6),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(7),
                    ),
                  ),
                  child: _sending
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child:
                              CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Send Offer',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------
      // WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------
      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

