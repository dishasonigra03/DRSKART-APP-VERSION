// import 'package:flutter/material.dart';

// import '../buyer_dashboard/notifications_screen.dart';
// import '../orders_payments/shopping_cart_screen.dart';
// import '../website/website_widgets.dart';

// import 'availability_screen.dart';
// import 'ask_seller_screen.dart';
// import 'product_gallery_screen.dart';
// import 'product_documents_screen.dart';
// import 'save_product_screen.dart';
// import 'share_product_screen.dart';
// import 'package:drskart/website/side_menu_screen.dart';

// import '../product_catalogue/specifications_screen.dart';
// import '../product_catalogue/ratings_screen.dart';
// import '../product_catalogue/reviews_screen.dart';
// import '../product_catalogue/seller_information_screen.dart';
// import '../product_catalogue/compare_products_screen.dart';
// import '../product_catalogue/warranty_details_screen.dart';
// import '../product_catalogue/shipping_details_screen.dart';
// import '../product_catalogue/request_quotation_screen.dart';
// import '../product_catalogue/similar_equipment_screen.dart';

// class ProductDetailsScreen extends StatefulWidget {
//   final String productName;
//   final String category;
//   final String location;
//   final String price;
//   final String image;
//   final String shortName;

//   final List<String> galleryImages;

//   const ProductDetailsScreen({
//     super.key,
//     required this.productName,
//     required this.category,
//     required this.location,
//     required this.price,
//     required this.image,
//     required this.shortName,
//     this.galleryImages = const [],
//   });

//   @override
//   State<ProductDetailsScreen> createState() =>
//       _ProductDetailsScreenState();
// }

// class _ProductDetailsScreenState
//     extends State<ProductDetailsScreen> {
//   int selectedImageIndex = 0;

//   bool isWishlisted = false;
//   bool isCompared = false;

//   late List<String> images;

//   @override
//   void initState() {
//     super.initState();

//     images = [];

//     if (widget.image.trim().isNotEmpty) {
//       images.add(widget.image);
//     }

//     for (final imagePath in widget.galleryImages) {
//       if (imagePath.trim().isNotEmpty &&
//           !images.contains(imagePath)) {
//         images.add(imagePath);
//       }
//     }

//     if (images.isEmpty) {
//       images.add('assets/images/mri_machine.png');
//     }
//   }

//   // ============================================================
//   // WISHLIST
//   // ============================================================

//   void _toggleWishlist() {
//     setState(() {
//       isWishlisted = !isWishlisted;
//     });

//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     if (isWishlisted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(
//             'Product added to wishlist.',
//             style: TextStyle(
//               fontSize: 11,
//             ),
//           ),
//           backgroundColor: websiteNavy,
//           behavior: SnackBarBehavior.floating,
//           duration: const Duration(seconds: 1),
//           action: SnackBarAction(
//             label: 'VIEW',
//             textColor: Colors.white,
//             onPressed: _openSaveProduct,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Product removed from wishlist.',
//             style: TextStyle(
//               fontSize: 11,
//             ),
//           ),
//           backgroundColor: websiteNavy,
//           behavior: SnackBarBehavior.floating,
//           duration: Duration(seconds: 1),
//         ),
//       );
//     }
//   }

//   void _openSaveProduct() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const SaveProductScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // COMPARE
//   // ============================================================

//   void _toggleCompare() {
//     setState(() {
//       isCompared = !isCompared;
//     });

//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     if (isCompared) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(
//             'Product added to compare.',
//             style: TextStyle(
//               fontSize: 11,
//             ),
//           ),
//           backgroundColor: websiteNavy,
//           behavior: SnackBarBehavior.floating,
//           duration: const Duration(seconds: 1),
//           action: SnackBarAction(
//             label: 'VIEW',
//             textColor: Colors.white,
//             onPressed: _openCompare,
//           ),
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Product removed from compare.',
//             style: TextStyle(
//               fontSize: 11,
//             ),
//           ),
//           backgroundColor: websiteNavy,
//           behavior: SnackBarBehavior.floating,
//           duration: Duration(seconds: 1),
//         ),
//       );
//     }
//   }

//   void _openCompare() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const CompareProductsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // SHARE
//   // ============================================================

//   void _shareProduct() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const ShareProductScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // AVAILABILITY
//   // ============================================================

//   void _openAvailability() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => AvailabilityScreen(
//           productName: widget.productName,
//           category: widget.category,
//           price: widget.price,
//           image: widget.image,
//           location: widget.location,
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // ASK SELLER
//   // ============================================================

//   void _askSeller() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => AskSellerScreen(
//           productName: widget.productName,
//           category: widget.category,
//           price: widget.price,
//           image: widget.image,
//           location: widget.location,
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // PRODUCT GALLERY
//   // ============================================================

//   void _openProductGallery() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => ProductGalleryScreen(
//           productName: widget.productName,
//           images: images,
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // SPECIFICATIONS
//   // ============================================================

//   void _openProductSpecifications() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const SpecificationsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // DOCUMENTS
//   // ============================================================

//   void _openProductDocuments() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const ProductDocumentsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // RATINGS
//   // ============================================================

//   void _openRatings() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const RatingsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // REVIEWS
//   // ============================================================

//   void _openReviews() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const ReviewsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // SELLER INFORMATION
//   // ============================================================

//   void _openSellerInformation() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const SellerInformationScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // COMPARE FROM INFORMATION
//   // ============================================================

//   void _openCompareFromInformation() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const CompareProductsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // WARRANTY
//   // ============================================================

//   void _openWarrantyDetails() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const WarrantyDetailsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // SHIPPING
//   // ============================================================

//   void _openShippingDetails() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const ShippingDetailsScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // REQUEST QUOTATION
//   // ============================================================

//   void _openRequestQuotation() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const RequestQuotationScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // SIMILAR EQUIPMENT
//   // ============================================================

//   void _openSimilarEquipment() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const SimilarEquipmentScreen(),
//       ),
//     );
//   }

//   // ============================================================
//   // REPORT LISTING
//   // ============================================================

//   void _reportListing() {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(16),
//         ),
//       ),
//       builder: (context) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(
//               18,
//               12,
//               18,
//               20,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment:
//                   CrossAxisAlignment.start,
//               children: [
//                 Center(
//                   child: Container(
//                     width: 40,
//                     height: 4,
//                     decoration: BoxDecoration(
//                       color: websiteBorder,
//                       borderRadius:
//                           BorderRadius.circular(10),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 const Text(
//                   'Report Listing',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 5),

//                 const Text(
//                   'Why are you reporting this listing?',
//                   style: TextStyle(
//                     fontSize: 9,
//                     color: websiteTextGrey,
//                   ),
//                 ),

//                 const SizedBox(height: 14),

//                 _reportReason(
//                   context,
//                   'Incorrect information',
//                 ),

//                 _reportReason(
//                   context,
//                   'Misleading or fake listing',
//                 ),

//                 _reportReason(
//                   context,
//                   'Wrong price or product details',
//                 ),

//                 _reportReason(
//                   context,
//                   'Duplicate listing',
//                 ),

//                 _reportReason(
//                   context,
//                   'Other issue',
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _reportReason(
//     BuildContext context,
//     String reason,
//   ) {
//     return InkWell(
//       onTap: () {
//         Navigator.pop(context);

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               'Report submitted: $reason',
//               style: const TextStyle(
//                 fontSize: 11,
//               ),
//             ),
//             backgroundColor: websiteNavy,
//             behavior: SnackBarBehavior.floating,
//           ),
//         );
//       },
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.symmetric(
//           vertical: 10,
//           horizontal: 4,
//         ),
//         child: Row(
//           children: [
//             const Icon(
//               Icons.radio_button_unchecked,
//               size: 16,
//               color: websiteTextGrey,
//             ),

//             const SizedBox(width: 9),

//             Expanded(
//               child: Text(
//                 reason,
//                 style: const TextStyle(
//                   fontSize: 9,
//                   color: websiteNavy,
//                 ),
//               ),
//             ),
//           ],
//         ),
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

//       // ========================================================
//       // WEBSITE HEADER
//       // ========================================================

//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(84),
//         child: SafeArea(
//           top: true,
//           bottom: false,
//           child: SizedBox(
//             height: 60,
//             child: WebsiteHeader(
//               onMenu: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) =>
//                         const SideMenuScreen(),
//                   ),
//                 );
//               },
//                onCart: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => const ShoppingCartScreen(),
//     ),
//   );
// },

//        onNotification: () {
//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (context) => const NotificationsScreen(),
//     ),
//   );
// },
//             ),
//           ),
//         ),
//       ),

//       // ========================================================
//       // BODY
//       // ========================================================

//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [

//                     // ==================================================
//                     // BACK + TITLE
//                     // ==================================================

//                     Padding(
//                       padding:
//                           const EdgeInsets.symmetric(
//                         horizontal: 4,
//                       ),
//                       child: Row(
//                         children: [
//                           IconButton(
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                             icon: const Icon(
//                               Icons.chevron_left,
//                               size: 22,
//                               color: websiteNavy,
//                             ),
//                           ),

//                           const Expanded(
//                             child: Text(
//                               'Product Details',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight:
//                                     FontWeight.w700,
//                                 color: websiteNavy,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),

//                     // ==================================================
//                     // GALLERY
//                     // ==================================================

//                     _buildGallery(),

//                     const SizedBox(height: 12),

//                     // ==================================================
//                     // PRODUCT INFORMATION
//                     // ==================================================

//                     Padding(
//                       padding:
//                           const EdgeInsets.symmetric(
//                         horizontal: 12,
//                       ),
//                       child: Column(
//                         crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                         children: [

//                           // ==================================================
//                           // SHORT PRODUCT NAME
//                           // ==================================================

//                           Text(
//                             widget.shortName.isEmpty
//                                 ? 'Siemens MAGNETOM Skyra 3T'
//                                 : widget.shortName,
//                             style: const TextStyle(
//                               fontSize: 12,
//                               fontWeight:
//                                   FontWeight.w600,
//                               color: websiteTeal,
//                             ),
//                           ),

//                           const SizedBox(height: 6),

//                           // ==================================================
//                           // FULL PRODUCT NAME
//                           // ==================================================

//                           Text(
//                             widget.productName.isEmpty
//                                 ? 'Siemens MAGNETOM Skyra 3T MRI Machine'
//                                 : widget.productName,
//                             style: const TextStyle(
//                               fontSize: 15,
//                               fontWeight:
//                                   FontWeight.w700,
//                               color: websiteNavy,
//                             ),
//                           ),

//                           const SizedBox(height: 7),

//                           // ==================================================
//                           // PRICE + GST
//                           // ==================================================

//                           RichText(
//                             text: TextSpan(
//                               children: [
//                                 TextSpan(
//                                   text: widget.price.isEmpty
//                                       ? '₹ 1,25,00,000'
//                                       : widget.price,
//                                   style:
//                                       const TextStyle(
//                                     fontSize: 17,
//                                     fontWeight:
//                                         FontWeight.w800,
//                                     color: websiteNavy,
//                                   ),
//                                 ),

//                                 const TextSpan(
//                                   text:
//                                       ' (Excluding GST)',
//                                   style: TextStyle(
//                                     fontSize: 8,
//                                     fontWeight:
//                                         FontWeight.w400,
//                                     color:
//                                         websiteTextGrey,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),

//                           const SizedBox(height: 4),

//                           // ==================================================
//                           // NEGOTIABLE
//                           // ==================================================

//                           const Text(
//                             'Negotiable',
//                             style: TextStyle(
//                               fontSize: 9,
//                               fontWeight:
//                                   FontWeight.w600,
//                               color: websiteTeal,
//                             ),
//                           ),

//                           const SizedBox(height: 7),

//                           // ==================================================
//                           // CONDITION / AGE / LOCATION
//                           // ==================================================

//                           Wrap(
//                             spacing: 10,
//                             runSpacing: 4,
//                             children: [
//                               _ProductInfoItem(
//                                 icon: Icons.circle,
//                                 text: 'Used',
//                               ),

//                               _ProductInfoItem(
//                                 icon: Icons.circle,
//                                 text: '3 Years Old',
//                               ),

//                               _ProductInfoItem(
//                                 icon: Icons
//                                     .location_on_outlined,
//                                 text: widget.location.isEmpty
//                                     ? 'Mumbai, Maharashtra'
//                                     : widget.location,
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 5),

//                           // ==================================================
//                           // LISTED DATE + ID
//                           // ==================================================

//                           const Text(
//                             'Listed on 10 May 2024   |   ID: #DRS12345',
//                             style: TextStyle(
//                               fontSize: 7,
//                               color: websiteTextGrey,
//                             ),
//                           ),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // WISHLIST / COMPARE / SHARE
//                           // ==================================================

//                           Row(
//                             children: [
//                               Expanded(
//                                 child:
//                                     _ProductActionButton(
//                                   icon: isWishlisted
//                                       ? Icons.favorite
//                                       : Icons
//                                           .favorite_border,
//                                   label: isWishlisted
//                                       ? 'Wishlisted'
//                                       : 'Wishlist',
//                                   active:
//                                       isWishlisted,
//                                   onTap:
//                                       _toggleWishlist,
//                                 ),
//                               ),

//                               const SizedBox(width: 6),

//                               Expanded(
//                                 child:
//                                     _ProductActionButton(
//                                   icon: isCompared
//                                       ? Icons
//                                           .check_circle
//                                       : Icons
//                                           .compare_arrows,
//                                   label: isCompared
//                                       ? 'Compared'
//                                       : 'Compare',
//                                   active: isCompared,
//                                   onTap:
//                                       _toggleCompare,
//                                 ),
//                               ),

//                               const SizedBox(width: 6),

//                               Expanded(
//                                 child:
//                                     _ProductActionButton(
//                                   icon: Icons
//                                       .share_outlined,
//                                   label: 'Share',
//                                   onTap:
//                                       _shareProduct,
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 14),

//                           // ==================================================
//                           // SELLER
//                           // ==================================================

//                           _sellerCard(),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // PRODUCT DETAILS
//                           // ==================================================

//                           _detailsCard(),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // DESCRIPTION
//                           // ==================================================

//                           _descriptionCard(),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // RATINGS + REVIEWS
//                           // ==================================================

//                           _ratingsReviewsCard(),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // MORE INFORMATION
//                           // ==================================================

//                           _productInformationNavigation(),

//                           const SizedBox(height: 12),

//                           // ==================================================
//                           // REQUEST QUOTATION
//                           // ==================================================

//                           _requestQuotationCard(),

//                           const SizedBox(height: 10),

//                           // ==================================================
//                           // SIMILAR EQUIPMENT
//                           // ==================================================

//                           _similarEquipmentCard(),

//                           const SizedBox(height: 10),

//                           // ==================================================
//                           // REPORT LISTING
//                           // ==================================================

//                           _reportListingCard(),

//                           const SizedBox(height: 14),

//                           // ==================================================
//                           // CHECK AVAILABILITY + ASK SELLER
//                           // ==================================================

//                           Row(
//                             children: [
//                               Expanded(
//                                 child: SizedBox(
//                                   height: 38,
//                                   child:
//                                       OutlinedButton(
//                                     onPressed:
//                                         _openAvailability,
//                                     style:
//                                         OutlinedButton
//                                             .styleFrom(
//                                       side:
//                                           const BorderSide(
//                                         color:
//                                             websiteTeal,
//                                       ),
//                                       shape:
//                                           RoundedRectangleBorder(
//                                         borderRadius:
//                                             BorderRadius
//                                                 .circular(
//                                           6,
//                                         ),
//                                       ),
//                                     ),
//                                     child: const Text(
//                                       'Check Availability',
//                                       style: TextStyle(
//                                         fontSize: 9,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w600,
//                                         color:
//                                             websiteTeal,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),

//                               const SizedBox(width: 7),

//                               Expanded(
//                                 child: SizedBox(
//                                   height: 38,
//                                   child:
//                                       ElevatedButton(
//                                     onPressed:
//                                         _askSeller,
//                                     style:
//                                         ElevatedButton
//                                             .styleFrom(
//                                       backgroundColor:
//                                           websiteTeal,
//                                       foregroundColor:
//                                           Colors.white,
//                                       elevation: 0,
//                                       shape:
//                                           RoundedRectangleBorder(
//                                         borderRadius:
//                                             BorderRadius
//                                                 .circular(
//                                           6,
//                                         ),
//                                       ),
//                                     ),
//                                     child: const Text(
//                                       'Ask Seller',
//                                       style: TextStyle(
//                                         fontSize: 9,
//                                         fontWeight:
//                                             FontWeight
//                                                 .w600,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 20),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             // ======================================================
//             // BOTTOM NAVIGATION
//             // ======================================================

//             const WebsiteBottomNavigation(
//               selectedIndex: 0,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // GALLERY
//   // ============================================================

//   Widget _buildGallery() {
//     return Column(
//       children: [
//         Container(
//           margin: const EdgeInsets.symmetric(
//             horizontal: 12,
//           ),
//           width: double.infinity,
//           height: 220,
//           decoration: BoxDecoration(
//             color: websiteLightGrey,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(
//               color: websiteBorder,
//             ),
//           ),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(10),
//             child: Image.asset(
//               images[selectedImageIndex],
//               fit: BoxFit.contain,
//               errorBuilder:
//                   (context, error, stackTrace) {
//                 return const Center(
//                   child: Icon(
//                     Icons.medical_services_outlined,
//                     color: websiteTeal,
//                     size: 55,
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),

//         const SizedBox(height: 8),

//         SizedBox(
//           height: 62,
//           child: ListView.separated(
//             padding:
//                 const EdgeInsets.symmetric(
//               horizontal: 12,
//             ),
//             scrollDirection: Axis.horizontal,
//             itemCount: images.length,
//             separatorBuilder: (_, __) =>
//                 const SizedBox(width: 7),
//             itemBuilder: (context, index) {
//               final bool selected =
//                   selectedImageIndex == index;

//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     selectedImageIndex = index;
//                   });
//                 },
//                 child: AnimatedContainer(
//                   duration:
//                       const Duration(
//                     milliseconds: 180,
//                   ),
//                   width: 62,
//                   height: 62,
//                   padding:
//                       const EdgeInsets.all(2),
//                   decoration:
//                       BoxDecoration(
//                     color: Colors.white,
//                     borderRadius:
//                         BorderRadius.circular(
//                       7,
//                     ),
//                     border: Border.all(
//                       color: selected
//                           ? websiteTeal
//                           : websiteBorder,
//                       width:
//                           selected ? 2 : 1,
//                     ),
//                   ),
//                   child: ClipRRect(
//                     borderRadius:
//                         BorderRadius.circular(
//                       5,
//                     ),
//                     child: Image.asset(
//                       images[index],
//                       fit: BoxFit.contain,
//                       errorBuilder:
//                           (
//                         context,
//                         error,
//                         stackTrace,
//                       ) {
//                         return const Icon(
//                           Icons.image_outlined,
//                           color:
//                               websiteTextGrey,
//                           size: 22,
//                         );
//                       },
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   // ============================================================
//   // SELLER CARD
//   // ============================================================

//   Widget _sellerCard() {
//     return InkWell(
//       onTap: _openSellerInformation,
//       borderRadius: BorderRadius.circular(8),
//       child: Container(
//         width: double.infinity,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//           color: websiteLightGrey,
//           borderRadius: BorderRadius.circular(8),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 36,
//               height: 36,
//               decoration: const BoxDecoration(
//                 color: websiteLightTeal,
//                 shape: BoxShape.circle,
//               ),
//               child: const Icon(
//                 Icons.storefront,
//                 size: 19,
//                 color: websiteTeal,
//               ),
//             ),

//             const SizedBox(width: 9),

//             const Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'MedEquip Solutions',
//                     style: TextStyle(
//                       fontSize: 10,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),

//                   SizedBox(height: 3),

//                   Text(
//                     'Verified Seller',
//                     style: TextStyle(
//                       fontSize: 8,
//                       color: websiteTeal,
//                       fontWeight:
//                           FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: websiteTextGrey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // DETAILS CARD
//   // ============================================================

//   Widget _detailsCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: websiteBorder,
//         ),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Product Details',
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 8),

//           _detailRow(
//             'Product',
//             widget.shortName.isEmpty
//                 ? 'Siemens MAGNETOM Skyra 3T'
//                 : widget.shortName,
//           ),

//           _detailRow(
//             'Category',
//             widget.category,
//           ),

//           _detailRow(
//             'Condition',
//             'Used',
//           ),

//           _detailRow(
//             'Age',
//             '3 Years Old',
//           ),

//           _detailRow(
//             'Location',
//             widget.location.isEmpty
//                 ? 'Mumbai, Maharashtra'
//                 : widget.location,
//           ),

//           _detailRow(
//             'Availability',
//             'In Stock',
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _detailRow(
//     String label,
//     String value,
//   ) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         vertical: 4,
//       ),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 8,
//                 color: websiteTextGrey,
//               ),
//             ),
//           ),

//           Expanded(
//             child: Text(
//               value,
//               textAlign: TextAlign.right,
//               style: const TextStyle(
//                 fontSize: 8,
//                 fontWeight:
//                     FontWeight.w600,
//                 color: websiteNavy,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // DESCRIPTION
//   // ============================================================

//   Widget _descriptionCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         border: Border.all(
//           color: websiteBorder,
//         ),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: const Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           Text(
//             'Description',
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           SizedBox(height: 6),

//           Text(
//             'Siemens MAGNETOM Skyra 3T MRI Machine in good working condition. Suitable for hospitals, diagnostic centres and medical imaging facilities. Contact the seller for complete technical specifications, installation requirements and inspection details.',
//             style: TextStyle(
//               fontSize: 8,
//               height: 1.5,
//               color: websiteTextGrey,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // RATINGS + REVIEWS
//   // ============================================================

//   Widget _ratingsReviewsCard() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(8),
//         border: Border.all(
//           color: websiteBorder,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'Ratings & Reviews',
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 9),

//           Row(
//             children: [
//               const Text(
//                 '4.8',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight:
//                       FontWeight.w800,
//                   color: websiteNavy,
//                 ),
//               ),

//               const SizedBox(width: 8),

//               Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children:
//                         List.generate(
//                       5,
//                       (index) =>
//                           const Icon(
//                         Icons.star,
//                         size: 13,
//                         color:
//                             Colors.amber,
//                       ),
//                     ),
//                   ),

//                   const SizedBox(height: 2),

//                   const Text(
//                     '24 Ratings • 12 Reviews',
//                     style: TextStyle(
//                       fontSize: 7.5,
//                       color:
//                           websiteTextGrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),

//           const SizedBox(height: 9),

//           Row(
//             children: [
//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: _openRatings,
//                   style:
//                       OutlinedButton.styleFrom(
//                     minimumSize:
//                         const Size(0, 32),
//                     side:
//                         const BorderSide(
//                       color:
//                           websiteBorder,
//                     ),
//                     shape:
//                         RoundedRectangleBorder(
//                       borderRadius:
//                           BorderRadius
//                               .circular(6),
//                     ),
//                   ),
//                   child: const Text(
//                     'View Ratings',
//                     style: TextStyle(
//                       fontSize: 8,
//                       color:
//                           websiteNavy,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(width: 7),

//               Expanded(
//                 child: OutlinedButton(
//                   onPressed: _openReviews,
//                   style:
//                       OutlinedButton.styleFrom(
//                     minimumSize:
//                         const Size(0, 32),
//                     side:
//                         const BorderSide(
//                       color:
//                           websiteBorder,
//                     ),
//                     shape:
//                         RoundedRectangleBorder(
//                       borderRadius:
//                           BorderRadius
//                               .circular(6),
//                     ),
//                   ),
//                   child: const Text(
//                     'View Reviews',
//                     style: TextStyle(
//                       fontSize: 8,
//                       color:
//                           websiteNavy,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // MORE INFORMATION
//   // ============================================================

//   Widget _productInformationNavigation() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius:
//             BorderRadius.circular(8),
//         border: Border.all(
//           color: websiteBorder,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment:
//             CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'More Information',
//             style: TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 8),

//           _informationTile(
//             icon:
//                 Icons.photo_library_outlined,
//             title: 'Product Gallery',
//             subtitle:
//                 'View product images',
//             onTap:
//                 _openProductGallery,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon: Icons.settings_outlined,
//             title:
//                 'Product Specifications',
//             subtitle:
//                 'View technical specifications',
//             onTap:
//                 _openProductSpecifications,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon:
//                 Icons.description_outlined,
//             title: 'Product Documents',
//             subtitle:
//                 'View product documents',
//             onTap:
//                 _openProductDocuments,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon:
//                 Icons.storefront_outlined,
//             title:
//                 'Seller Information',
//             subtitle:
//                 'View seller profile and details',
//             onTap:
//                 _openSellerInformation,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon:
//                 Icons.verified_user_outlined,
//             title: 'Warranty Details',
//             subtitle:
//                 'View warranty and coverage',
//             onTap:
//                 _openWarrantyDetails,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon:
//                 Icons.local_shipping_outlined,
//             title: 'Shipping Details',
//             subtitle:
//                 'View shipping and delivery details',
//             onTap:
//                 _openShippingDetails,
//           ),

//           const SizedBox(height: 7),

//           _informationTile(
//             icon:
//                 Icons.compare_arrows,
//             title: 'Compare Equipment',
//             subtitle:
//                 'Compare this equipment with others',
//             onTap:
//                 _openCompareFromInformation,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _informationTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius:
//           BorderRadius.circular(7),
//       child: Container(
//         padding:
//             const EdgeInsets.symmetric(
//           horizontal: 9,
//           vertical: 9,
//         ),
//         decoration: BoxDecoration(
//           color: websiteLightGrey,
//           borderRadius:
//               BorderRadius.circular(7),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Row(
//           children: [
//             Icon(
//               icon,
//               size: 18,
//               color: websiteTeal,
//             ),

//             const SizedBox(width: 9),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       fontSize: 9,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),

//                   const SizedBox(height: 2),

//                   Text(
//                     subtitle,
//                     style:
//                         const TextStyle(
//                       fontSize: 7.5,
//                       color:
//                           websiteTextGrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             const Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: websiteTextGrey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // REQUEST QUOTATION
//   // ============================================================

//   Widget _requestQuotationCard() {
//     return InkWell(
//       onTap: _openRequestQuotation,
//       borderRadius:
//           BorderRadius.circular(8),
//       child: Container(
//         width: double.infinity,
//         padding:
//             const EdgeInsets.symmetric(
//           horizontal: 10,
//           vertical: 11,
//         ),
//         decoration: BoxDecoration(
//           color: websiteLightTeal,
//           borderRadius:
//               BorderRadius.circular(8),
//           border: Border.all(
//             color:
//                 websiteTeal.withOpacity(
//               0.35,
//             ),
//           ),
//         ),
//         child: const Row(
//           children: [
//             Icon(
//               Icons.request_quote_outlined,
//               size: 19,
//               color: websiteTeal,
//             ),

//             SizedBox(width: 9),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Request Quotation',
//                     style: TextStyle(
//                       fontSize: 9,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),

//                   SizedBox(height: 2),

//                   Text(
//                     'Request a quotation from the seller',
//                     style: TextStyle(
//                       fontSize: 7.5,
//                       color:
//                           websiteTextGrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: websiteTeal,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // SIMILAR EQUIPMENT
//   // ============================================================

//   Widget _similarEquipmentCard() {
//     return InkWell(
//       onTap: _openSimilarEquipment,
//       borderRadius:
//           BorderRadius.circular(8),
//       child: Container(
//         width: double.infinity,
//         padding:
//             const EdgeInsets.symmetric(
//           horizontal: 10,
//           vertical: 11,
//         ),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius:
//               BorderRadius.circular(8),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: const Row(
//           children: [
//             Icon(
//               Icons.medical_services_outlined,
//               size: 19,
//               color: websiteTeal,
//             ),

//             SizedBox(width: 9),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Similar Equipment',
//                     style: TextStyle(
//                       fontSize: 9,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),

//                   SizedBox(height: 2),

//                   Text(
//                     'Explore similar medical equipment',
//                     style: TextStyle(
//                       fontSize: 7.5,
//                       color:
//                           websiteTextGrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: websiteTextGrey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ============================================================
//   // REPORT LISTING CARD
//   // ============================================================

//   Widget _reportListingCard() {
//     return InkWell(
//       onTap: _reportListing,
//       borderRadius:
//           BorderRadius.circular(8),
//       child: Container(
//         width: double.infinity,
//         padding:
//             const EdgeInsets.symmetric(
//           horizontal: 10,
//           vertical: 10,
//         ),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius:
//               BorderRadius.circular(8),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: const Row(
//           children: [
//             Icon(
//               Icons.flag_outlined,
//               size: 18,
//               color: Colors.redAccent,
//             ),

//             SizedBox(width: 9),

//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Report Listing',
//                     style: TextStyle(
//                       fontSize: 9,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),

//                   SizedBox(height: 2),

//                   Text(
//                     'Report an issue with this listing',
//                     style: TextStyle(
//                       fontSize: 7.5,
//                       color:
//                           websiteTextGrey,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Icon(
//               Icons.chevron_right,
//               size: 18,
//               color: websiteTextGrey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ================================================================
// // PRODUCT INFO ITEM
// // ================================================================

// class _ProductInfoItem
//     extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _ProductInfoItem({
//     required this.icon,
//     required this.text,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize:
//           MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           size: 6,
//           color: websiteTextGrey,
//         ),

//         const SizedBox(width: 3),

//         Text(
//           text,
//           style: const TextStyle(
//             fontSize: 7,
//             color: websiteTextGrey,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ================================================================
// // PRODUCT ACTION BUTTON
// // ================================================================

// class _ProductActionButton
//     extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback onTap;
//   final bool active;

//   const _ProductActionButton({
//     required this.icon,
//     required this.label,
//     required this.onTap,
//     this.active = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius:
//           BorderRadius.circular(6),
//       child: Container(
//         height: 34,
//         decoration: BoxDecoration(
//           color: active
//               ? websiteLightTeal
//               : Colors.white,
//           borderRadius:
//               BorderRadius.circular(6),
//           border: Border.all(
//             color: active
//                 ? websiteTeal
//                 : websiteBorder,
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment:
//               MainAxisAlignment.center,
//           children: [
//             Icon(
//               icon,
//               size: 14,
//               color: active
//                   ? websiteTeal
//                   : websiteTextGrey,
//             ),

//             const SizedBox(width: 4),

//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 7.5,
//                 fontWeight:
//                     FontWeight.w600,
//                 color: active
//                     ? websiteTeal
//                     : websiteNavy,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }




// ignore_for_file: unused_element

import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/auth_guard.dart';
import '../screens/wishlist_screen.dart';
import '../services/wishlist_service.dart';
import '../website/website_widgets.dart';

import 'availability_screen.dart';
import 'ask_seller_screen.dart';
import 'product_gallery_screen.dart';
import 'product_documents_screen.dart';
import 'save_product_screen.dart';
import 'share_product_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';

import '../product_catalogue/specifications_screen.dart';
import '../product_catalogue/ratings_screen.dart';
import '../product_catalogue/reviews_screen.dart';
import '../product_catalogue/seller_information_screen.dart';
import '../product_catalogue/compare_products_screen.dart';
import '../product_catalogue/warranty_details_screen.dart';
import '../product_catalogue/shipping_details_screen.dart';
import '../product_catalogue/request_quotation_screen.dart';
// import '../product_catalogue/similar_equipment_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final dynamic equipmentId;
  final String productName;
  final String category;
  final String location;
  final String price;
  final String image;
  final String shortName;

  final List<String> galleryImages;
  final Map<String, dynamic> product;

  const ProductDetailsScreen({
    super.key,
    this.equipmentId,
    required this.productName,
    required this.category,
    required this.location,
    required this.price,
    required this.image,
    required this.shortName,
    this.galleryImages = const [],
    this.product = const {},
  });

  @override
  State<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState
    extends State<ProductDetailsScreen> {
  int selectedImageIndex = 0;

  bool isWishlisted = false;
  bool isCompared = false;

  late List<String> images;

  @override
  void initState() {
    super.initState();

    images = [];

    if (widget.image.trim().isNotEmpty) {
      images.add(widget.image);
    }

    for (final imagePath in widget.galleryImages) {
      if (imagePath.trim().isNotEmpty &&
          !images.contains(imagePath)) {
        images.add(imagePath);
      }
    }

    if (images.isEmpty) {
      images.add('assets/images/mri_machine.png');
    }

    if (widget.equipmentId != null) {
      isWishlisted = WishlistService.isWishlisted(widget.equipmentId);
    }
  }

  Widget _renderImage(String path, {BoxFit fit = BoxFit.contain, double? width, double? height}) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: fit,
        width: width,
        height: height,
        errorBuilder: (context, error, stackTrace) => const Center(
          child: Icon(Icons.medical_services_outlined, color: websiteTeal, size: 40),
        ),
      );
    }
    return Image.asset(
      path,
      fit: fit,
      width: width,
      height: height,
      errorBuilder: (context, error, stackTrace) => const Center(
        child: Icon(Icons.medical_services_outlined, color: websiteTeal, size: 40),
      ),
    );
  }

  // ============================================================
  // WISHLIST
  // ============================================================

  void _toggleWishlist() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: _doToggleWishlist,
      title: 'Wishlist',
      message: 'Please sign in or register to save equipment to your wishlist.',
    )) return;
  }

  void _doToggleWishlist() async {
    setState(() {
      isWishlisted = !isWishlisted;
    });

    if (widget.equipmentId != null) {
      await WishlistService.toggleWishlist(widget.equipmentId);
    }

    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (isWishlisted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Product added to wishlist.',
            style: TextStyle(
              fontSize: 11,
            ),
          ),
          backgroundColor: websiteNavy,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
          action: SnackBarAction(
            label: 'VIEW',
            textColor: Colors.white,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WishlistScreen()),
              );
            },
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Product removed from wishlist.',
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
  }

  void _openSaveProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SaveProductScreen(),
      ),
    );
  }

  // ============================================================
  // COMPARE
  // ============================================================

  void _toggleCompare() {
    setState(() {
      isCompared = !isCompared;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (isCompared) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Product added to compare.',
            style: TextStyle(
              fontSize: 11,
            ),
          ),
          backgroundColor: websiteNavy,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 1),
          action: SnackBarAction(
            label: 'VIEW',
            textColor: Colors.white,
            onPressed: _openCompare,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Product removed from compare.',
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
  }

  void _openCompare() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CompareProductsScreen(),
      ),
    );
  }

  // ============================================================
  // SHARE
  // ============================================================

  void _shareProduct() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShareProductScreen(),
      ),
    );
  }

  // ============================================================
  // AVAILABILITY
  // ============================================================

  void _openAvailability() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AvailabilityScreen(
          productName: widget.productName,
          category: widget.category,
          price: widget.price,
          image: widget.image,
          location: widget.location,
        ),
      ),
    );
  }

  // ============================================================
  // ASK SELLER
  // ============================================================

  void _askSeller() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AskSellerScreen(
              equipmentId: widget.equipmentId ?? 1,
              productName: widget.productName,
              category: widget.category,
              price: widget.price,
              image: widget.image,
              location: widget.location,
            ),
          ),
        );
      },
      title: 'Contact Seller',
      message: 'Please log in or register to send an inquiry or message to the seller.',
    )) return;
  }

  // ============================================================
  // PRODUCT GALLERY
  // ============================================================

  void _openProductGallery() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductGalleryScreen(
          productName: widget.productName,
          images: images,
        ),
      ),
    );
  }

  // ============================================================
  // SPECIFICATIONS
  // ============================================================

  void _openProductSpecifications() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => SpecificationsScreen(
        productName: widget.productName,
        image: widget.image,
        imageIndex: 0,
      ),
    ),
  );
}


  // ============================================================
  // DOCUMENTS
  // ============================================================

  void _openProductDocuments() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductDocumentsScreen(),
      ),
    );
  }

  // ============================================================
  // RATINGS
  // ============================================================

  void _openRatings() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const RatingsScreen(),
      ),
    );
  }

  // ============================================================
  // REVIEWS
  // ============================================================

  void _openReviews() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ReviewsScreen(),
      ),
    );
  }

  // ============================================================
  // SELLER INFORMATION
  // ============================================================

  void _openSellerInformation() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SellerInformationScreen(),
      ),
    );
  }

  // ============================================================
  // COMPARE FROM INFORMATION
  // ============================================================

  void _openCompareFromInformation() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CompareProductsScreen(),
      ),
    );
  }

  // ============================================================
  // WARRANTY
  // ============================================================

  void _openWarrantyDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const WarrantyDetailsScreen(),
      ),
    );
  }

  // ============================================================
  // SHIPPING
  // ============================================================

  void _openShippingDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShippingDetailsScreen(),
      ),
    );
  }

  // ============================================================
  // REQUEST QUOTATION
  // ============================================================

  void _openRequestQuotation() {
    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => RequestQuotationScreen(
              equipmentId: widget.equipmentId ?? 1,
              productName: widget.productName,
              price: widget.price,
              image: widget.image,
            ),
          ),
        );
      },
      title: 'Request Quotation',
      message: 'Please log in or register to request a price quotation for this equipment.',
    )) return;
  }

  // ============================================================
  // SIMILAR EQUIPMENT
  // ============================================================

  // void _openSimilarEquipment() {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(
  //       builder: (_) => const SimilarEquipmentScreen(),
  //     ),
  //   );
  // }

  // ============================================================
  // REPORT LISTING
  // ============================================================

  // void _reportListing() {
  //   showModalBottomSheet(
  //     context: context,
  //     backgroundColor: Colors.white,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(
  //         top: Radius.circular(16),
  //       ),
  //     ),
  //     builder: (context) {
  //       return SafeArea(
  //         child: Padding(
  //           padding: const EdgeInsets.fromLTRB(
  //             18,
  //             12,
  //             18,
  //             20,
  //           ),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment:
  //                 CrossAxisAlignment.start,
  //             children: [
  //               Center(
  //                 child: Container(
  //                   width: 40,
  //                   height: 4,
  //                   decoration: BoxDecoration(
  //                     color: websiteBorder,
  //                     borderRadius:
  //                         BorderRadius.circular(10),
  //                   ),
  //                 ),
  //               ),
  //
  //               const SizedBox(height: 18),
  //
  //               const Text(
  //                 'Report Listing',
  //                 style: TextStyle(
  //                   fontSize: 15,
  //                   fontWeight: FontWeight.w700,
  //                   color: websiteNavy,
  //                 ),
  //               ),
  //
  //               const SizedBox(height: 5),
  //
  //               const Text(
  //                 'Why are you reporting this listing?',
  //                 style: TextStyle(
  //                   fontSize: 9,
  //                   color: websiteTextGrey,
  //                 ),
  //               ),
  //
  //               const SizedBox(height: 14),
  //
  //               _reportReason(
  //                 context,
  //                 'Incorrect information',
  //               ),
  //
  //               _reportReason(
  //                 context,
  //                 'Misleading or fake listing',
  //               ),
  //
  //               _reportReason(
  //                 context,
  //                 'Wrong price or product details',
  //               ),
  //
  //               _reportReason(
  //                 context,
  //                 'Duplicate listing',
  //               ),
  //
  //               _reportReason(
  //                 context,
  //                 'Other issue',
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );
  // }

  // Widget _reportReason(
  //   BuildContext context,
  //   String reason,
  // ) {
  //   return InkWell(
  //     onTap: () {
  //       Navigator.pop(context);
  //
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           content: Text(
  //             'Report submitted: $reason',
  //             style: const TextStyle(
  //               fontSize: 11,
  //             ),
  //           ),
  //           backgroundColor: websiteNavy,
  //           behavior: SnackBarBehavior.floating,
  //         ),
  //       );
  //     },
  //     child: Container(
  //       width: double.infinity,
  //       padding: const EdgeInsets.symmetric(
  //         vertical: 10,
  //         horizontal: 4,
  //       ),
  //       child: Row(
  //         children: [
  //           const Icon(
  //             Icons.radio_button_unchecked,
  //             size: 16,
  //             color: websiteTextGrey,
  //           ),
  //
  //           const SizedBox(width: 9),
  //
  //           Expanded(
  //             child: Text(
  //               reason,
  //               style: const TextStyle(
  //                 fontSize: 9,
  //                 color: websiteNavy,
  //               ),
  //             ),
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // WEBSITE HEADER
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
                    builder: (context) =>
                        const SideMenuScreen(),
                  ),
                );
              },
              onWishlist: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WishlistScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const NotificationsScreen(),
                  ),
                );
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
                    // BACK + TITLE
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
                          const Expanded(
                            child: Text(
                              'Product Details',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    FontWeight.w700,
                                color: websiteNavy,
                              ),
                            ),
                          ),
                        ],
                        ),
                      ),
                    ),

                    // ==================================================
                    // GALLERY
                    // ==================================================

                    _buildGallery(),

                    const SizedBox(height: 12),

                    // ==================================================
                    // PRODUCT INFORMATION
                    // ==================================================

                    Padding(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          // ==================================================
                          // SHORT PRODUCT NAME
                          // ==================================================

                          Text(
                            widget.shortName.isEmpty
                                ? 'Siemens MAGNETOM Skyra 3T'
                                : widget.shortName,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w600,
                              color: websiteTeal,
                            ),
                          ),

                          const SizedBox(height: 6),

                          // ==================================================
                          // FULL PRODUCT NAME
                          // ==================================================

                          Text(
                            widget.productName.isEmpty
                                ? 'Siemens MAGNETOM Skyra 3T MRI Machine'
                                : widget.productName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight:
                                  FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),

                          const SizedBox(height: 7),

                          // ==================================================
                          // PRICE + GST
                          // ==================================================

                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: widget.price.isEmpty
                                      ? '₹ 1,25,00,000'
                                      : widget.price,
                                  style:
                                      const TextStyle(
                                    fontSize: 17,
                                    fontWeight:
                                        FontWeight.w800,
                                    color: websiteNavy,
                                  ),
                                ),
                                const TextSpan(
                                  text:
                                      ' (Excluding GST)',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight:
                                        FontWeight.w400,
                                    color:
                                        websiteTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 4),

                          // ==================================================
                          // NEGOTIABLE
                          // ==================================================

                          const Text(
                            'Negotiable',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight:
                                  FontWeight.w600,
                              color: websiteTeal,
                            ),
                          ),

                          const SizedBox(height: 7),

                          // ==================================================
                          // CONDITION / AGE / LOCATION
                          // ==================================================

                          Wrap(
                            spacing: 10,
                            runSpacing: 4,
                            children: [
                              _ProductInfoItem(
                                icon: Icons.circle,
                                text: 'Used',
                              ),
                              _ProductInfoItem(
                                icon: Icons.circle,
                                text: '3 Years Old',
                              ),
                              _ProductInfoItem(
                                icon:
                                    Icons.location_on_outlined,
                                text: widget.location.isEmpty
                                    ? 'Mumbai, Maharashtra'
                                    : widget.location,
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          // ==================================================
                          // LISTED DATE + ID
                          // ==================================================

                          const Text(
                            'Listed on 10 May 2024   |   ID: #DRS12345',
                            style: TextStyle(
                              fontSize: 10,
                              color: websiteTextGrey,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // ==================================================
                          // WISHLIST / COMPARE / SHARE
                          // ==================================================

                          Row(
                            children: [
                              Expanded(
                                child:
                                    _ProductActionButton(
                                  icon: isWishlisted
                                      ? Icons.favorite
                                      : Icons
                                          .favorite_border,
                                  label: isWishlisted
                                      ? 'Wishlisted'
                                      : 'Wishlist',
                                  active:
                                      isWishlisted,
                                  onTap:
                                      _toggleWishlist,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child:
                                    _ProductActionButton(
                                  icon: isCompared
                                      ? Icons
                                          .check_circle
                                      : Icons
                                          .compare_arrows,
                                  label: isCompared
                                      ? 'Compared'
                                      : 'Compare',
                                  active: isCompared,
                                  onTap:
                                      _toggleCompare,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child:
                                    _ProductActionButton(
                                  icon: Icons
                                      .share_outlined,
                                  label: 'Share',
                                  onTap:
                                      _shareProduct,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          // ==================================================
                          // MEDEQUIP SOLUTIONS - COMMENTED
                          // ==================================================

                          // _sellerCard(),

                          // const SizedBox(height: 12),

                          // ==================================================
                          // PRODUCT DETAILS - COMMENTED
                          // ==================================================

                          // _detailsCard(),

                          // const SizedBox(height: 12),

                          // ==================================================
                          // DESCRIPTION - COMMENTED
                          // ==================================================

                          // _descriptionCard(),

                          // const SizedBox(height: 12),

                          // ==================================================
                          // RATINGS + REVIEWS - COMMENTED
                          // ==================================================

                          // _ratingsReviewsCard(),

                          // const SizedBox(height: 12),

                          // ==================================================
                          // MORE INFORMATION - COMMENTED
                          // ==================================================

                          // _productInformationNavigation(),

                          // const SizedBox(height: 12),

                          // ==================================================
                          // REQUEST QUOTATION - COMMENTED
                          // ==================================================

                          // _requestQuotationCard(),

                          // const SizedBox(height: 10),

                          // ==================================================
                          // SIMILAR EQUIPMENT
                          // ==================================================

                          // _similarEquipmentCard(),

                          // const SizedBox(height: 10),

                          // ==================================================
                          // REPORT LISTING
                          // ==================================================

                          // _reportListingCard(),

                          // const SizedBox(height: 14),

                          // ==================================================
                          // CALL SELLER + REQUEST QUOTATION
                          // ==================================================

                         Row(
  children: [
    Expanded(
      child: SizedBox(
        height: 38,
        child: ElevatedButton(
          onPressed: _askSeller,
          style: ElevatedButton.styleFrom(
            backgroundColor: websiteNavy,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'Call Seller',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ),

    const SizedBox(width: 7),

    Expanded(
      child: SizedBox(
        height: 38,
        child: ElevatedButton(
          onPressed: _openRequestQuotation,
          style: ElevatedButton.styleFrom(
            backgroundColor: websiteNavy,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'Request Quotation',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    ),
  ],
),


                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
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
  // GALLERY
  // ============================================================

  Widget _buildGallery() {
    return Column(
      children: [
        GestureDetector(
          onTap: _openProductGallery,
          child: Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            width: double.infinity,
            height: 220,
            decoration: BoxDecoration(
              color: websiteLightGrey,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: websiteBorder,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Stack(
                children: [
                  // ==================================================
                  // MAIN PRODUCT IMAGE
                  // ==================================================

                  Positioned.fill(
                    child: _renderImage(
                      images[selectedImageIndex],
                      fit: BoxFit.contain,
                    ),
                  ),

                  // ==================================================
                  // TOP LEFT TABS
                  // ==================================================

                  Positioned(
                    left: 8,
                    top: 8,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: websiteTeal,
                            borderRadius:
                                BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Featured',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: websiteTeal,
                            borderRadius:
                                BorderRadius.circular(4),
                          ),
                          child: const Text(
                            'Verified Listing',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ==================================================
                  // IMAGE COUNT - BOTTOM RIGHT
                  // ==================================================

                  Positioned(
                    right: 8,
                    bottom: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius:
                            BorderRadius.circular(5),
                      ),
                      child: Text(
                        '${selectedImageIndex + 1}/${images.length}',
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 8),

        SizedBox(
          height: 62,
          child: ListView.separated(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            scrollDirection: Axis.horizontal,
            itemCount: images.length,
            separatorBuilder: (_, _) =>
                const SizedBox(width: 7),
            itemBuilder: (context, index) {
              final bool selected =
                  selectedImageIndex == index;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedImageIndex = index;
                  });
                },
                child: AnimatedContainer(
                  duration:
                      const Duration(
                    milliseconds: 180,
                  ),
                  width: 62,
                  height: 62,
                  padding:
                      const EdgeInsets.all(2),
                  decoration:
                      BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(
                      7,
                    ),
                    border: Border.all(
                      color: selected
                          ? websiteTeal
                          : websiteBorder,
                      width:
                          selected ? 2 : 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.circular(
                      5,
                    ),
                    child: _renderImage(
                      images[index],
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============================================================
  // MEDEQUIP SOLUTIONS - COMMENTED
  // ============================================================

  /*
  Widget _sellerCard() {
    return InkWell(
      onTap: _openSellerInformation,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: websiteLightGrey,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.storefront,
                size: 19,
                color: websiteTeal,
              ),
            ),

            const SizedBox(width: 9),

            const Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'MedEquip Solutions',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  SizedBox(height: 3),

                  Text(
                    'Verified Seller',
                    style: TextStyle(
                      fontSize: 8,
                      color: websiteTeal,
                      fontWeight:
                          FontWeight.w600,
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
    );
  }
  */

  // ============================================================
  // PRODUCT DETAILS - COMMENTED
  // ============================================================

  /*
  Widget _detailsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Product Details',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          _detailRow(
            'Product',
            widget.shortName.isEmpty
                ? 'Siemens MAGNETOM Skyra 3T'
                : widget.shortName,
          ),

          _detailRow(
            'Category',
            widget.category,
          ),

          _detailRow(
            'Condition',
            'Used',
          ),

          _detailRow(
            'Age',
            '3 Years Old',
          ),

          _detailRow(
            'Location',
            widget.location.isEmpty
                ? 'Mumbai, Maharashtra'
                : widget.location,
          ),

          _detailRow(
            'Availability',
            'In Stock',
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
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
  */

  // ============================================================
  // DESCRIPTION - COMMENTED
  // ============================================================

  /*
  Widget _descriptionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Description',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          SizedBox(height: 6),

          Text(
            'Siemens MAGNETOM Skyra 3T MRI Machine in good working condition. Suitable for hospitals, diagnostic centres and medical imaging facilities. Contact the seller for complete technical specifications, installation requirements and inspection details.',
            style: TextStyle(
              fontSize: 8,
              height: 1.5,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }
  */

  // ============================================================
  // RATINGS + REVIEWS - COMMENTED
  // ============================================================

  /*
  Widget _ratingsReviewsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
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
          const Text(
            'Ratings & Reviews',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 9),

          Row(
            children: [
              const Text(
                '4.8',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                      FontWeight.w800,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(width: 8),

              Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Row(
                    children:
                        List.generate(
                      5,
                      (index) =>
                          const Icon(
                        Icons.star,
                        size: 13,
                        color:
                            Colors.amber,
                      ),
                    ),
                  ),

                  const SizedBox(height: 2),

                  const Text(
                    '24 Ratings • 12 Reviews',
                    style: TextStyle(
                      fontSize: 7.5,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 9),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _openRatings,
                  style:
                      OutlinedButton.styleFrom(
                    minimumSize:
                        const Size(0, 32),
                    side:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(6),
                    ),
                  ),
                  child: const Text(
                    'View Ratings',
                    style: TextStyle(
                      fontSize: 8,
                      color:
                          websiteNavy,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 7),

              Expanded(
                child: OutlinedButton(
                  onPressed: _openReviews,
                  style:
                      OutlinedButton.styleFrom(
                    minimumSize:
                        const Size(0, 32),
                    side:
                        const BorderSide(
                      color:
                          websiteBorder,
                    ),
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius
                              .circular(6),
                    ),
                  ),
                  child: const Text(
                    'View Reviews',
                    style: TextStyle(
                      fontSize: 8,
                      color:
                          websiteNavy,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  */

  // ============================================================
  // MORE INFORMATION - COMMENTED
  // ============================================================

  /*
  Widget _productInformationNavigation() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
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
          const Text(
            'More Information',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 8),

          _informationTile(
            icon:
                Icons.photo_library_outlined,
            title: 'Product Gallery',
            subtitle:
                'View product images',
            onTap:
                _openProductGallery,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon: Icons.settings_outlined,
            title:
                'Product Specifications',
            subtitle:
                'View technical specifications',
            onTap:
                _openProductSpecifications,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon:
                Icons.description_outlined,
            title: 'Product Documents',
            subtitle:
                'View product documents',
            onTap:
                _openProductDocuments,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon:
                Icons.storefront_outlined,
            title:
                'Seller Information',
            subtitle:
                'View seller profile and details',
            onTap:
                _openSellerInformation,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon:
                Icons.verified_user_outlined,
            title: 'Warranty Details',
            subtitle:
                'View warranty and coverage',
            onTap:
                _openWarrantyDetails,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon:
                Icons.local_shipping_outlined,
            title: 'Shipping Details',
            subtitle:
                'View shipping and delivery details',
            onTap:
                _openShippingDetails,
          ),

          const SizedBox(height: 7),

          _informationTile(
            icon:
                Icons.compare_arrows,
            title: 'Compare Equipment',
            subtitle:
                'Compare this equipment with others',
            onTap:
                _openCompareFromInformation,
          ),
        ],
      ),
    );
  }

  Widget _informationTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius:
          BorderRadius.circular(7),
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: websiteLightGrey,
          borderRadius:
              BorderRadius.circular(7),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: websiteTeal,
            ),

            const SizedBox(width: 9),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitle,
                    style:
                        const TextStyle(
                      fontSize: 7.5,
                      color:
                          websiteTextGrey,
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
    );
  }
  */

  // ============================================================
  // REQUEST QUOTATION - COMMENTED
  // ============================================================

  /*
  Widget _requestQuotationCard() {
    return InkWell(
      onTap: _openRequestQuotation,
      borderRadius:
          BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: websiteLightTeal,
          borderRadius:
              BorderRadius.circular(8),
          border: Border.all(
            color:
                websiteTeal.withOpacity(
              0.35,
            ),
          ),
        ),
        child: const Row(
          children: [
            Icon(
              Icons.request_quote_outlined,
              size: 19,
              color: websiteTeal,
            ),

            SizedBox(width: 9),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Request Quotation',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  SizedBox(height: 2),

                  Text(
                    'Request a quotation from the seller',
                    style: TextStyle(
                      fontSize: 7.5,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.chevron_right,
              size: 18,
              color: websiteTeal,
            ),
          ],
        ),
      ),
    );
  }
  */

  // ============================================================
  // SIMILAR EQUIPMENT
  // ============================================================

  // Widget _similarEquipmentCard() {
  //   return InkWell(
  //     onTap: _openSimilarEquipment,
  //     borderRadius:
  //         BorderRadius.circular(8),
  //     child: Container(
  //       width: double.infinity,
  //       padding:
  //           const EdgeInsets.symmetric(
  //         horizontal: 10,
  //         vertical: 11,
  //       ),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius:
  //             BorderRadius.circular(8),
  //         border: Border.all(
  //           color: websiteBorder,
  //         ),
  //       ),
  //       child: const Row(
  //         children: [
  //           Icon(
  //             Icons.medical_services_outlined,
  //             size: 19,
  //             color: websiteTeal,
  //           ),
  //
  //           SizedBox(width: 9),
  //
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment:
  //                   CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   'Similar Equipment',
  //                   style: TextStyle(
  //                     fontSize: 9,
  //                     fontWeight:
  //                         FontWeight.w700,
  //                     color: websiteNavy,
  //                   ),
  //                 ),
  //
  //                 SizedBox(height: 2),
  //
  //                 Text(
  //                   'Explore similar medical equipment',
  //                   style: TextStyle(
  //                     fontSize: 7.5,
  //                     color:
  //                         websiteTextGrey,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //
  //           Icon(
  //             Icons.chevron_right,
  //             size: 18,
  //             color: websiteTextGrey,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }

  // ============================================================
  // REPORT LISTING CARD
  // ============================================================

  // Widget _reportListingCard() {
  //   return InkWell(
  //     onTap: _reportListing,
  //     borderRadius:
  //         BorderRadius.circular(8),
  //     child: Container(
  //       width: double.infinity,
  //       padding:
  //           const EdgeInsets.symmetric(
  //         horizontal: 10,
  //         vertical: 10,
  //       ),
  //       decoration: BoxDecoration(
  //         color: Colors.white,
  //         borderRadius:
  //             BorderRadius.circular(8),
  //         border: Border.all(
  //           color: websiteBorder,
  //         ),
  //       ),
  //       child: const Row(
  //         children: [
  //           Icon(
  //             Icons.flag_outlined,
  //             size: 18,
  //             color: Colors.redAccent,
  //           ),
  //
  //           SizedBox(width: 9),
  //
  //           Expanded(
  //             child: Column(
  //               crossAxisAlignment:
  //                   CrossAxisAlignment.start,
  //               children: [
  //                 Text(
  //                   'Report Listing',
  //                   style: TextStyle(
  //                     fontSize: 9,
  //                     fontWeight:
  //                         FontWeight.w700,
  //                     color: websiteNavy,
  //                   ),
  //                 ),
  //
  //                 SizedBox(height: 2),
  //
  //                 Text(
  //                   'Report an issue with this listing',
  //                   style: TextStyle(
  //                     fontSize: 7.5,
  //                     color:
  //                         websiteTextGrey,
  //                   ),
  //                 ),
  //               ],
  //             ),
  //           ),
  //
  //           Icon(
  //             Icons.chevron_right,
  //             size: 18,
  //             color: websiteTextGrey,
  //           ),
  //         ],
  //       ),
  //     ),
  //   );
  // }
}

// ================================================================
// PRODUCT INFO ITEM
// ================================================================

class _ProductInfoItem
    extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ProductInfoItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize:
          MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 6,
          color: websiteTextGrey,
        ),

        const SizedBox(width: 3),

        Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            color: websiteTextGrey,
          ),
        ),
      ],
    );
  }
}

// ================================================================
// PRODUCT ACTION BUTTON
// ================================================================

class _ProductActionButton
    extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  const _ProductActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius:
          BorderRadius.circular(6),
      child: Container(
        height: 34,
        decoration: BoxDecoration(
          color: active
              ? websiteLightTeal
              : Colors.white,
          borderRadius:
              BorderRadius.circular(6),
          border: Border.all(
            color: active
                ? websiteTeal
                : websiteBorder,
          ),
        ),
        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 14,
              color: active
                  ? websiteTeal
                  : websiteTextGrey,
            ),

            const SizedBox(width: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 7.5,
                fontWeight:
                    FontWeight.w600,
                color: active
                    ? websiteTeal
                    : websiteNavy,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
