// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'negotiate_price_screen.dart';

// class ProductInquiryScreen extends StatefulWidget {
//   const ProductInquiryScreen({super.key});

//   @override
//   State<ProductInquiryScreen> createState() =>
//       _ProductInquiryScreenState();
// }

// class _ProductInquiryScreenState
//     extends State<ProductInquiryScreen> {
//   final TextEditingController _messageController =
//       TextEditingController();

//   final List<Map<String, dynamic>> _messages = [
//     {
//       'text': 'Hi, is this all available?',
//       'mine': false,
//       'time': '10:12 AM',
//     },
//     {
//       'text': 'Yes, it is available.',
//       'mine': true,
//       'time': '10:13 AM',
//     },
//     {
//       'text':
//           'What is the age of the machine and usage hours?',
//       'mine': false,
//       'time': '10:13 AM',
//     },
//     {
//       'text':
//           'Machine is 3 years old and used for 2500 hours only.',
//       'mine': true,
//       'time': '10:14 AM',
//     },
//   ];

//   @override
//   void dispose() {
//     _messageController.dispose();
//     super.dispose();
//   }

//   void _sendMessage() {
//     final value = _messageController.text.trim();

//     if (value.isEmpty) {
//       return;
//     }

//     setState(() {
//       _messages.add({
//         'text': value,
//         'mine': true,
//         'time': 'Now',
//       });
//     });

//     _messageController.clear();
//   }

//   void _negotiate() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const NegotiatePriceScreen(),
//       ),
//     );
//   }

//   void _showAttachmentMessage() {
//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text('Attachment picker is not configured yet.'),
//         duration: Duration(seconds: 2),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,

//       // ------------------------------------------------------
//       // CONVERSATION HEADER
//       // ------------------------------------------------------

//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(60),
//         child: Container(
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             border: Border(
//               bottom: BorderSide(
//                 color: websiteBorder,
//                 width: 1,
//               ),
//             ),
//           ),
//           child: Row(
//             children: [
//               IconButton(
//                 onPressed: () {
//                   Navigator.pop(context);
//                 },
//                 icon: const Icon(
//                   Icons.arrow_back_ios_new,
//                   size: 16,
//                   color: Colors.black87,
//                 ),
//               ),

//               // Uses the same logo asset as WebsiteHeader.
//               Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   color: websiteLightTeal,
//                   borderRadius: BorderRadius.circular(6),
//                 ),
//                 clipBehavior: Clip.antiAlias,
//                 child: Image.asset(
//                   'assets/images/drskart_logo.jpg',
//                   fit: BoxFit.cover,
//                   errorBuilder: (
//                     context,
//                     error,
//                     stackTrace,
//                   ) {
//                     return const Icon(
//                       Icons.medical_services,
//                       size: 17,
//                       color: websiteTeal,
//                     );
//                   },
//                 ),
//               ),

//               const SizedBox(width: 8),

//               const Expanded(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'MedEquip Solutions',
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w700,
//                         color: websiteNavy,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Icon(
//                           Icons.circle,
//                           size: 6,
//                           color: Colors.green,
//                         ),
//                         SizedBox(width: 3),
//                         Text(
//                           'Online',
//                           style: TextStyle(
//                             fontSize: 8,
//                             color: Colors.green,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               IconButton(
//                 onPressed: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text(
//                         'Notifications opened',
//                       ),
//                       duration: Duration(seconds: 1),
//                     ),
//                   );
//                 },
//                 icon: const Icon(
//                   Icons.notifications_none,
//                   size: 21,
//                   color: Colors.black87,
//                 ),
//               ),

//               const SizedBox(width: 2),
//             ],
//           ),
//         ),
//       ),

//       // ------------------------------------------------------
//       // BODY
//       // ------------------------------------------------------

//       body: Column(
//         children: [
//           // PRODUCT SUMMARY
//           Container(
//             margin: const EdgeInsets.fromLTRB(
//               10,
//               10,
//               10,
//               5,
//             ),
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: Border.all(
//                 color: websiteBorder,
//               ),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: 45,
//                   height: 45,
//                   decoration: BoxDecoration(
//                     color: websiteLightTeal,
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   alignment: Alignment.center,
//                   child: const Text(
//                     'MRI',
//                     style: TextStyle(
//                       fontSize: 10,
//                       fontWeight: FontWeight.w700,
//                       color: websiteTeal,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 9),

//                 const Expanded(
//                   child: Column(
//                     crossAxisAlignment:
//                         CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Siemens MAGNETOM Skyra 3T MRI Machine',
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: TextStyle(
//                           fontSize: 9,
//                           fontWeight: FontWeight.w700,
//                           color: websiteNavy,
//                         ),
//                       ),
//                       SizedBox(height: 4),
//                       Text(
//                         '₹ 1,25,00,000',
//                         style: TextStyle(
//                           fontSize: 11,
//                           fontWeight: FontWeight.w800,
//                           color: Colors.black,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 TextButton(
//                   onPressed: _negotiate,
//                   style: TextButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 5,
//                     ),
//                     minimumSize: Size.zero,
//                     tapTargetSize:
//                         MaterialTapTargetSize.shrinkWrap,
//                   ),
//                   child: const Text(
//                     'View Product',
//                     style: TextStyle(
//                       fontSize: 8,
//                       color: websiteTeal,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),

//           // --------------------------------------------------
//           // MESSAGES
//           // --------------------------------------------------

//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.fromLTRB(
//                 10,
//                 12,
//                 10,
//                 8,
//               ),
//               keyboardDismissBehavior:
//                   ScrollViewKeyboardDismissBehavior.onDrag,
//               itemCount: _messages.length,
//               itemBuilder: (context, index) {
//                 final message = _messages[index];

//                 final bool mine =
//                     message['mine'] as bool;

//                 final String text =
//                     message['text'] as String;

//                 final String time =
//                     message['time'] as String;

//                 return Align(
//                   alignment: mine
//                       ? Alignment.centerRight
//                       : Alignment.centerLeft,
//                   child: Container(
//                     constraints: BoxConstraints(
//                       maxWidth:
//                           MediaQuery.of(context).size.width *
//                               0.73,
//                     ),
//                     margin: const EdgeInsets.only(
//                       bottom: 9,
//                     ),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 11,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: mine
//                           ? websiteTeal
//                           : const Color(0xFFF0F2F3),
//                       borderRadius: BorderRadius.only(
//                         topLeft:
//                             const Radius.circular(9),
//                         topRight:
//                             const Radius.circular(9),
//                         bottomLeft: Radius.circular(
//                           mine ? 9 : 2,
//                         ),
//                         bottomRight: Radius.circular(
//                           mine ? 2 : 9,
//                         ),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.end,
//                       children: [
//                         Align(
//                           alignment: Alignment.centerLeft,
//                           child: Text(
//                             text,
//                             style: TextStyle(
//                               fontSize: 9,
//                               height: 1.4,
//                               color: mine
//                                   ? Colors.white
//                                   : Colors.black87,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(height: 3),

//                         Text(
//                           time,
//                           style: TextStyle(
//                             fontSize: 7,
//                             color: mine
//                                 ? Colors.white70
//                                 : websiteTextGrey,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // --------------------------------------------------
//           // MESSAGE INPUT
//           // --------------------------------------------------

//           Container(
//             padding: const EdgeInsets.fromLTRB(
//               9,
//               6,
//               9,
//               8,
//             ),
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               border: Border(
//                 top: BorderSide(
//                   color: websiteBorder,
//                 ),
//               ),
//             ),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     height: 39,
//                     decoration: BoxDecoration(
//                       color: websiteLightGrey,
//                       borderRadius:
//                           BorderRadius.circular(20),
//                     ),
//                     child: TextField(
//                       controller: _messageController,
//                       textInputAction:
//                           TextInputAction.send,
//                       onSubmitted: (_) {
//                         _sendMessage();
//                       },
//                       style: const TextStyle(
//                         fontSize: 10,
//                         color: Colors.black87,
//                       ),
//                       decoration: const InputDecoration(
//                         border: InputBorder.none,
//                         hintText: 'Type a message...',
//                         hintStyle: TextStyle(
//                           fontSize: 10,
//                           color: websiteTextGrey,
//                         ),
//                         contentPadding:
//                             EdgeInsets.symmetric(
//                           horizontal: 14,
//                           vertical: 11,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 3),

//                 IconButton(
//                   onPressed: _showAttachmentMessage,
//                   padding: EdgeInsets.zero,
//                   constraints: const BoxConstraints(
//                     minWidth: 36,
//                     minHeight: 36,
//                   ),
//                   icon: const Icon(
//                     Icons.attach_file,
//                     size: 18,
//                     color: websiteTextGrey,
//                   ),
//                 ),

//                 GestureDetector(
//                   onTap: _sendMessage,
//                   child: Container(
//                     width: 37,
//                     height: 37,
//                     decoration:
//                         const BoxDecoration(
//                       color: websiteTeal,
//                       shape: BoxShape.circle,
//                     ),
//                     child: const Icon(
//                       Icons.send,
//                       color: Colors.white,
//                       size: 17,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),

//       // ------------------------------------------------------
//       // SHARED WEBSITE BOTTOM NAVIGATION
//       // ------------------------------------------------------

//       bottomNavigationBar:
//           const WebsiteBottomNavigation(
//         selectedIndex: 3,
//       ),
//     );
//   }
// }





import 'package:drskart/product_catalogue/product_details_screen.dart';
// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'negotiate_price_screen.dart';

class ProductInquiryScreen extends StatefulWidget {
  const ProductInquiryScreen({super.key});

  @override
  State<ProductInquiryScreen> createState() =>
      _ProductInquiryScreenState();
}

class _ProductInquiryScreenState
    extends State<ProductInquiryScreen> {
  final TextEditingController _messageController =
      TextEditingController();

  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hi, is this all available?',
      'mine': false,
      'time': '10:12 AM',
    },
    {
      'text': 'Yes, it is available.',
      'mine': true,
      'time': '10:13 AM',
    },
    {
      'text':
          'What is the age of the machine and usage hours?',
      'mine': false,
      'time': '10:13 AM',
    },
    {
      'text':
          'Machine is 3 years old and used for 2500 hours only.',
      'mine': true,
      'time': '10:14 AM',
    },
  ];

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final value = _messageController.text.trim();

    if (value.isEmpty) {
      return;
    }

    setState(() {
      _messages.add({
        'text': value,
        'mine': true,
        'time': 'Now',
      });
    });

    _messageController.clear();
  }

  void _negotiate() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NegotiatePriceScreen(),
      ),
    );
  }

  void _showAttachmentMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Attachment picker is not configured yet.',
        ),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _viewProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductDetailsScreen(
          productName: '',
          category: '',
          location: '',
          price: '',
          image: '',
          shortName: '', product: {},
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------------------------------------------
      // CONVERSATION HEADER
      // ------------------------------------------------------

     appBar: PreferredSize(
  preferredSize: const Size.fromHeight(60),
  child: Container(
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(
        bottom: BorderSide(
          color: websiteBorder,
          width: 1,
        ),
      ),
    ),
    child: Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: Colors.black87,
          ),
        ),

        // Uses the same logo asset as WebsiteHeader.
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: websiteLightTeal,
            borderRadius: BorderRadius.circular(6),
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'assets/images/drskart_logo.jpg',
            fit: BoxFit.cover,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return const Icon(
                Icons.medical_services,
                size: 17,
                color: websiteTeal,
              );
            },
          ),
        ),

        const SizedBox(width: 8),

        const Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'MedEquip Solutions',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
              Row(
                children: [
                  Icon(
                    Icons.circle,
                    size: 6,
                    color: Colors.green,
                  ),
                  SizedBox(width: 3),
                  Text(
                    'Online',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Notifications opened',
                ),
                duration: Duration(seconds: 1),
              ),
            );
          },
          icon: const Icon(
            Icons.notifications_none,
            size: 21,
            color: Colors.black87,
          ),
        ),

        const SizedBox(width: 2),
      ],
    ),
  ),
),


      // ------------------------------------------------------
      // BODY
      // ------------------------------------------------------

      body: Column(
        children: [
          // PRODUCT SUMMARY
          Container(
            margin: const EdgeInsets.fromLTRB(
              10,
              10,
              10,
              5,
            ),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(
                color: websiteBorder,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                // --------------------------------------------------
                // PRODUCT IMAGE
                // --------------------------------------------------

                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: websiteLightTeal,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/images/mri_machine.png',
                    fit: BoxFit.cover,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return const Center(
                        child: Text(
                          'MRI',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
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
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '₹ 1,25,00,000',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                // --------------------------------------------------
                // VIEW PRODUCT BUTTON
                // --------------------------------------------------

                TextButton(
                  onPressed: _viewProduct,
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize:
                        MaterialTapTargetSize.shrinkWrap,
                  ),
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

          // --------------------------------------------------
          // MESSAGES
          // --------------------------------------------------

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                10,
                12,
                10,
                8,
              ),
              keyboardDismissBehavior:
                  ScrollViewKeyboardDismissBehavior.onDrag,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];

                final bool mine =
                    message['mine'] as bool;

                final String text =
                    message['text'] as String;

                final String time =
                    message['time'] as String;

                return Align(
                  alignment: mine
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.width *
                              0.73,
                    ),
                    margin: const EdgeInsets.only(
                      bottom: 9,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 11,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: mine
                          ? websiteTeal
                          : const Color(0xFFF0F2F3),
                      borderRadius: BorderRadius.only(
                        topLeft:
                            const Radius.circular(9),
                        topRight:
                            const Radius.circular(9),
                        bottomLeft: Radius.circular(
                          mine ? 9 : 2,
                        ),
                        bottomRight: Radius.circular(
                          mine ? 2 : 9,
                        ),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.end,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            text,
                            style: TextStyle(
                              fontSize: 9,
                              height: 1.4,
                              color: mine
                                  ? Colors.white
                                  : Colors.black87,
                            ),
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          time,
                          style: TextStyle(
                            fontSize: 7,
                            color: mine
                                ? Colors.white70
                                : websiteTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // --------------------------------------------------
          // MESSAGE INPUT
          // --------------------------------------------------

          Container(
            padding: const EdgeInsets.fromLTRB(
              9,
              6,
              9,
              8,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: websiteBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 39,
                    decoration: BoxDecoration(
                      color: websiteLightGrey,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _messageController,
                      textInputAction:
                          TextInputAction.send,
                      onSubmitted: (_) {
                        _sendMessage();
                      },
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.black87,
                      ),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(
                          fontSize: 10,
                          color: websiteTextGrey,
                        ),
                        contentPadding:
                            EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 3),

                IconButton(
                  onPressed: _showAttachmentMessage,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  icon: const Icon(
                    Icons.attach_file,
                    size: 18,
                    color: websiteTextGrey,
                  ),
                ),

                GestureDetector(
                  onTap: _sendMessage,
                  child: Container(
                    width: 37,
                    height: 37,
                    decoration:
                        const BoxDecoration(
                      color: websiteTeal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.send,
                      color: Colors.white,
                      size: 17,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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
}
