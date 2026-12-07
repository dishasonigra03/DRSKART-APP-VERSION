// import 'package:drskart/buyer_dashboard/notifications_screen.dart';
// import 'package:drskart/orders_payments/shopping_cart_screen.dart';
// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import '../website/side_menu_screen.dart';


// class CategoryListingScreen extends StatefulWidget {
//   final String categoryName;

//   const CategoryListingScreen({
//     super.key,
//     this.categoryName = 'Imaging Equipment',
//   });

//   @override
//   State<CategoryListingScreen> createState() =>
//       _CategoryListingScreenState();
// }

// class _CategoryListingScreenState
//     extends State<CategoryListingScreen> {
//   final TextEditingController _searchController =
//       TextEditingController();

//   String _searchQuery = '';
//   String _selectedSort = 'Relevance';

//   final List<_SearchProductData> allProducts = const [
//     _SearchProductData(
//       image: 'assets/images/mri_machine.png',
//       title: 'Siemens MAGNETOM Skyra 3T MRI Machine',
//       category: 'MRI Machine',
//       location: 'Mumbai, Maharashtra',
//       price: '₹ 1,25,00,000',
//       shortName: 'MRI',
//       condition: 'Used',
//       age: '3 Years Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/somatom_CT_Scanner.png',
//       title: 'Siemens SOMATOM CT Scanner',
//       category: 'CT Scanner',
//       location: 'Pune, Maharashtra',
//       price: '₹ 85,00,000',
//       shortName: 'CT',
//       condition: 'Used',
//       age: '2 Years Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/xray_machine.png',
//       title: 'Philips Digital X-Ray Machine',
//       category: 'X-Ray Machine',
//       location: 'Delhi, India',
//       price: '₹ 32,50,000',
//       shortName: 'X-Ray',
//       condition: 'Refurbished',
//       age: '1 Year Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/ultrasound.png',
//       title: 'GE Voluson E10 Ultrasound System',
//       category: 'Ultrasound',
//       location: 'Bengaluru, Karnataka',
//       price: '₹ 28,00,000',
//       shortName: 'Ultrasound',
//       condition: 'Used',
//       age: '2 Years Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/ECG_Cardiograph.png',
//       title: 'Philips PageWriter TC70 ECG Machine',
//       category: 'ECG Machine',
//       location: 'Hyderabad, Telangana',
//       price: '₹ 3,75,000',
//       shortName: 'ECG',
//       condition: 'Refurbished',
//       age: '1 Year Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/patient_monitor.png',
//       title: 'Philips IntelliVue Patient Monitor',
//       category: 'Patient Monitor',
//       location: 'Chennai, Tamil Nadu',
//       price: '₹ 4,50,000',
//       shortName: 'Monitor',
//       condition: 'Used',
//       age: '2 Years Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/anesthesia_ventilator.png',
//       title: 'Dräger Anaesthesia Workstation',
//       category: 'Anaesthesia Machine',
//       location: 'Ahmedabad, Gujarat',
//       price: '₹ 12,50,000',
//       shortName: 'Anaesthesia',
//       condition: 'Used',
//       age: '3 Years Old',
//     ),
//     _SearchProductData(
//       image: 'assets/images/philips_cath_lab.png',
//       title: 'Philips Azurion Cath Lab System',
//       category: 'Cath Lab',
//       location: 'Mumbai, Maharashtra',
//       price: '₹ 2,50,00,000',
//       shortName: 'Cath Lab',
//       condition: 'Used',
//       age: '4 Years Old',
//     ),
//   ];

//   @override
//   void dispose() {
//     _searchController.dispose();
//     super.dispose();
//   }

//   // ------------------------------------------------------------
//   // SEARCH + SORT
//   // ------------------------------------------------------------

//   List<_SearchProductData> get filteredProducts {
//     final query = _searchQuery.trim().toLowerCase();

//     final products = allProducts.where((product) {
//       if (query.isEmpty) {
//         return true;
//       }

//       return product.title.toLowerCase().contains(query) ||
//           product.category.toLowerCase().contains(query) ||
//           product.location.toLowerCase().contains(query);
//     }).toList();

//     if (_selectedSort == 'Price: Low to High') {
//       products.sort(
//         (a, b) => _priceValue(a.price).compareTo(
//           _priceValue(b.price),
//         ),
//       );
//     } else if (_selectedSort == 'Price: High to Low') {
//       products.sort(
//         (a, b) => _priceValue(b.price).compareTo(
//           _priceValue(a.price),
//         ),
//       );
//     }

//     return products;
//   }

//   double _priceValue(String price) {
//     final cleaned = price
//         .replaceAll('₹', '')
//         .replaceAll(',', '')
//         .trim();

//     return double.tryParse(cleaned) ?? 0;
//   }

//   void _onSearchChanged(String value) {
//     setState(() {
//       _searchQuery = value;
//     });
//   }

//   void _clearSearch() {
//     _searchController.clear();

//     setState(() {
//       _searchQuery = '';
//     });
//   }

//   // ------------------------------------------------------------
//   // HAMBURGER NAVIGATION
//   // ------------------------------------------------------------

//   void _openSideMenu() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const SideMenuScreen(),
//       ),
//     );
//   }

//   // ------------------------------------------------------------
//   // CART NAVIGATION
//   // ------------------------------------------------------------

//   void _openCart() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const ShoppingCartScreen(),
//       ),
//     );
//   }

//   // ------------------------------------------------------------
//   // NOTIFICATION NAVIGATION
//   // ------------------------------------------------------------

//   void _openNotifications() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const NotificationsScreen(),
//       ),
//     );
//   }

//   // ------------------------------------------------------------
//   // FILTER
//   // ------------------------------------------------------------

//   void _showFilterBottomSheet() {
//     showModalBottomSheet<void>(
//       context: context,
//       backgroundColor: Colors.white,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(18),
//         ),
//       ),
//       builder: (sheetContext) {
//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(
//               14,
//               14,
//               14,
//               20,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     const Expanded(
//                       child: Text(
//                         'Filter Products',
//                         style: TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w700,
//                           color: websiteNavy,
//                         ),
//                       ),
//                     ),
//                     IconButton(
//                       visualDensity: VisualDensity.compact,
//                       onPressed: () {
//                         Navigator.pop(sheetContext);
//                       },
//                       icon: const Icon(
//                         Icons.close,
//                         size: 19,
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 10),

//                 const Text(
//                   'Condition',
//                   style: TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 7),

//                 Wrap(
//                   spacing: 6,
//                   runSpacing: 6,
//                   children: [
//                     _FilterChip(
//                       label: 'New',
//                       onTap: () {},
//                     ),
//                     _FilterChip(
//                       label: 'Used',
//                       onTap: () {},
//                     ),
//                     _FilterChip(
//                       label: 'Refurbished',
//                       onTap: () {},
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 15),

//                 const Text(
//                   'Location',
//                   style: TextStyle(
//                     fontSize: 10,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 7),

//                 Container(
//                   width: double.infinity,
//                   height: 40,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 12,
//                   ),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     border: Border.all(
//                       color: websiteBorder,
//                     ),
//                     borderRadius: BorderRadius.circular(7),
//                   ),
//                   child: const Row(
//                     children: [
//                       Icon(
//                         Icons.location_on_outlined,
//                         size: 16,
//                         color: websiteTeal,
//                       ),
//                       SizedBox(width: 7),
//                       Expanded(
//                         child: Text(
//                           'All Locations',
//                           style: TextStyle(
//                             color: websiteNavy,
//                             fontSize: 9,
//                           ),
//                         ),
//                       ),
//                       Icon(
//                         Icons.keyboard_arrow_down,
//                         size: 17,
//                         color: websiteTextGrey,
//                       ),
//                     ],
//                   ),
//                 ),

//                 const SizedBox(height: 18),

//                 SizedBox(
//                   width: double.infinity,
//                   height: 40,
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.pop(sheetContext);
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: websiteTeal,
//                       foregroundColor: Colors.white,
//                       elevation: 0,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(7),
//                       ),
//                     ),
//                     child: const Text(
//                       'Apply Filters',
//                       style: TextStyle(
//                         fontSize: 10,
//                         fontWeight: FontWeight.w600,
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

//   // ------------------------------------------------------------
//   // SORT
//   // ------------------------------------------------------------

//   void _showSortBottomSheet() {
//     showModalBottomSheet<void>(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(18),
//         ),
//       ),
//       builder: (sheetContext) {
//         final options = [
//           'Relevance',
//           'Newest',
//           'Price: Low to High',
//           'Price: High to Low',
//         ];

//         return SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.fromLTRB(
//               14,
//               14,
//               14,
//               20,
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'Sort By',
//                   style: TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w700,
//                     color: websiteNavy,
//                   ),
//                 ),

//                 const SizedBox(height: 8),

//                 ...options.map(
//                   (option) {
//                     final selected =
//                         _selectedSort == option;

//                     return InkWell(
//                       onTap: () {
//                         setState(() {
//                           _selectedSort = option;
//                         });

//                         Navigator.pop(sheetContext);
//                       },
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(
//                           vertical: 9,
//                         ),
//                         child: Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 option,
//                                 style: TextStyle(
//                                   fontSize: 10,
//                                   fontWeight: selected
//                                       ? FontWeight.w700
//                                       : FontWeight.w500,
//                                   color: websiteNavy,
//                                 ),
//                               ),
//                             ),
//                             if (selected)
//                               const Icon(
//                                 Icons.check_circle,
//                                 size: 18,
//                                 color: websiteTeal,
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // ------------------------------------------------------------
//   // BUILD
//   // ------------------------------------------------------------

//   @override
//   Widget build(BuildContext context) {
//     final products = filteredProducts;

//     return Scaffold(
//       backgroundColor: websiteLightGrey,

//       // ----------------------------------------------------------
//       // WEBSITE HEADER
//       // ----------------------------------------------------------

//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(84),
//         child: SafeArea(
//           top: true,
//           bottom: false,
//           child: SizedBox(
//             height: 60,
//             child: WebsiteHeader(
//               onMenu: _openSideMenu,

//               onCart: _openCart,

//               onNotification: _openNotifications,
//             ),
//           ),
//         ),
//       ),

//       // ----------------------------------------------------------
//       // BODY
//       // ----------------------------------------------------------

//       body: SafeArea(
//         top: false,
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.fromLTRB(
//                   11,
//                   9,
//                   11,
//                   14,
//                 ),
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     // _buildBreadcrumb(),

//                     // const SizedBox(height: 8),

//                     // TITLE + LISTING COUNT
//                     Row(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.center,
//                       children: [
//                         IconButton(
//                           onPressed: () => Navigator.pop(context),
//                           padding: EdgeInsets.zero,
//                           constraints: const BoxConstraints(),
//                           icon: const Icon(
//                             Icons.arrow_back_ios_new,
//                             size: 16,
//                             color: websiteNavy,
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: Text(
//                             widget.categoryName,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 11,
//                               fontWeight: FontWeight.w700,
//                               color: websiteNavy,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 6),
//                         Text(
//                           '${products.length} Listings',
//                           style: const TextStyle(
//                             fontSize: 8,
//                             fontWeight: FontWeight.w600,
//                             color: websiteTextGrey,
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 9),

//                     _buildSearchBar(),

//                     const SizedBox(height: 8),

//                     _buildFilterSortRow(),

//                     const SizedBox(height: 10),

//                     if (products.isEmpty)
//                       _buildEmptyState()
//                     else
//                       _buildProducts(products),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),

//       // ----------------------------------------------------------
//       // WEBSITE BOTTOM NAVIGATION
//       // ----------------------------------------------------------

//       bottomNavigationBar:
//           const WebsiteBottomNavigation(
//         selectedIndex: 1,
//       ),
//     );
//   }

//   // ------------------------------------------------------------
//   // BREADCRUMB
//   // ------------------------------------------------------------

//   Widget _buildBreadcrumb() {
//     return Row(
//       children: [
//         GestureDetector(
//           onTap: () {
//             Navigator.pushNamedAndRemoveUntil(
//               context,
//               '/home',
//               (route) => false,
//             );
//           },
//           child: const Text(
//             'Home',
//             style: TextStyle(
//               fontSize: 9,
//               color: websiteTeal,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),

//         const Padding(
//           padding: EdgeInsets.symmetric(
//             horizontal: 5,
//           ),
//           child: Icon(
//             Icons.chevron_right,
//             size: 13,
//             color: websiteTextGrey,
//           ),
//         ),

//         Expanded(
//           child: Text(
//             widget.categoryName,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(
//               fontSize: 9,
//               color: websiteTextGrey,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ------------------------------------------------------------
//   // SEARCH BAR
//   // ------------------------------------------------------------

//   Widget _buildSearchBar() {
//     return Container(
//       height: 36,
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(7),
//         border: Border.all(
//           color: websiteBorder,
//         ),
//       ),
//       child: TextField(
//         controller: _searchController,
//         onChanged: _onSearchChanged,
//         textInputAction: TextInputAction.search,
//         style: const TextStyle(
//           fontSize: 9,
//           color: websiteNavy,
//         ),
//         decoration: InputDecoration(
//           border: InputBorder.none,
//           isDense: true,

//           contentPadding: const EdgeInsets.symmetric(
//             horizontal: 10,
//             vertical: 10,
//           ),

//           prefixIcon: const Icon(
//             Icons.search,
//             size: 17,
//             color: websiteTextGrey,
//           ),

//           prefixIconConstraints: const BoxConstraints(
//             minWidth: 34,
//             minHeight: 36,
//           ),

//           hintText: 'Search equipment...',

//           hintStyle: const TextStyle(
//             color: websiteTextGrey,
//             fontSize: 9,
//           ),

//           suffixIcon: _searchQuery.isEmpty
//               ? null
//               : IconButton(
//                   visualDensity: VisualDensity.compact,
//                   padding: EdgeInsets.zero,
//                   onPressed: _clearSearch,
//                   icon: const Icon(
//                     Icons.close,
//                     size: 16,
//                     color: websiteTextGrey,
//                   ),
//                 ),

//           suffixIconConstraints:
//               const BoxConstraints(
//             minWidth: 32,
//             minHeight: 36,
//           ),
//         ),
//       ),
//     );
//   }

//   // ------------------------------------------------------------
//   // FILTER + SORT
//   // ------------------------------------------------------------

//   Widget _buildFilterSortRow() {
//     return Row(
//       children: [
//         Expanded(
//           child: OutlinedButton.icon(
//             onPressed: _showFilterBottomSheet,
//             icon: const Icon(
//               Icons.tune,
//               size: 15,
//             ),
//             label: const Text(
//               'Filter',
//               style: TextStyle(
//                 fontSize: 9,
//               ),
//             ),
//             style: OutlinedButton.styleFrom(
//               foregroundColor: websiteNavy,
//               backgroundColor: Colors.white,
//               side: const BorderSide(
//                 color: websiteBorder,
//               ),
//               minimumSize: const Size(
//                 0,
//                 34,
//               ),
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 8,
//               ),
//               tapTargetSize:
//                   MaterialTapTargetSize.shrinkWrap,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(7),
//               ),
//             ),
//           ),
//         ),

//         const SizedBox(width: 7),

//         Expanded(
//           child: OutlinedButton.icon(
//             onPressed: _showSortBottomSheet,
//             icon: const Icon(
//               Icons.sort,
//               size: 15,
//             ),
//             label: Text(
//               _selectedSort,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                 fontSize: 9,
//               ),
//             ),
//             style: OutlinedButton.styleFrom(
//               foregroundColor: websiteNavy,
//               backgroundColor: Colors.white,
//               side: const BorderSide(
//                 color: websiteBorder,
//               ),
//               minimumSize: const Size(
//                 0,
//                 34,
//               ),
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 8,
//               ),
//               tapTargetSize:
//                   MaterialTapTargetSize.shrinkWrap,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(7),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ------------------------------------------------------------
//   // PRODUCTS
//   // ------------------------------------------------------------

//   Widget _buildProducts(
//     List<_SearchProductData> products,
//   ) {
//     return Column(
//       children: products.map(
//         (product) {
//           return Padding(
//             padding: const EdgeInsets.only(
//               bottom: 7,
//             ),
//             child: _ProductListingCard(
//               product: product,
//               onTap: () {
//                 Navigator.pushNamed(
//                   context,
//                   '/product-details',
//                   arguments: product,
//                 );
//               },
//             ),
//           );
//         },
//       ).toList(),
//     );
//   }

//   // ------------------------------------------------------------
//   // EMPTY STATE
//   // ------------------------------------------------------------

//   Widget _buildEmptyState() {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(
//         horizontal: 15,
//         vertical: 35,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(
//           color: websiteBorder,
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 48,
//             height: 48,
//             decoration: const BoxDecoration(
//               color: websiteLightTeal,
//               shape: BoxShape.circle,
//             ),
//             child: const Icon(
//               Icons.search_off,
//               size: 23,
//               color: websiteTeal,
//             ),
//           ),

//           const SizedBox(height: 10),

//           const Text(
//             'No equipment found',
//             style: TextStyle(
//               fontSize: 13,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 5),

//           const Text(
//             'Try searching with a different keyword.',
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 8,
//               color: websiteTextGrey,
//             ),
//           ),

//           const SizedBox(height: 12),

//           OutlinedButton(
//             onPressed: _clearSearch,
//             style: OutlinedButton.styleFrom(
//               foregroundColor: websiteTeal,
//               side: const BorderSide(
//                 color: websiteTeal,
//               ),
//               minimumSize: const Size(
//                 0,
//                 32,
//               ),
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 13,
//               ),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(7),
//               ),
//             ),
//             child: const Text(
//               'Clear Search',
//               style: TextStyle(
//                 fontSize: 9,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ================================================================
// // PRODUCT LISTING CARD
// // ================================================================

// class _ProductListingCard extends StatelessWidget {
//   final _SearchProductData product;
//   final VoidCallback onTap;

//   const _ProductListingCard({
//     required this.product,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.white,
//       borderRadius: BorderRadius.circular(9),
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(9),
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(9),
//             border: Border.all(
//               color: websiteBorder,
//             ),
//           ),
//           padding: const EdgeInsets.all(8),
//           child: Row(
//             crossAxisAlignment:
//                 CrossAxisAlignment.start,
//             children: [
//               _buildImage(),

//               const SizedBox(width: 8),

//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             product.title,
//                             maxLines: 2,
//                             overflow:
//                                 TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 10,
//                               height: 1.2,
//                               fontWeight:
//                                   FontWeight.w600,
//                               color: websiteNavy,
//                             ),
//                           ),
//                         ),

//                         const SizedBox(width: 3),

//                         const Icon(
//                           Icons.favorite_border,
//                           size: 17,
//                           color: websiteTextGrey,
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 4),

//                     Text(
//                       product.category,
//                       maxLines: 1,
//                       overflow:
//                           TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontSize: 8,
//                         fontWeight: FontWeight.w600,
//                         color: websiteTeal,
//                       ),
//                     ),

//                     const SizedBox(height: 5),

//                     Wrap(
//                       spacing: 7,
//                       runSpacing: 3,
//                       children: [
//                         _InfoItem(
//                           icon: Icons.circle,
//                           text: product.condition,
//                         ),
//                         _InfoItem(
//                           icon: Icons.access_time,
//                           text: product.age,
//                         ),
//                         _InfoItem(
//                           icon:
//                               Icons.location_on_outlined,
//                           text: product.location,
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 6),

//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             product.price,
//                             maxLines: 1,
//                             overflow:
//                                 TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 11,
//                               fontWeight:
//                                   FontWeight.w700,
//                               color: websiteNavy,
//                             ),
//                           ),
//                         ),

//                         const Icon(
//                           Icons.arrow_forward_ios,
//                           size: 11,
//                           color: websiteTeal,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildImage() {
//     return Container(
//       width: 72,
//       height: 82,
//       decoration: BoxDecoration(
//         color: websiteLightGrey,
//         borderRadius: BorderRadius.circular(7),
//         border: Border.all(
//           color: websiteBorder,
//         ),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Image.asset(
//         product.image,
//         fit: BoxFit.contain,
//         errorBuilder: (
//           context,
//           error,
//           stackTrace,
//         ) {
//           return const Center(
//             child: Icon(
//               Icons.medical_services_outlined,
//               size: 28,
//               color: websiteTextGrey,
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ================================================================
// // INFO ITEM
// // ================================================================

// class _InfoItem extends StatelessWidget {
//   final IconData icon;
//   final String text;

//   const _InfoItem({
//     required this.icon,
//     required this.text,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(
//           icon,
//           size: 10,
//           color: websiteTextGrey,
//         ),

//         const SizedBox(width: 3),

//         Text(
//           text,
//           maxLines: 1,
//           overflow: TextOverflow.ellipsis,
//           style: const TextStyle(
//             fontSize: 7,
//             color: websiteTextGrey,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

// // ================================================================
// // FILTER CHIP
// // ================================================================

// class _FilterChip extends StatelessWidget {
//   final String label;
//   final VoidCallback onTap;

//   const _FilterChip({
//     required this.label,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       borderRadius: BorderRadius.circular(15),
//       child: Container(
//         padding: const EdgeInsets.symmetric(
//           horizontal: 11,
//           vertical: 7,
//         ),
//         decoration: BoxDecoration(
//           color: websiteLightTeal,
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(
//             color: websiteTeal.withValues(alpha: 0.25),
//           ),
//         ),
//         child: Text(
//           label,
//           style: const TextStyle(
//             color: websiteNavy,
//             fontSize: 8,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ================================================================
// // PRODUCT DATA
// // ================================================================

// class _SearchProductData {
//   final String image;
//   final String title;
//   final String category;
//   final String location;
//   final String price;
//   final String shortName;
//   final String condition;
//   final String age;

//   const _SearchProductData({
//     required this.image,
//     required this.title,
//     required this.category,
//     required this.location,
//     required this.price,
//     required this.shortName,
//     required this.condition,
//     required this.age,
//   });
// }


import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../services/equipment_service.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import 'product_details_screen.dart';

class CategoryListingScreen extends StatefulWidget {
  final String categoryName;

  const CategoryListingScreen({
    super.key,
    this.categoryName = 'Imaging Equipment',
  });

  @override
  State<CategoryListingScreen> createState() =>
      _CategoryListingScreenState();
}

class _CategoryListingScreenState
    extends State<CategoryListingScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _searchQuery = '';
  String _selectedSort = 'Relevance';

  final Set<String> _selectedConditions = <String>{};
  String? _selectedLocation;

  final Set<String> _favouriteProducts = <String>{};

  @override
  void initState() {
    super.initState();
    _loadCategoryEquipment();
  }

  bool _isLoading = true;

  Future<void> _loadCategoryEquipment() async {
    setState(() => _isLoading = true);
    try {
      final res = await EquipmentService.listEquipment(
        category: widget.categoryName,
      );
      if (mounted) {
        setState(() {
          _isLoading = false;
          allProducts = res.equipment.map((eq) {
            return _SearchProductData(
              id: eq.id,
              image: eq.primaryImageUrl,
              title: eq.title,
              category: eq.category,
              location: '${eq.city}${eq.state != null ? ', ${eq.state}' : ''}',
              price: eq.formattedPrice,
              shortName: eq.brand.isNotEmpty ? '${eq.brand} ${eq.model}' : eq.title,
              condition: eq.condition,
              age: eq.manufacturingYear != null
                  ? '${DateTime.now().year - eq.manufacturingYear!} Years Old'
                  : 'Pre-owned',
            );
          }).toList();
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  List<_SearchProductData> allProducts = [];

  static const List<String> _conditionOptions = [
    'New',
    'Used',
    'Refurbished',
  ];

  List<String> get _availableLocations {
    final locations = allProducts
        .map((product) => product.location)
        .toSet()
        .toList();

    locations.sort();
    return locations;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // WISHLIST / FAVOURITES
  // ------------------------------------------------------------

  bool _isFavourite(_SearchProductData product) {
    return _favouriteProducts.contains(product.title);
  }

  void _toggleFavourite(_SearchProductData product) {
    final wasFavourite =
        _favouriteProducts.contains(product.title);

    setState(() {
      if (wasFavourite) {
        _favouriteProducts.remove(product.title);
      } else {
        _favouriteProducts.add(product.title);
      }
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            wasFavourite
                ? 'Removed from favourites'
                : 'Added to favourites',
          ),
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ------------------------------------------------------------
  // SEARCH, FILTER AND SORT
  // ------------------------------------------------------------

  List<_SearchProductData> get filteredProducts {
    final query = _searchQuery.trim().toLowerCase();

    final products = allProducts.where((product) {
      final matchesSearch = query.isEmpty ||
          product.title.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query) ||
          product.location.toLowerCase().contains(query) ||
          product.condition.toLowerCase().contains(query) ||
          product.age.toLowerCase().contains(query) ||
          product.shortName.toLowerCase().contains(query) ||
          product.price.toLowerCase().contains(query);

      final matchesCondition =
          _selectedConditions.isEmpty ||
              _selectedConditions.contains(product.condition);

      final matchesLocation = _selectedLocation == null ||
          product.location == _selectedLocation;

      return matchesSearch &&
          matchesCondition &&
          matchesLocation;
    }).toList();

    switch (_selectedSort) {
      case 'Price: Low to High':
        products.sort(
          (a, b) => _priceValue(a.price).compareTo(
            _priceValue(b.price),
          ),
        );
        break;

      case 'Price: High to Low':
        products.sort(
          (a, b) => _priceValue(b.price).compareTo(
            _priceValue(a.price),
          ),
        );
        break;

      case 'Newest':
        products.sort(
          (a, b) => _ageValue(a.age).compareTo(
            _ageValue(b.age),
          ),
        );
        break;

      case 'Relevance':
      default:
        break;
    }

    return products;
  }

  double _priceValue(String price) {
    final cleaned = price
        .replaceAll('₹', '')
        .replaceAll(',', '')
        .replaceAll(' ', '')
        .trim();

    return double.tryParse(cleaned) ?? 0;
  }

  int _ageValue(String age) {
    final match = RegExp(r'\d+').firstMatch(age);
    return int.tryParse(match?.group(0) ?? '') ?? 999999;
  }

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value;
    });
  }

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _searchQuery = '';
    });
  }


  // ------------------------------------------------------------
  // PRODUCT DETAILS NAVIGATION
  // ------------------------------------------------------------

  void _openProductDetails(_SearchProductData product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(
          equipmentId: product.id,
          productName: product.title,
          category: product.category,
          location: product.location,
          price: product.price,
          image: product.image,
          shortName: product.shortName,
          product: {},
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // HAMBURGER NAVIGATION
  // ------------------------------------------------------------

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // CART NAVIGATION
  // ------------------------------------------------------------

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // NOTIFICATION NAVIGATION
  // ------------------------------------------------------------

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // FILTER BOTTOM SHEET
  // ------------------------------------------------------------

  void _showFilterBottomSheet() {
    final Set<String> temporaryConditions =
        Set<String>.from(_selectedConditions);

    String? temporaryLocation = _selectedLocation;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  14,
                  14,
                  14,
                  20,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Filter Products',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            setSheetState(() {
                              temporaryConditions.clear();
                              temporaryLocation = null;
                            });
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: websiteTeal,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                            ),
                            minimumSize: const Size(0, 30),
                            tapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Reset',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          onPressed: () {
                            Navigator.pop(sheetContext);
                          },
                          icon: const Icon(
                            Icons.close,
                            size: 19,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Condition',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _conditionOptions.map((condition) {
                        final isSelected =
                            temporaryConditions.contains(condition);

                        return _FilterChip(
                          label: condition,
                          selected: isSelected,
                          onTap: () {
                            setSheetState(() {
                              if (isSelected) {
                                temporaryConditions.remove(condition);
                              } else {
                                temporaryConditions.add(condition);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Location',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Container(
                      width: double.infinity,
                      height: 40,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: websiteBorder,
                        ),
                        borderRadius: BorderRadius.circular(7),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 16,
                            color: websiteTeal,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String?>(
                                value: temporaryLocation,
                                isExpanded: true,
                                isDense: true,
                                icon: const Icon(
                                  Icons.keyboard_arrow_down,
                                  size: 17,
                                  color: websiteTextGrey,
                                ),
                                style: const TextStyle(
                                  color: websiteNavy,
                                  fontSize: 9,
                                ),
                                hint: const Text(
                                  'All Locations',
                                  style: TextStyle(
                                    color: websiteNavy,
                                    fontSize: 9,
                                  ),
                                ),
                                items: [
                                  const DropdownMenuItem<String?>(
                                    value: null,
                                    child: Text('All Locations'),
                                  ),
                                  ..._availableLocations.map(
                                    (location) {
                                      return DropdownMenuItem<String?>(
                                        value: location,
                                        child: Text(
                                          location,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                                onChanged: (value) {
                                  setSheetState(() {
                                    temporaryLocation = value;
                                  });
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 40,
                      child: ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _selectedConditions
                              ..clear()
                              ..addAll(temporaryConditions);

                            _selectedLocation = temporaryLocation;
                          });

                          Navigator.pop(sheetContext);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteTeal,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                        child: const Text(
                          'Apply Filters',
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
            );
          },
        );
      },
    );
  }

  // ------------------------------------------------------------
  // SORT
  // ------------------------------------------------------------

  void _showSortBottomSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        final options = [
          'Relevance',
          'Newest',
          'Price: Low to High',
          'Price: High to Low',
        ];

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              14,
              14,
              14,
              20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sort By',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 8),
                ...options.map((option) {
                  final selected = _selectedSort == option;

                  return InkWell(
                    onTap: () {
                      setState(() {
                        _selectedSort = option;
                      });

                      Navigator.pop(sheetContext);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 9,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              option,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: websiteNavy,
                              ),
                            ),
                          ),
                          if (selected)
                            const Icon(
                              Icons.check_circle,
                              size: 18,
                              color: websiteTeal,
                            ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  // ------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final products = filteredProducts;

    return Scaffold(
      backgroundColor: websiteLightGrey,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  11,
                  9,
                  11,
                  14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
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
                        Expanded(
                          child: Text(
                            widget.categoryName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${products.length} Listings',
                          style: const TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                            color: websiteTextGrey,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 9),
                    _buildSearchBar(),
                    const SizedBox(height: 8),
                    _buildFilterSortRow(),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 40),
                        child: Center(
                          child: CircularProgressIndicator(color: websiteTeal),
                        ),
                      )
                    else if (products.isEmpty)
                      _buildEmptyState()
                    else
                      _buildProducts(products),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }



  // ------------------------------------------------------------
  // SEARCH BAR
  // ------------------------------------------------------------

  Widget _buildSearchBar() {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        textInputAction: TextInputAction.search,
        style: const TextStyle(
          fontSize: 9,
          color: websiteNavy,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          isDense: true,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 10,
          ),
          prefixIcon: const Icon(
            Icons.search,
            size: 17,
            color: websiteTextGrey,
          ),
          prefixIconConstraints: const BoxConstraints(
            minWidth: 34,
            minHeight: 36,
          ),
          hintText: 'Search equipment...',
          hintStyle: const TextStyle(
            color: websiteTextGrey,
            fontSize: 9,
          ),
          suffixIcon: _searchQuery.isEmpty
              ? null
              : IconButton(
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  onPressed: _clearSearch,
                  icon: const Icon(
                    Icons.close,
                    size: 16,
                    color: websiteTextGrey,
                  ),
                ),
          suffixIconConstraints: const BoxConstraints(
            minWidth: 32,
            minHeight: 36,
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // FILTER + SORT
  // ------------------------------------------------------------

  Widget _buildFilterSortRow() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _showFilterBottomSheet,
            icon: const Icon(
              Icons.tune,
              size: 15,
            ),
            label: const Text(
              'Filter',
              style: TextStyle(
                fontSize: 9,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: websiteNavy,
              backgroundColor: Colors.white,
              side: const BorderSide(
                color: websiteBorder,
              ),
              minimumSize: const Size(0, 34),
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: _showSortBottomSheet,
            icon: const Icon(
              Icons.sort,
              size: 15,
            ),
            label: Text(
              _selectedSort,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9,
              ),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: websiteNavy,
              backgroundColor: Colors.white,
              side: const BorderSide(
                color: websiteBorder,
              ),
              minimumSize: const Size(0, 34),
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ------------------------------------------------------------
  // PRODUCTS
  // ------------------------------------------------------------

  Widget _buildProducts(List<_SearchProductData> products) {
    return Column(
      children: products.map((product) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 7),
          child: _ProductListingCard(
            product: product,
            isFavourite: _isFavourite(product),
            onFavouriteTap: () => _toggleFavourite(product),
            onTap: () => _openProductDetails(product),
          ),
        );
      }).toList(),
    );
  }

  // ------------------------------------------------------------
  // EMPTY STATE
  // ------------------------------------------------------------

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 35,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: websiteLightTeal,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off,
              size: 23,
              color: websiteTeal,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'No equipment found',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Try searching with a different keyword.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 8,
              color: websiteTextGrey,
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _clearSearch,
            style: OutlinedButton.styleFrom(
              foregroundColor: websiteTeal,
              side: const BorderSide(
                color: websiteTeal,
              ),
              minimumSize: const Size(0, 32),
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(7),
              ),
            ),
            child: const Text(
              'Clear Search',
              style: TextStyle(
                fontSize: 9,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// PRODUCT LISTING CARD
// ================================================================

class _ProductListingCard extends StatelessWidget {
  final _SearchProductData product;
  final VoidCallback onTap;
  final bool isFavourite;
  final VoidCallback onFavouriteTap;

  const _ProductListingCard({
    required this.product,
    required this.onTap,
    required this.isFavourite,
    required this.onFavouriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: websiteBorder,
            ),
          ),
          padding: const EdgeInsets.all(8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImage(),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 10,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        const SizedBox(width: 3),
                        GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: onFavouriteTap,
                          child: Padding(
                            padding: const EdgeInsets.all(1),
                            child: Icon(
                              isFavourite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 17,
                              color: isFavourite
                                  ? websiteTeal
                                  : websiteTextGrey,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      product.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w600,
                        color: websiteTeal,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 7,
                      runSpacing: 3,
                      children: [
                        _InfoItem(
                          icon: Icons.circle,
                          text: product.condition,
                        ),
                        _InfoItem(
                          icon: Icons.access_time,
                          text: product.age,
                        ),
                        _InfoItem(
                          icon: Icons.location_on_outlined,
                          text: product.location,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.price,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 11,
                          color: websiteTeal,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Container(
      width: 72,
      height: 82,
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        product.image,
        fit: BoxFit.contain,
        errorBuilder: (
          context,
          error,
          stackTrace,
        ) {
          return const Center(
            child: Icon(
              Icons.medical_services_outlined,
              size: 28,
              color: websiteTextGrey,
            ),
          );
        },
      ),
    );
  }
}

// ================================================================
// INFO ITEM
// ================================================================

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoItem({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 10,
          color: websiteTextGrey,
        ),
        const SizedBox(width: 3),
        Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 7,
            color: websiteTextGrey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ================================================================
// FILTER CHIP
// ================================================================

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: selected ? websiteTeal : websiteLightTeal,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: selected
                ? websiteTeal
                : websiteTeal.withValues(alpha: 0.25),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : websiteNavy,
            fontSize: 8,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ================================================================
// PRODUCT DATA
// ================================================================

class _SearchProductData {
  final dynamic id;
  final String image;
  final String title;
  final String category;
  final String location;
  final String price;
  final String shortName;
  final String condition;
  final String age;

  const _SearchProductData({
    this.id,
    required this.image,
    required this.title,
    required this.category,
    required this.location,
    required this.price,
    required this.shortName,
    required this.condition,
    required this.age,
  });
}
