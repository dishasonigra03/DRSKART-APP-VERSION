// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'ask_seller_screen.dart';
// import 'equipment_categories_screen.dart';

// class ProductDocumentsScreen extends StatefulWidget {
//   const ProductDocumentsScreen({super.key});

//   @override
//   State<ProductDocumentsScreen> createState() =>
//       _ProductDocumentsScreenState();
// }

// class _ProductDocumentsScreenState
//     extends State<ProductDocumentsScreen> {
//   // ============================================================
//   // DOCUMENT DATA
//   // ============================================================

//   final List<_DocumentData> _documents = const [
//     _DocumentData(
//       title: 'CE Certificate',
//       subtitle: 'PDF • 1.2 MB',
//     ),
//     _DocumentData(
//       title: 'User Manual',
//       subtitle: 'PDF • 3.4 MB',
//     ),
//     _DocumentData(
//       title: 'Installation Report',
//       subtitle: 'PDF • 1.8 MB',
//     ),
//     _DocumentData(
//       title: 'Calibration Certificate',
//       subtitle: 'PDF • 1.1 MB',
//     ),
//     _DocumentData(
//       title: 'Maintenance Report',
//       subtitle: 'PDF • 2.3 MB',
//     ),
//     _DocumentData(
//       title: 'Safety Compliance',
//       subtitle: 'PDF • 1.0 MB',
//     ),
//   ];

//   // ============================================================
//   // DOWNLOAD DOCUMENT
//   // ============================================================

//   void _downloadDocument(_DocumentData document) {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           '${document.title} download started.',
//         ),
//         duration: const Duration(seconds: 2),
//         behavior: SnackBarBehavior.floating,
//         action: SnackBarAction(
//           label: 'OK',
//           onPressed: () {},
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // OPEN DOCUMENT
//   // ============================================================

//   void _openDocument(_DocumentData document) {
//     showDialog(
//       context: context,
//       builder: (dialogContext) {
//         return AlertDialog(
//           title: Text(
//             document.title,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 60,
//                 height: 68,
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.08),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: const Icon(
//                   Icons.picture_as_pdf,
//                   size: 38,
//                   color: Colors.red,
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Text(
//                 document.subtitle,
//                 style: const TextStyle(
//                   fontSize: 10,
//                   color: websiteTextGrey,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               const Text(
//                 'Document preview is ready.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 10,
//                   color: websiteNavy,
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
//                   color: websiteTextGrey,
//                 ),
//               ),
//             ),
//             ElevatedButton.icon(
//               onPressed: () {
//                 Navigator.pop(dialogContext);
//                 _downloadDocument(document);
//               },
//               icon: const Icon(
//                 Icons.download,
//                 size: 14,
//               ),
//               label: const Text(
//                 'Download',
//                 style: TextStyle(
//                   fontSize: 10,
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
//   // CALL SELLER
//   // ============================================================

//   void _callSeller() {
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
//             'Would you like to contact the seller regarding this equipment?',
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

//   void _requestQuote() {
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

//   void _openCart() {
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

//   void _openNotifications() {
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
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               const Icon(
//                 Icons.notifications_none,
//                 size: 42,
//                 color: websiteTeal,
//               ),
//               const SizedBox(height: 12),
//               const Text(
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
//   // HOME
//   // ============================================================

//   void _goHome() {
//     Navigator.popUntil(
//       context,
//       (route) => route.isFirst,
//     );
//   }

//   // ============================================================
//   // CATEGORIES
//   // ============================================================

//   void _openCategories() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const EquipmentCategoriesScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // ADD
//   // ============================================================

//   void _openAddAction() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const EquipmentCategoriesScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // MESSAGES
//   // ============================================================

//   void _openMessages() {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text(
//           'Messages screen',
//         ),
//         duration: Duration(seconds: 1),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   // ============================================================
//   // PROFILE
//   // ============================================================

//   void _openProfile() {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     ScaffoldMessenger.of(context).showSnackBar(
//       const SnackBar(
//         content: Text(
//           'Profile screen',
//         ),
//         duration: Duration(seconds: 1),
//         behavior: SnackBarBehavior.floating,
//       ),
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
//             // ==================================================
//             // TOP BAR
//             // ==================================================

//             _TopBar(
//               onBack: () {
//                 Navigator.pop(context);
//               },
//               onCart: _openCart,
//               onNotifications: _openNotifications,
//             ),

//             // ==================================================
//             // CONTENT
//             // ==================================================

//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Padding(
//                     padding: EdgeInsets.fromLTRB(
//                       10,
//                       7,
//                       10,
//                       2,
//                     ),
//                     child: Text(
//                       'Product Documents',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w700,
//                         color: websiteNavy,
//                       ),
//                     ),
//                   ),

//                   const Padding(
//                     padding: EdgeInsets.symmetric(
//                       horizontal: 10,
//                     ),
//                     child: Text(
//                       'Certificates, manuals and documents',
//                       style: TextStyle(
//                         fontSize: 7,
//                         color: websiteTextGrey,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 8),

//                   Expanded(
//                     child: ListView.builder(
//                       padding: EdgeInsets.zero,
//                       itemCount: _documents.length,
//                       itemBuilder: (context, index) {
//                         final document = _documents[index];

//                         return _DocumentItem(
//                           title: document.title,
//                           subtitle: document.subtitle,
//                           onTap: () {
//                             _openDocument(document);
//                           },
//                           onDownload: () {
//                             _downloadDocument(document);
//                           },
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ==================================================
//             // ACTION BUTTONS
//             // ==================================================

//             _ActionButtons(
//               onCallSeller: _callSeller,
//               onRequestQuote: _requestQuote,
//             ),

//             // ==================================================
//             // BOTTOM NAVIGATION
//             // ==================================================

//             _BottomNavigation(
//               selectedIndex: 0,
//               onHome: _goHome,
//               onCategories: _openCategories,
//               onAdd: _openAddAction,
//               onMessages: _openMessages,
//               onProfile: _openProfile,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // DOCUMENT DATA
// // ============================================================

// class _DocumentData {
//   final String title;
//   final String subtitle;

//   const _DocumentData({
//     required this.title,
//     required this.subtitle,
//   });
// }

// // ============================================================
// // TOP BAR
// // ============================================================

// class _TopBar extends StatelessWidget {
//   final VoidCallback onBack;
//   final VoidCallback onCart;
//   final VoidCallback onNotifications;

//   const _TopBar({
//     required this.onBack,
//     required this.onCart,
//     required this.onNotifications,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 40,
//       child: Padding(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 10,
//         ),
//         child: Row(
//           children: [
//             GestureDetector(
//               onTap: onBack,
//               behavior: HitTestBehavior.opaque,
//               child: const Padding(
//                 padding: EdgeInsets.all(4),
//                 child: Icon(
//                   Icons.chevron_left,
//                   size: 21,
//                   color: websiteNavy,
//                 ),
//               ),
//             ),

//             const SizedBox(width: 5),

//             Container(
//               width: 17,
//               height: 17,
//               decoration: const BoxDecoration(
//                 color: websiteTeal,
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.add,
//                 color: Colors.white,
//                 size: 12,
//               ),
//             ),

//             const SizedBox(width: 5),

//             const Text(
//               'DrsKart',
//               style: TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: websiteTeal,
//               ),
//             ),

//             const Spacer(),

//             GestureDetector(
//               onTap: onCart,
//               behavior: HitTestBehavior.opaque,
//               child: const Padding(
//                 padding: EdgeInsets.all(5),
//                 child: Icon(
//                   Icons.shopping_cart_outlined,
//                   size: 17,
//                   color: websiteNavy,
//                 ),
//               ),
//             ),

//             const SizedBox(width: 8),

//             GestureDetector(
//               onTap: onNotifications,
//               behavior: HitTestBehavior.opaque,
//               child: const Padding(
//                 padding: EdgeInsets.all(5),
//                 child: Icon(
//                   Icons.notifications_none,
//                   size: 18,
//                   color: websiteNavy,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // DOCUMENT ITEM
// // ============================================================

// class _DocumentItem extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final VoidCallback onTap;
//   final VoidCallback onDownload;

//   const _DocumentItem({
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//     required this.onDownload,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         child: Container(
//           height: 50,
//           margin: const EdgeInsets.symmetric(
//             horizontal: 10,
//           ),
//           decoration: BoxDecoration(
//             border: Border(
//               bottom: BorderSide(
//                 color: websiteTextGrey.withOpacity(0.18),
//               ),
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 23,
//                 height: 26,
//                 decoration: BoxDecoration(
//                   color: Colors.red.withOpacity(0.08),
//                   borderRadius: BorderRadius.circular(4),
//                 ),
//                 child: const Icon(
//                   Icons.picture_as_pdf,
//                   size: 14,
//                   color: Colors.red,
//                 ),
//               ),

//               const SizedBox(width: 7),

//               Expanded(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 8,
//                         fontWeight: FontWeight.w600,
//                         color: websiteNavy,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 6.5,
//                         color: websiteTextGrey,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // Preview
//               IconButton(
//                 onPressed: onTap,
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(
//                   minWidth: 25,
//                   minHeight: 25,
//                 ),
//                 icon: const Icon(
//                   Icons.visibility_outlined,
//                   size: 15,
//                   color: websiteNavy,
//                 ),
//                 tooltip: 'View document',
//               ),

//               // Download
//               IconButton(
//                 onPressed: onDownload,
//                 padding: EdgeInsets.zero,
//                 constraints: const BoxConstraints(
//                   minWidth: 25,
//                   minHeight: 25,
//                 ),
//                 icon: const Icon(
//                   Icons.download_outlined,
//                   size: 16,
//                   color: websiteTeal,
//                 ),
//                 tooltip: 'Download document',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // ACTION BUTTONS
// // ============================================================

// class _ActionButtons extends StatelessWidget {
//   final VoidCallback onCallSeller;
//   final VoidCallback onRequestQuote;

//   const _ActionButtons({
//     required this.onCallSeller,
//     required this.onRequestQuote,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(
//         10,
//         6,
//         10,
//         7,
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: SizedBox(
//               height: 30,
//               child: OutlinedButton.icon(
//                 onPressed: onCallSeller,
//                 icon: const Icon(
//                   Icons.phone,
//                   size: 11,
//                   color: websiteTeal,
//                 ),
//                 label: const Text(
//                   'Call Seller',
//                   style: TextStyle(
//                     fontSize: 8,
//                     fontWeight: FontWeight.w600,
//                     color: websiteTeal,
//                   ),
//                 ),
//                 style: OutlinedButton.styleFrom(
//                   side: const BorderSide(
//                     color: websiteTeal,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//               ),
//             ),
//           ),

//           const SizedBox(width: 5),

//           Expanded(
//             child: SizedBox(
//               height: 30,
//               child: ElevatedButton(
//                 onPressed: onRequestQuote,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: websiteTeal,
//                   foregroundColor: Colors.white,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   padding: EdgeInsets.zero,
//                 ),
//                 child: const Text(
//                   'Request Quote',
//                   style: TextStyle(
//                     fontSize: 8,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // BOTTOM NAVIGATION
// // ============================================================

// class _BottomNavigation extends StatelessWidget {
//   final int selectedIndex;

//   final VoidCallback onHome;
//   final VoidCallback onCategories;
//   final VoidCallback onAdd;
//   final VoidCallback onMessages;
//   final VoidCallback onProfile;

//   const _BottomNavigation({
//     required this.selectedIndex,
//     required this.onHome,
//     required this.onCategories,
//     required this.onAdd,
//     required this.onMessages,
//     required this.onProfile,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 48,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           top: BorderSide(
//             color: websiteTextGrey.withOpacity(0.25),
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           _BottomItem(
//             icon: Icons.home_outlined,
//             selectedIcon: Icons.home,
//             label: 'Home',
//             selected: selectedIndex == 0,
//             onTap: onHome,
//           ),

//           _BottomItem(
//             icon: Icons.grid_view_outlined,
//             selectedIcon: Icons.grid_view,
//             label: 'Categories',
//             selected: selectedIndex == 1,
//             onTap: onCategories,
//           ),

//           Expanded(
//             child: GestureDetector(
//               onTap: onAdd,
//               behavior: HitTestBehavior.opaque,
//               child: Center(
//                 child: Container(
//                   width: 32,
//                   height: 32,
//                   decoration: const BoxDecoration(
//                     color: websiteTeal,
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(
//                     Icons.add,
//                     color: Colors.white,
//                     size: 20,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           _BottomItem(
//             icon: Icons.chat_bubble_outline,
//             selectedIcon: Icons.chat_bubble,
//             label: 'Messages',
//             selected: selectedIndex == 3,
//             onTap: onMessages,
//           ),

//           _BottomItem(
//             icon: Icons.person_outline,
//             selectedIcon: Icons.person,
//             label: 'Profile',
//             selected: selectedIndex == 4,
//             onTap: onProfile,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // BOTTOM ITEM
// // ============================================================

// class _BottomItem extends StatelessWidget {
//   final IconData icon;
//   final IconData selectedIcon;
//   final String label;
//   final bool selected;
//   final VoidCallback onTap;

//   const _BottomItem({
//     required this.icon,
//     required this.selectedIcon,
//     required this.label,
//     required this.selected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: GestureDetector(
//         onTap: onTap,
//         behavior: HitTestBehavior.opaque,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               selected ? selectedIcon : icon,
//               size: 16,
//               color: selected
//                   ? websiteTeal
//                   : websiteTextGrey,
//             ),

//             const SizedBox(height: 2),

//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 6.5,
//                 color: selected
//                     ? websiteTeal
//                     : websiteTextGrey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'equipment_categories_screen.dart';
import '../product_catalogue/request_quotation_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';

class ProductDocumentsScreen extends StatefulWidget {
  const ProductDocumentsScreen({super.key});

  @override
  State<ProductDocumentsScreen> createState() =>
      _ProductDocumentsScreenState();
}

class _ProductDocumentsScreenState
    extends State<ProductDocumentsScreen> {
  // ============================================================
  // DOCUMENT DATA
  // ============================================================

  final List<_DocumentData> _documents = const [
    _DocumentData(
      title: 'CE Certificate',
      subtitle: 'PDF • 1.2 MB',
    ),
    _DocumentData(
      title: 'User Manual',
      subtitle: 'PDF • 3.4 MB',
    ),
    _DocumentData(
      title: 'Installation Report',
      subtitle: 'PDF • 1.8 MB',
    ),
    _DocumentData(
      title: 'Calibration Certificate',
      subtitle: 'PDF • 1.1 MB',
    ),
    _DocumentData(
      title: 'Maintenance Report',
      subtitle: 'PDF • 2.3 MB',
    ),
    _DocumentData(
      title: 'Safety Compliance',
      subtitle: 'PDF • 1.0 MB',
    ),
  ];

  // ============================================================
  // DOWNLOAD DOCUMENT
  // ============================================================

  void _downloadDocument(_DocumentData document) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${document.title} download started.',
        ),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'OK',
          onPressed: () {},
        ),
      ),
    );
  }

  // ============================================================
  // OPEN DOCUMENT
  // ============================================================

  void _openDocument(_DocumentData document) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            document.title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 68,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.picture_as_pdf,
                  size: 38,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                document.subtitle,
                style: const TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Document preview is ready.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: websiteNavy,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text(
                'Close',
                style: TextStyle(
                  color: websiteTextGrey,
                ),
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogContext);
                _downloadDocument(document);
              },
              icon: const Icon(
                Icons.download,
                size: 14,
              ),
              label: const Text(
                'Download',
                style: TextStyle(
                  fontSize: 10,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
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
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: const Text(
            'Would you like to contact the seller regarding this equipment?',
            style: TextStyle(
              fontSize: 12,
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
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Seller contact functionality will open here.',
                    ),
                    duration: Duration(seconds: 2),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              icon: const Icon(
                Icons.phone,
                size: 14,
              ),
              label: const Text(
                'Call',
                style: TextStyle(
                  fontSize: 11,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // REQUEST QUOTE
  // ============================================================

  void _requestQuote() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RequestQuotationScreen(
         
        ),
      ),
    );
  }

  // ============================================================
  // CART NAVIGATION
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
  // NOTIFICATIONS NAVIGATION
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
  // HOME NAVIGATION
  // ============================================================

  void _goHome() {
    Navigator.popUntil(
      context,
      (route) => route.isFirst,
    );
  }

  // ============================================================
  // CATEGORIES NAVIGATION
  // ============================================================

  void _openCategories() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EquipmentCategoriesScreen(),
      ),
    );
  }

  // ============================================================
  // ADD NAVIGATION
  // ============================================================

  void _openAddAction() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EquipmentCategoriesScreen(),
      ),
    );
  }

  // ============================================================
  // MESSAGES
  // ============================================================

  void _openMessages() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Messages screen',
        ),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ============================================================
  // PROFILE
  // ============================================================

  void _openProfile() {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Profile screen',
        ),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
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
            // ==================================================
            // EXISTING WEBSITE HEADER
            // ==================================================

            WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            // ==================================================
            // CONTENT
            // ==================================================

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      10,
                      7,
                      10,
                      2,
                    ),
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
                          'Product Documents',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    child: Text(
                      'Certificates, manuals and documents',
                      style: TextStyle(
                        fontSize: 7,
                        color: websiteTextGrey,
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: _documents.length,
                      itemBuilder: (context, index) {
                        final document = _documents[index];

                        return _DocumentItem(
                          title: document.title,
                          subtitle: document.subtitle,
                          onTap: () {
                            _openDocument(document);
                          },
                          onDownload: () {
                            _downloadDocument(document);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // ==================================================
            // ACTION BUTTONS
            // ==================================================

            _ActionButtons(
              onCallSeller: _callSeller,
              onRequestQuote: _requestQuote,
            ),

            // ==================================================
            // EXISTING WEBSITE BOTTOM NAVIGATION
            // ==================================================

            WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// DOCUMENT DATA
// ============================================================

class _DocumentData {
  final String title;
  final String subtitle;

  const _DocumentData({
    required this.title,
    required this.subtitle,
  });
}

// ============================================================
// DOCUMENT ITEM
// ============================================================

class _DocumentItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final VoidCallback onDownload;

  const _DocumentItem({
    required this.title,
    required this.subtitle,
    required this.onTap,
    required this.onDownload,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          height: 50,
          margin: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: websiteTextGrey.withValues(alpha: 0.18),
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 23,
                height: 26,
                decoration: BoxDecoration(
                  color: Colors.red.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Icon(
                  Icons.picture_as_pdf,
                  size: 14,
                  color: Colors.red,
                ),
              ),

              const SizedBox(width: 7),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 6.5,
                        color: websiteTextGrey,
                      ),
                    ),
                  ],
                ),
              ),

              // Preview
              IconButton(
                onPressed: onTap,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 25,
                  minHeight: 25,
                ),
                icon: const Icon(
                  Icons.visibility_outlined,
                  size: 15,
                  color: websiteNavy,
                ),
                tooltip: 'View document',
              ),

              // Download
              IconButton(
                onPressed: onDownload,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: 25,
                  minHeight: 25,
                ),
                icon: const Icon(
                  Icons.download_outlined,
                  size: 16,
                  color: websiteTeal,
                ),
                tooltip: 'Download document',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ACTION BUTTONS
// ============================================================

class _ActionButtons extends StatelessWidget {
  final VoidCallback onCallSeller;
  final VoidCallback onRequestQuote;

  const _ActionButtons({
    required this.onCallSeller,
    required this.onRequestQuote,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
padding: const EdgeInsets.fromLTRB(
  10,
  6,
  10,
  7,
),
child: Row(
  children: [
    Expanded(
      child: SizedBox(
        height: 30,
        child: ElevatedButton.icon(
          onPressed: onCallSeller,
          icon: const Icon(
            Icons.phone,
            size: 11,
            color: Colors.white,
          ),
          label: const Text(
            'Call Seller',
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: websiteNavy,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: EdgeInsets.zero,
          ),
        ),
      ),
    ),

    const SizedBox(width: 5),

    Expanded(
      child: SizedBox(
        height: 30,
        child: ElevatedButton(
          onPressed: onRequestQuote,
          style: ElevatedButton.styleFrom(
            backgroundColor: websiteNavy,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
            padding: EdgeInsets.zero,
          ),
          child: const Text(
            'Request Quote',
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ),
  ],
),
    );
  }
}