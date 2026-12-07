// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'ask_seller_screen.dart';
// import 'equipment_categories_screen.dart';
// import 'product_documents_screen.dart';
// import 'specifications_screen.dart';

// class ProductGalleryScreen extends StatefulWidget {
//   const ProductGalleryScreen({super.key});

//   @override
//   State<ProductGalleryScreen> createState() =>
//       _ProductGalleryScreenState();
// }

// class _ProductGalleryScreenState
//     extends State<ProductGalleryScreen> {
//   // ============================================================
//   // STATE
//   // ============================================================

//   int _selectedTab = 0;

//   final List<_GalleryItem> _images = [
//     _GalleryItem(
//       title: 'MRI 1',
//       image: 'assets/images/mri_machine.png',
//     ),
//     _GalleryItem(
//       title: 'MRI 2',
//       image: 'assets/images/mri_machine.png',
//     ),
//     _GalleryItem(
//       title: 'MRI 3',
//       image: 'assets/images/mri_machine.png',
//     ),
//     _GalleryItem(
//       title: 'MRI 4',
//       image: 'assets/images/mri_machine.png',
//     ),
//     _GalleryItem(
//       title: 'MRI 5',
//       image: 'assets/images/mri_machine.png',
//     ),
//   ];

//   // ============================================================
//   // TAB CHANGE
//   // ============================================================

//   void _selectTab(int index) {
//     setState(() {
//       _selectedTab = index;
//     });
//   }

//   // ============================================================
//   // OPEN IMAGE VIEWER
//   // ============================================================

//   void _openImageViewer(int initialIndex) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => _FullScreenGallery(
//           images: _images,
//           initialIndex: initialIndex,
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // VIDEO
//   // ============================================================

//   void _openVideo() {
//     showDialog(
//       context: context,
//       builder: (dialogContext) {
//         return Dialog(
//           backgroundColor: Colors.black,
//           insetPadding: const EdgeInsets.symmetric(
//             horizontal: 18,
//             vertical: 70,
//           ),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: SizedBox(
//             height: 280,
//             child: Stack(
//               children: [
//                 Center(
//                   child: Column(
//                     mainAxisAlignment:
//                         MainAxisAlignment.center,
//                     children: [
//                       Container(
//                         width: 65,
//                         height: 65,
//                         decoration: const BoxDecoration(
//                           color: websiteTeal,
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.play_arrow,
//                           size: 35,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 14),
//                       const Text(
//                         'MRI Machine Video',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 14,
//                           fontWeight: FontWeight.w700,
//                         ),
//                       ),
//                       const SizedBox(height: 5),
//                       const Text(
//                         'Video preview',
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontSize: 10,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: GestureDetector(
//                     onTap: () {
//                       Navigator.pop(dialogContext);
//                     },
//                     child: Container(
//                       width: 30,
//                       height: 30,
//                       decoration: const BoxDecoration(
//                         color: Colors.black54,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.close,
//                         color: Colors.white,
//                         size: 18,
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
//                     color:
//                         websiteTextGrey.withOpacity(0.35),
//                     borderRadius:
//                         BorderRadius.circular(10),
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
//                         borderRadius:
//                             BorderRadius.circular(7),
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
//             // ========================================================
//             // EXISTING WEBSITE HEADER
//             // ========================================================

//             WebsiteHeader(
//               onMenu: () {
//                 Navigator.pop(context);
//               },
//               onCart: _openCart,
//               onNotification: _openNotifications,
//             ),

//             // ========================================================
//             // IMAGES / VIDEOS TABS
//             // ========================================================

//             SizedBox(
//               height: 34,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         _selectTab(0);
//                       },
//                       behavior: HitTestBehavior.opaque,
//                       child: Column(
//                         mainAxisAlignment:
//                             MainAxisAlignment.end,
//                         children: [
//                           Text(
//                             'Images',
//                             style: TextStyle(
//                               fontSize: 9,
//                               fontWeight:
//                                   FontWeight.w600,
//                               color: _selectedTab == 0
//                                   ? websiteTeal
//                                   : websiteTextGrey,
//                             ),
//                           ),

//                           const SizedBox(height: 7),

//                           Container(
//                             height: 2,
//                             width: double.infinity,
//                             color: _selectedTab == 0
//                                 ? websiteTeal
//                                 : Colors.transparent,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   Expanded(
//                     child: GestureDetector(
//                       onTap: () {
//                         _selectTab(1);
//                       },
//                       behavior: HitTestBehavior.opaque,
//                       child: Column(
//                         mainAxisAlignment:
//                             MainAxisAlignment.end,
//                         children: [
//                           Text(
//                             'Videos',
//                             style: TextStyle(
//                               fontSize: 9,
//                               fontWeight:
//                                   _selectedTab == 1
//                                       ? FontWeight.w600
//                                       : FontWeight.normal,
//                               color: _selectedTab == 1
//                                   ? websiteTeal
//                                   : websiteTextGrey,
//                             ),
//                           ),

//                           const SizedBox(height: 7),

//                           Container(
//                             height: 2,
//                             width: double.infinity,
//                             color: _selectedTab == 1
//                                 ? websiteTeal
//                                 : Colors.transparent,
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ========================================================
//             // CONTENT
//             // ========================================================

//             Expanded(
//               child: _selectedTab == 0
//                   ? _buildImagesTab()
//                   : _buildVideosTab(),
//             ),

//             // ========================================================
//             // CALL SELLER + REQUEST QUOTE
//             // ========================================================

//             Padding(
//               padding: const EdgeInsets.fromLTRB(
//                 10,
//                 3,
//                 10,
//                 7,
//               ),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: SizedBox(
//                       height: 30,
//                       child: OutlinedButton.icon(
//                         onPressed: _callSeller,
//                         icon: const Icon(
//                           Icons.phone,
//                           size: 11,
//                           color: websiteTeal,
//                         ),
//                         label: const Text(
//                           'Call Seller',
//                           style: TextStyle(
//                             fontSize: 8,
//                             fontWeight:
//                                 FontWeight.w600,
//                             color: websiteTeal,
//                           ),
//                         ),
//                         style:
//                             OutlinedButton.styleFrom(
//                           side: const BorderSide(
//                             color: websiteTeal,
//                           ),
//                           shape:
//                               RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(
//                               6,
//                             ),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                       ),
//                     ),
//                   ),

//                   const SizedBox(width: 5),

//                   Expanded(
//                     child: SizedBox(
//                       height: 30,
//                       child: ElevatedButton(
//                         onPressed: _requestQuote,
//                         style:
//                             ElevatedButton.styleFrom(
//                           backgroundColor:
//                               websiteTeal,
//                           foregroundColor:
//                               Colors.white,
//                           elevation: 0,
//                           shape:
//                               RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(
//                               6,
//                             ),
//                           ),
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: const Text(
//                           'Request Quote',
//                           style: TextStyle(
//                             fontSize: 8,
//                             fontWeight:
//                                 FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // ========================================================
//             // EXISTING WEBSITE BOTTOM NAVIGATION
//             // ========================================================

//             const WebsiteBottomNavigation(
//               selectedIndex: 0,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // IMAGES TAB
//   // ============================================================

//   Widget _buildImagesTab() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(
//         9,
//         9,
//         9,
//         4,
//       ),
//       child: GridView.builder(
//         itemCount: _images.length + 1,
//         gridDelegate:
//             const SliverGridDelegateWithFixedCrossAxisCount(
//           crossAxisCount: 2,
//           crossAxisSpacing: 5,
//           mainAxisSpacing: 5,
//           childAspectRatio: 1.05,
//         ),
//         itemBuilder: (context, index) {
//           if (index == _images.length) {
//             return _VideoTile(
//               onTap: _openVideo,
//             );
//           }

//           final item = _images[index];

//           return _GalleryImage(
//             text: item.title,
//             image: item.image,
//             onTap: () {
//               _openImageViewer(index);
//             },
//           );
//         },
//       ),
//     );
//   }

//   // ============================================================
//   // VIDEOS TAB
//   // ============================================================

//   Widget _buildVideosTab() {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(
//         9,
//         9,
//         9,
//         4,
//       ),
//       child: ListView(
//         children: [
//           _VideoListTile(
//             title: 'MRI Machine Overview',
//             subtitle:
//                 'Siemens MAGNETOM Skyra 3T',
//             duration: '02:35',
//             onTap: _openVideo,
//           ),

//           const SizedBox(height: 7),

//           _VideoListTile(
//             title: 'Equipment Walkthrough',
//             subtitle:
//                 'Product condition and features',
//             duration: '01:48',
//             onTap: _openVideo,
//           ),

//           const SizedBox(height: 7),

//           _VideoListTile(
//             title: 'Machine Demonstration',
//             subtitle:
//                 'Operational demonstration',
//             duration: '03:12',
//             onTap: _openVideo,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // GALLERY ITEM MODEL
// // ============================================================

// class _GalleryItem {
//   final String title;
//   final String image;

//   const _GalleryItem({
//     required this.title,
//     required this.image,
//   });
// }

// // ============================================================
// // GALLERY IMAGE
// // ============================================================

// class _GalleryImage extends StatelessWidget {
//   final String text;
//   final String image;
//   final VoidCallback onTap;

//   const _GalleryImage({
//     required this.text,
//     required this.image,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(6),
//         child: Container(
//           decoration: BoxDecoration(
//             color:
//                 websiteTextGrey.withOpacity(0.15),
//             borderRadius:
//                 BorderRadius.circular(6),
//           ),
//           clipBehavior: Clip.antiAlias,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Image.asset(
//                 image,
//                 fit: BoxFit.contain,
//                 width: double.infinity,
//                 height: double.infinity,
//               ),

//               Container(
//                 width: double.infinity,
//                 height: double.infinity,
//                 color:
//                     Colors.white.withOpacity(0.48),
//               ),

//               Text(
//                 text,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.w700,
//                   color: websiteTeal,
//                 ),
//               ),

//               Positioned(
//                 bottom: 7,
//                 right: 7,
//                 child: Container(
//                   padding:
//                       const EdgeInsets.symmetric(
//                     horizontal: 6,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.black54,
//                     borderRadius:
//                         BorderRadius.circular(7),
//                   ),
//                   child: const Icon(
//                     Icons.zoom_in,
//                     size: 12,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // VIDEO TILE
// // ============================================================

// class _VideoTile extends StatelessWidget {
//   final VoidCallback onTap;

//   const _VideoTile({
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(6),
//         child: Container(
//           decoration: BoxDecoration(
//             color:
//                 websiteTextGrey.withOpacity(0.30),
//             borderRadius:
//                 BorderRadius.circular(6),
//           ),
//           child: const Center(
//             child: Column(
//               mainAxisAlignment:
//                   MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.play_circle_outline,
//                   size: 40,
//                   color: Colors.black54,
//                 ),
//                 SizedBox(height: 5),
//                 Text(
//                   'Video',
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),
//                 SizedBox(height: 3),
//                 Text(
//                   'Tap to preview',
//                   style: TextStyle(
//                     fontSize: 7,
//                     color: websiteTextGrey,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // VIDEO LIST TILE
// // ============================================================

// class _VideoListTile extends StatelessWidget {
//   final String title;
//   final String subtitle;
//   final String duration;
//   final VoidCallback onTap;

//   const _VideoListTile({
//     required this.title,
//     required this.subtitle,
//     required this.duration,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(8),
//         child: Container(
//           padding: const EdgeInsets.all(8),
//           decoration: BoxDecoration(
//             color:
//                 websiteTextGrey.withOpacity(0.12),
//             borderRadius:
//                 BorderRadius.circular(8),
//             border: Border.all(
//               color:
//                   websiteTextGrey.withOpacity(0.20),
//             ),
//           ),
//           child: Row(
//             children: [
//               Container(
//                 width: 72,
//                 height: 55,
//                 decoration: BoxDecoration(
//                   color:
//                       websiteNavy.withOpacity(0.08),
//                   borderRadius:
//                       BorderRadius.circular(6),
//                 ),
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     Image.asset(
//                       'assets/images/mri_machine.png',
//                       fit: BoxFit.contain,
//                       width: 60,
//                       height: 45,
//                     ),

//                     Container(
//                       width: 25,
//                       height: 25,
//                       decoration:
//                           const BoxDecoration(
//                         color: Colors.black54,
//                         shape: BoxShape.circle,
//                       ),
//                       child: const Icon(
//                         Icons.play_arrow,
//                         size: 16,
//                         color: Colors.white,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(width: 9),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         fontSize: 9,
//                         fontWeight:
//                             FontWeight.w700,
//                         color: websiteNavy,
//                       ),
//                     ),

//                     const SizedBox(height: 4),

//                     Text(
//                       subtitle,
//                       style: const TextStyle(
//                         fontSize: 7,
//                         color: websiteTextGrey,
//                       ),
//                     ),

//                     const SizedBox(height: 4),

//                     Text(
//                       duration,
//                       style: const TextStyle(
//                         fontSize: 7,
//                         fontWeight:
//                             FontWeight.w600,
//                         color: websiteTeal,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const Icon(
//                 Icons.chevron_right,
//                 size: 18,
//                 color: websiteTextGrey,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ============================================================
// // FULL SCREEN GALLERY
// // ============================================================

// class _FullScreenGallery extends StatefulWidget {
//   final List<_GalleryItem> images;
//   final int initialIndex;

//   const _FullScreenGallery({
//     required this.images,
//     required this.initialIndex,
//   });

//   @override
//   State<_FullScreenGallery> createState() =>
//       _FullScreenGalleryState();
// }

// class _FullScreenGalleryState
//     extends State<_FullScreenGallery> {
//   late PageController _pageController;
//   late int _currentIndex;

//   @override
//   void initState() {
//     super.initState();

//     _currentIndex = widget.initialIndex;

//     _pageController = PageController(
//       initialPage: widget.initialIndex,
//     );
//   }

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   void _nextImage() {
//     if (_currentIndex <
//         widget.images.length - 1) {
//       _pageController.nextPage(
//         duration:
//             const Duration(milliseconds: 250),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   void _previousImage() {
//     if (_currentIndex > 0) {
//       _pageController.previousPage(
//         duration:
//             const Duration(milliseconds: 250),
//         curve: Curves.easeInOut,
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,

//       appBar: AppBar(
//         backgroundColor: Colors.black,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         title: Text(
//           '${_currentIndex + 1}/${widget.images.length}',
//           style: const TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),

//       body: Stack(
//         children: [
//           PageView.builder(
//             controller: _pageController,
//             itemCount: widget.images.length,
//             onPageChanged: (index) {
//               setState(() {
//                 _currentIndex = index;
//               });
//             },
//             itemBuilder: (context, index) {
//               return InteractiveViewer(
//                 minScale: 0.8,
//                 maxScale: 4,
//                 child: Center(
//                   child: Image.asset(
//                     widget.images[index].image,
//                     fit: BoxFit.contain,
//                   ),
//                 ),
//               );
//             },
//           ),

//           if (_currentIndex > 0)
//             Positioned(
//               left: 10,
//               top: 0,
//               bottom: 0,
//               child: Center(
//                 child: _GalleryArrow(
//                   icon: Icons.chevron_left,
//                   onTap: _previousImage,
//                 ),
//               ),
//             ),

//           if (_currentIndex <
//               widget.images.length - 1)
//             Positioned(
//               right: 10,
//               top: 0,
//               bottom: 0,
//               child: Center(
//                 child: _GalleryArrow(
//                   icon: Icons.chevron_right,
//                   onTap: _nextImage,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// // ============================================================
// // GALLERY ARROW
// // ============================================================

// class _GalleryArrow extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;

//   const _GalleryArrow({
//     required this.icon,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 38,
//         height: 38,
//         decoration: const BoxDecoration(
//           color: Colors.black54,
//           shape: BoxShape.circle,
//         ),
//         child: Icon(
//           icon,
//           color: Colors.white,
//           size: 25,
//         ),
//       ),
//     );
//   }
// }




import 'package:flutter/material.dart';

import 'package:drskart/product_catalogue/request_quotation_screen.dart';
import 'package:drskart/product_catalogue/specifications_screen.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class ProductGalleryScreen extends StatefulWidget {
  final List<String> images;
  final String productName;

  const ProductGalleryScreen({
    super.key,
    required this.images,
    required this.productName,
  });

  @override
  State<ProductGalleryScreen> createState() =>
      _ProductGalleryScreenState();
}

class _ProductGalleryScreenState
    extends State<ProductGalleryScreen> {
  int _selectedTab = 0;

  late List<String> _images;

  @override
  void initState() {
    super.initState();

    _images = List<String>.from(widget.images);

    // Safety fallback if no image was passed.
    if (_images.isEmpty) {
      _images = [
        'assets/images/mri_machine.png',
      ];
    }
  }

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  void _openImageViewer(int initialIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => _FullScreenGallery(
          images: _images,
          initialIndex: initialIndex,
        ),
      ),
    );
  }

  // ============================================================
  // OPEN SPECIFICATIONS FOR SPECIFIC IMAGE
  // ============================================================

  void _openSpecifications(int imageIndex) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SpecificationsScreen(
          productName: widget.productName,
          image: _images[imageIndex],
          imageIndex: imageIndex,
        ),
      ),
    );
  }

  // ============================================================
  // VIDEO
  // ============================================================

  void _openVideo() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.black,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 70,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          child: SizedBox(
            height: 280,
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 65,
                        height: 65,
                        decoration:
                            const BoxDecoration(
                          color: websiteTeal,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          size: 35,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '${widget.productName} Video',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        'Video preview',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(dialogContext);
                    },
                    child: Container(
                      width: 30,
                      height: 30,
                      decoration:
                          const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 18,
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
          content: Text(
            'Would you like to contact the seller regarding ${widget.productName}?',
            style: const TextStyle(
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

                if (!mounted) return;

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Seller contact functionality will open here.',
                    ),
                    duration:
                        Duration(seconds: 2),
                    behavior:
                        SnackBarBehavior.floating,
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
                backgroundColor: websiteNavy,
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
        builder: (_) => const RequestQuotationScreen(),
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
  // NOTIFICATION NAVIGATION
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
            // EXISTING HEADER — UNCHANGED
            // ==================================================

            WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const SideMenuScreen(),
                  ),
                );
              },
              onCart: _openCart,
              onNotification:
                  _openNotifications,
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 0),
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
                    'Product Gallery',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            // ==================================================
            // TABS — UNCHANGED
            // ==================================================

            SizedBox(
              height: 34,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _selectTab(0);
                      },
                      behavior:
                          HitTestBehavior.opaque,
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.end,
                        children: [
                          Text(
                            'Images',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight:
                                  FontWeight.w600,
                              color:
                                  _selectedTab ==
                                          0
                                      ? websiteTeal
                                      : websiteTextGrey,
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Container(
                            height: 2,
                            width:
                                double.infinity,
                            color:
                                _selectedTab ==
                                        0
                                    ? websiteTeal
                                    : Colors
                                        .transparent,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        _selectTab(1);
                      },
                      behavior:
                          HitTestBehavior.opaque,
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.end,
                        children: [
                          Text(
                            'Videos',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight:
                                  _selectedTab ==
                                          1
                                      ? FontWeight.w600
                                      : FontWeight.normal,
                              color:
                                  _selectedTab ==
                                          1
                                      ? websiteTeal
                                      : websiteTextGrey,
                            ),
                          ),
                          const SizedBox(
                            height: 7,
                          ),
                          Container(
                            height: 2,
                            width:
                                double.infinity,
                            color:
                                _selectedTab ==
                                        1
                                    ? websiteTeal
                                    : Colors
                                        .transparent,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ==================================================
            // CONTENT
            // ==================================================

            Expanded(
              child: _selectedTab == 0
                  ? _buildImagesTab()
                  : _buildVideosTab(),
            ),

            // ==================================================
            // BOTTOM ACTION BUTTONS
            // ==================================================

            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                10,
                3,
                10,
                7,
              ),
              child: Row(
                children: [
                  Expanded(
  child: SizedBox(
    height: 30,
    child: ElevatedButton.icon(
      onPressed: _callSeller,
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
                        onPressed: _requestQuote,
                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              websiteNavy,
                          foregroundColor:
                              Colors.white,
                          elevation: 0,
                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(6),
                          ),
                          padding:
                              EdgeInsets.zero,
                        ),
                        child: const Text(
                          'Request Quote',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ==================================================
            // BOTTOM NAVIGATION — UNCHANGED
            // ==================================================

            const WebsiteBottomNavigation(
              selectedIndex: 0,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // IMAGES TAB
  // ============================================================

  Widget _buildImagesTab() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        9,
        9,
        9,
        4,
      ),
      child: GridView.builder(
        itemCount: _images.length + 1,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, index) {
          // Last tile remains the video tile.
          if (index == _images.length) {
            return _VideoTile(
              onTap: _openVideo,
            );
          }

          final String image =
              _images[index];

          return _GalleryImage(
            image: image,
            imageNumber: index + 1,
            onTap: () {
              _openImageViewer(index);
            },
            onSpecificationTap: () {
              _openSpecifications(index);
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // VIDEOS TAB
  // ============================================================

  Widget _buildVideosTab() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        9,
        9,
        9,
        4,
      ),
      child: ListView(
        children: [
          _VideoListTile(
            title:
                '${widget.productName} Overview',
            subtitle:
                widget.productName,
            duration: '02:35',
            image: _images.first,
            onTap: _openVideo,
          ),

          const SizedBox(height: 7),

          _VideoListTile(
            title: 'Equipment Walkthrough',
            subtitle:
                'Product condition and features',
            duration: '01:48',
            image: _images.first,
            onTap: _openVideo,
          ),

          const SizedBox(height: 7),

          _VideoListTile(
            title: 'Machine Demonstration',
            subtitle:
                'Operational demonstration',
            duration: '03:12',
            image: _images.first,
            onTap: _openVideo,
          ),
        ],
      ),
    );
  }
}

// ================================================================
// GALLERY IMAGE
// ================================================================

class _GalleryImage extends StatelessWidget {
  final String image;
  final int imageNumber;
  final VoidCallback onTap;
  final VoidCallback onSpecificationTap;

  const _GalleryImage({
    required this.image,
    required this.imageNumber,
    required this.onTap,
    required this.onSpecificationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(6),
        child: Container(
          decoration: BoxDecoration(
            color:
                websiteTextGrey.withValues(
              alpha: 0.15,
            ),
            borderRadius:
                BorderRadius.circular(6),
          ),
          clipBehavior:
              Clip.antiAlias,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // ==================================================
              // IMAGE
              // ==================================================

              Image.asset(
                image,
                fit: BoxFit.contain,
                width: double.infinity,
                height: double.infinity,
                errorBuilder:
                    (context, error, stackTrace) {
                  return const Icon(
                    Icons.image_outlined,
                    size: 45,
                    color: websiteTextGrey,
                  );
                },
              ),

              // ==================================================
              // EXISTING OVERLAY
              // ==================================================

              Container(
                width: double.infinity,
                height: double.infinity,
                color: Colors.white.withValues(
                  alpha: 0.48,
                ),
              ),

              // ==================================================
              // IMAGE LABEL
              // ==================================================

              Text(
                'Image $imageNumber',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight:
                      FontWeight.w700,
                  color: websiteTeal,
                ),
              ),

              // ==================================================
              // SPECIFICATION BUTTON
              // ==================================================

              Positioned(
                left: 7,
                bottom: 7,
                child: GestureDetector(
                  onTap:
                      onSpecificationTap,
                  child: Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 7,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: websiteNavy,
                      borderRadius:
                          BorderRadius.circular(
                        6,
                      ),
                    ),
                    child: const Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          size: 11,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Specifications',
                          style: TextStyle(
                            fontSize: 7,
                            fontWeight:
                                FontWeight.w600,
                            color:
                                Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ==================================================
              // EXISTING ZOOM ICON
              // ==================================================

              Positioned(
                bottom: 7,
                right: 7,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius:
                        BorderRadius.circular(7),
                  ),
                  child: const Icon(
                    Icons.zoom_in,
                    size: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
// VIDEO TILE
// ================================================================

class _VideoTile extends StatelessWidget {
  final VoidCallback onTap;

  const _VideoTile({
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(6),
        child: Container(
          decoration: BoxDecoration(
            color:
                websiteTextGrey.withValues(
              alpha: 0.30,
            ),
            borderRadius:
                BorderRadius.circular(6),
          ),
          child: const Center(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.play_circle_outline,
                  size: 40,
                  color: Colors.black54,
                ),
                SizedBox(height: 5),
                Text(
                  'Video',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Tap to preview',
                  style: TextStyle(
                    fontSize: 7,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================================================================
// VIDEO LIST TILE
// ================================================================

class _VideoListTile
    extends StatelessWidget {
  final String title;
  final String subtitle;
  final String duration;
  final String image;
  final VoidCallback onTap;

  const _VideoListTile({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius:
            BorderRadius.circular(8),
        child: Container(
          padding:
              const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color:
                websiteTextGrey.withValues(
              alpha: 0.12,
            ),
            borderRadius:
                BorderRadius.circular(8),
            border: Border.all(
              color:
                  websiteTextGrey.withValues(
                alpha: 0.20,
              ),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 72,
                height: 55,
                decoration:
                    BoxDecoration(
                  color:
                      websiteNavy.withValues(
                    alpha: 0.08,
                  ),
                  borderRadius:
                      BorderRadius.circular(
                    6,
                  ),
                ),
                child: Stack(
                  alignment:
                      Alignment.center,
                  children: [
                    Image.asset(
                      image,
                      fit: BoxFit.contain,
                      width: 60,
                      height: 45,
                      errorBuilder:
                          (
                        context,
                        error,
                        stackTrace,
                      ) {
                        return const Icon(
                          Icons.image_outlined,
                          color:
                              websiteTextGrey,
                        );
                      },
                    ),

                    Container(
                      width: 25,
                      height: 25,
                      decoration:
                          const BoxDecoration(
                        color:
                            Colors.black54,
                        shape:
                            BoxShape.circle,
                      ),
                      child:
                          const Icon(
                        Icons.play_arrow,
                        size: 16,
                        color:
                            Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 9),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow:
                          TextOverflow
                              .ellipsis,
                      style:
                          const TextStyle(
                        fontSize: 9,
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
                      subtitle,
                      maxLines: 2,
                      overflow:
                          TextOverflow
                              .ellipsis,
                      style:
                          const TextStyle(
                        fontSize: 7,
                        color:
                            websiteTextGrey,
                      ),
                    ),

                    const SizedBox(
                      height: 4,
                    ),

                    Text(
                      duration,
                      style:
                          const TextStyle(
                        fontSize: 7,
                        fontWeight:
                            FontWeight.w600,
                        color:
                            websiteTeal,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right,
                size: 18,
                color: websiteTextGrey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
// FULL SCREEN GALLERY
// ================================================================

class _FullScreenGallery
    extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _FullScreenGallery({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_FullScreenGallery> createState() =>
      _FullScreenGalleryState();
}

class _FullScreenGalleryState
    extends State<_FullScreenGallery> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();

    _currentIndex =
        widget.initialIndex;

    _pageController =
        PageController(
      initialPage:
          widget.initialIndex,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextImage() {
    if (_currentIndex <
        widget.images.length - 1) {
      _pageController.nextPage(
        duration:
            const Duration(
          milliseconds: 250,
        ),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousImage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration:
            const Duration(
          milliseconds: 250,
        ),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '${_currentIndex + 1}/${widget.images.length}',
          style:
              const TextStyle(
            fontSize: 13,
            fontWeight:
                FontWeight.w600,
          ),
        ),
      ),
      body: Stack(
        children: [
          PageView.builder(
            controller:
                _pageController,
            itemCount:
                widget.images.length,
            onPageChanged: (index) {
              setState(() {
                _currentIndex =
                    index;
              });
            },
            itemBuilder:
                (context, index) {
              return InteractiveViewer(
                minScale: 0.8,
                maxScale: 4,
                child: Center(
                  child: Image.asset(
                    widget.images[index],
                    fit:
                        BoxFit.contain,
                    errorBuilder:
                        (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return const Icon(
                        Icons
                            .image_outlined,
                        color:
                            Colors.white54,
                        size: 70,
                      );
                    },
                  ),
                ),
              );
            },
          ),

          if (_currentIndex > 0)
            Positioned(
              left: 10,
              top: 0,
              bottom: 0,
              child: Center(
                child:
                    _GalleryArrow(
                  icon: Icons
                      .chevron_left,
                  onTap:
                      _previousImage,
                ),
              ),
            ),

          if (_currentIndex <
              widget.images.length -
                  1)
            Positioned(
              right: 10,
              top: 0,
              bottom: 0,
              child: Center(
                child:
                    _GalleryArrow(
                  icon: Icons
                      .chevron_right,
                  onTap:
                      _nextImage,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ================================================================
// GALLERY ARROW
// ================================================================

class _GalleryArrow
    extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _GalleryArrow({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration:
            const BoxDecoration(
          color: Colors.black54,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: 25,
        ),
      ),
    );
  }
}
