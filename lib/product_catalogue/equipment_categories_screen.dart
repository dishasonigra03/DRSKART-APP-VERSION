// import 'package:flutter/material.dart';

// import '../website/website_widgets.dart';
// import 'category_listing_screen.dart';

// class EquipmentCategoriesScreen extends StatefulWidget {
//   const EquipmentCategoriesScreen({super.key});

//   @override
//   State<EquipmentCategoriesScreen> createState() =>
//       _EquipmentCategoriesScreenState();
// }

// class _EquipmentCategoriesScreenState
//     extends State<EquipmentCategoriesScreen> {
//   final TextEditingController _searchController =
//       TextEditingController();

//   final FocusNode _searchFocusNode = FocusNode();

//   // ==============================================================
//   // CATEGORY DATA
//   // ==============================================================

//   final List<_CategoryData> _allCategories = const [
//     _CategoryData(
//       label: 'MRI',
//       title: 'Imaging Equipment',
//       listings: '2,450+ Listings',
//     ),
//     _CategoryData(
//       label: 'Monitor',
//       title: 'Patient Monitoring',
//       listings: '1,890+ Listings',
//     ),
//     _CategoryData(
//       label: 'Surgical',
//       title: 'Surgical Equipment',
//       listings: '3,240+ Listings',
//     ),
//     _CategoryData(
//       label: 'Lab',
//       title: 'Lab Equipment',
//       listings: '7,120+ Listings',
//     ),
//     _CategoryData(
//       label: 'Furniture',
//       title: 'Hospital Furniture',
//       listings: '1,650+ Listings',
//     ),
//     _CategoryData(
//       label: 'Emergency',
//       title: 'Emergency Care',
//       listings: '1,450+ Listings',
//     ),
//     _CategoryData(
//       label: 'IT',
//       title: 'IT & Software',
//       listings: '980+ Listings',
//     ),
//     _CategoryData(
//       label: 'Sterile',
//       title: 'Sterilization',
//       listings: '760+ Listings',
//     ),
//   ];

//   late List<_CategoryData> _filteredCategories;

//   // ==============================================================
//   // INIT
//   // ==============================================================

//   @override
//   void initState() {
//     super.initState();

//     _filteredCategories =
//         List<_CategoryData>.from(_allCategories);
//   }

//   // ==============================================================
//   // DISPOSE
//   // ==============================================================

//   @override
//   void dispose() {
//     _searchController.dispose();
//     _searchFocusNode.dispose();

//     super.dispose();
//   }

//   // ==============================================================
//   // SEARCH
//   // ==============================================================

//   void _filterCategories(String value) {
//     final query = value.trim().toLowerCase();

//     final List<_CategoryData> results;

//     if (query.isEmpty) {
//       results = List<_CategoryData>.from(_allCategories);
//     } else {
//       results = _allCategories.where((category) {
//         return category.label
//                 .toLowerCase()
//                 .contains(query) ||
//             category.title
//                 .toLowerCase()
//                 .contains(query) ||
//             category.listings
//                 .toLowerCase()
//                 .contains(query);
//       }).toList();
//     }

//     if (mounted) {
//       setState(() {
//         _filteredCategories = results;
//       });
//     }
//   }

//   // ==============================================================
//   // CLEAR SEARCH
//   // ==============================================================

//   void _clearSearch() {
//     _searchController.clear();

//     _filterCategories('');

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         _searchFocusNode.requestFocus();
//       }
//     });
//   }

//   // ==============================================================
//   // OPEN CATEGORY
//   // ==============================================================

//   void _openCategory(_CategoryData category) {
//     FocusScope.of(context).unfocus();

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const CategoryListingScreen(),
//         settings: RouteSettings(
//           arguments: {
//             'categoryLabel': category.label,
//             'categoryTitle': category.title,
//             'categoryListings': category.listings,
//           },
//         ),
//       ),
//     );
//   }

//   // ==============================================================
//   // VIEW ALL
//   // ==============================================================

//   void _viewAllCategories() {
//     FocusScope.of(context).unfocus();

//     _searchController.clear();

//     setState(() {
//       _filteredCategories =
//           List<_CategoryData>.from(_allCategories);
//     });
//   }

//   // ==============================================================
//   // BUILD
//   // ==============================================================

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

//             const WebsiteHeader(),

//             // ========================================================
//             // MAIN CONTENT
//             // ========================================================

//             Expanded(
//               child: SingleChildScrollView(
//                 physics:
//                     const BouncingScrollPhysics(),

//                 padding: const EdgeInsets.fromLTRB(
//                   12,
//                   10,
//                   12,
//                   12,
//                 ),

//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.start,

//                   children: [
//                     // ==================================================
//                     // SEARCH BAR
//                     // ==================================================

//                     Container(
//                       width: double.infinity,
//                       height: 46,

//                       padding:
//                           const EdgeInsets.symmetric(
//                         horizontal: 12,
//                       ),

//                       decoration: BoxDecoration(
//                         color: const Color(
//                           0xFFF5F8FA,
//                         ),

//                         borderRadius:
//                             BorderRadius.circular(8),

//                         border: Border.all(
//                           color: const Color(
//                             0xFFD7E1E7,
//                           ),
//                           width: 1,
//                         ),
//                       ),

//                       child: Row(
//                         children: [
//                           // ==================================================
//                           // SEARCH ICON
//                           // ==================================================

//                           const Icon(
//                             Icons.search,
//                             size: 20,
//                             color: websiteTeal,
//                           ),

//                           const SizedBox(width: 9),

//                           // ==================================================
//                           // SEARCH FIELD
//                           // ==================================================

//                           Expanded(
//                             child: TextField(
//                               controller:
//                                   _searchController,

//                               focusNode:
//                                   _searchFocusNode,

//                               onChanged:
//                                   _filterCategories,

//                               textInputAction:
//                                   TextInputAction.search,

//                               style:
//                                   const TextStyle(
//                                 fontSize: 12,
//                                 color: websiteNavy,
//                                 fontWeight:
//                                     FontWeight.w500,
//                               ),

//                               decoration:
//                                   const InputDecoration(
//                                 hintText:
//                                     'Search equipment categories',

//                                 hintStyle:
//                                     TextStyle(
//                                   fontSize: 12,
//                                   color: Color(
//                                     0xFF71849A,
//                                   ),
//                                   fontWeight:
//                                       FontWeight.w400,
//                                 ),

//                                 border:
//                                     InputBorder.none,

//                                 enabledBorder:
//                                     InputBorder.none,

//                                 focusedBorder:
//                                     InputBorder.none,

//                                 isDense: true,

//                                 contentPadding:
//                                     EdgeInsets.zero,
//                               ),
//                             ),
//                           ),

//                           // ==================================================
//                           // CLEAR BUTTON
//                           // ==================================================

//                           ValueListenableBuilder<
//                               TextEditingValue>(
//                             valueListenable:
//                                 _searchController,

//                             builder: (
//                               context,
//                               value,
//                               child,
//                             ) {
//                               if (value.text.isEmpty) {
//                                 return const SizedBox
//                                     .shrink();
//                               }

//                               return GestureDetector(
//                                 onTap:
//                                     _clearSearch,

//                                 child: const Padding(
//                                   padding:
//                                       EdgeInsets.only(
//                                     left: 8,
//                                   ),

//                                   child: Icon(
//                                     Icons.close,
//                                     size: 18,
//                                     color: Color(
//                                       0xFF71849A,
//                                     ),
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 12),

//                     // ==================================================
//                     // SEARCH RESULT COUNT
//                     // ==================================================

//                     ValueListenableBuilder<
//                         TextEditingValue>(
//                       valueListenable:
//                           _searchController,

//                       builder: (
//                         context,
//                         value,
//                         child,
//                       ) {
//                         if (value.text.isEmpty) {
//                           return const SizedBox
//                               .shrink();
//                         }

//                         return Padding(
//                           padding:
//                               const EdgeInsets.only(
//                             left: 2,
//                             bottom: 8,
//                           ),

//                           child: Text(
//                             '${_filteredCategories.length} ${_filteredCategories.length == 1 ? 'category' : 'categories'} found',

//                             style: TextStyle(
//                               fontSize: 9,
//                               color:
//                                   websiteTextGrey,
//                               fontWeight:
//                                   FontWeight.w500,
//                             ),
//                           ),
//                         );
//                       },
//                     ),

//                     // ==================================================
//                     // CATEGORY GRID
//                     // ==================================================

//                     if (_filteredCategories.isEmpty)
//                       _EmptySearchResult(
//                         onClear: _clearSearch,
//                       )
//                     else
//                       GridView.builder(
//                         itemCount:
//                             _filteredCategories.length,

//                         shrinkWrap: true,

//                         physics:
//                             const NeverScrollableScrollPhysics(),

//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,

//                           crossAxisSpacing: 9,

//                           mainAxisSpacing: 9,

//                           childAspectRatio: 0.93,
//                         ),

//                         itemBuilder:
//                             (context, index) {
//                           final category =
//                               _filteredCategories[
//                                   index];

//                           return _CategoryCard(
//                             label:
//                                 category.label,

//                             title:
//                                 category.title,

//                             listings:
//                                 category.listings,

//                             onTap: () {
//                               _openCategory(
//                                 category,
//                               );
//                             },
//                           );
//                         },
//                       ),

//                     const SizedBox(height: 14),

//                     // ==================================================
//                     // VIEW ALL
//                     // ==================================================

//                     SizedBox(
//                       width: double.infinity,
//                       height: 42,

//                       child: OutlinedButton(
//                         onPressed:
//                             _viewAllCategories,

//                         style:
//                             OutlinedButton.styleFrom(
//                           side:
//                               const BorderSide(
//                             color: websiteTeal,
//                             width: 1,
//                           ),

//                           shape:
//                               RoundedRectangleBorder(
//                             borderRadius:
//                                 BorderRadius.circular(
//                               8,
//                             ),
//                           ),
//                         ),

//                         child: const Text(
//                           'View All Categories',

//                           style: TextStyle(
//                             color: websiteTeal,
//                             fontSize: 10,
//                             fontWeight:
//                                 FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 4),
//                   ],
//                 ),
//               ),
//             ),

//             // ========================================================
//             // EXISTING WEBSITE BOTTOM NAVIGATION
//             // ========================================================

//             const WebsiteBottomNavigation(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ==================================================================
// // CATEGORY DATA
// // ==================================================================

// class _CategoryData {
//   final String label;
//   final String title;
//   final String listings;

//   const _CategoryData({
//     required this.label,
//     required this.title,
//     required this.listings,
//   });
// }

// // ==================================================================
// // CATEGORY CARD
// // ==================================================================

// class _CategoryCard extends StatelessWidget {
//   final String label;
//   final String title;
//   final String listings;
//   final VoidCallback onTap;

//   const _CategoryCard({
//     required this.label,
//     required this.title,
//     required this.listings,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: Colors.white,

//       borderRadius:
//           BorderRadius.circular(10),

//       child: InkWell(
//         onTap: onTap,

//         borderRadius:
//             BorderRadius.circular(10),

//         child: Container(
//           width: double.infinity,

//           padding:
//               const EdgeInsets.symmetric(
//             horizontal: 8,
//             vertical: 10,
//           ),

//           decoration: BoxDecoration(
//             color: Colors.white,

//             border: Border.all(
//               color: websiteTextGrey
//                   .withOpacity(0.30),

//               width: 1,
//             ),

//             borderRadius:
//                 BorderRadius.circular(10),

//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black
//                     .withOpacity(0.025),

//                 blurRadius: 3,

//                 offset:
//                     const Offset(0, 1),
//               ),
//             ],
//           ),

//           child: Column(
//             mainAxisAlignment:
//                 MainAxisAlignment.center,

//             children: [
//               // ====================================================
//               // CATEGORY ICON BOX
//               // ====================================================

//               Container(
//                 width: 58,
//                 height: 48,

//                 decoration:
//                     BoxDecoration(
//                   color: websiteTeal
//                       .withOpacity(0.09),

//                   borderRadius:
//                       BorderRadius.circular(7),
//                 ),

//                 alignment:
//                     Alignment.center,

//                 child: Text(
//                   label,

//                   textAlign:
//                       TextAlign.center,

//                   maxLines: 2,

//                   overflow:
//                       TextOverflow.ellipsis,

//                   style: TextStyle(
//                     color: websiteTeal,

//                     fontSize:
//                         _labelFontSize(label),

//                     fontWeight:
//                         FontWeight.w700,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 9),

//               // ====================================================
//               // CATEGORY TITLE
//               // ====================================================

//               SizedBox(
//                 height: 27,

//                 child: Center(
//                   child: Text(
//                     title,

//                     textAlign:
//                         TextAlign.center,

//                     maxLines: 2,

//                     overflow:
//                         TextOverflow.ellipsis,

//                     style:
//                         const TextStyle(
//                       fontSize: 9.5,

//                       fontWeight:
//                           FontWeight.w700,

//                       color: websiteNavy,
//                     ),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 4),

//               // ====================================================
//               // LISTINGS
//               // ====================================================

//               Text(
//                 listings,

//                 textAlign:
//                     TextAlign.center,

//                 maxLines: 1,

//                 overflow:
//                     TextOverflow.ellipsis,

//                 style: TextStyle(
//                   fontSize: 8.5,

//                   fontWeight:
//                       FontWeight.w500,

//                   color:
//                       websiteTextGrey,
//                 ),
//               ),

//               const SizedBox(height: 5),

//               // ====================================================
//               // ARROW
//               // ====================================================

//               Icon(
//                 Icons.arrow_forward_ios,
//                 size: 8,

//                 color: websiteTeal,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   double _labelFontSize(
//     String label,
//   ) {
//     switch (label) {
//       case 'MRI':
//         return 19;

//       case 'Lab':
//         return 19;

//       case 'IT':
//         return 19;

//       case 'Monitor':
//         return 9;

//       case 'Surgical':
//         return 9;

//       case 'Furniture':
//         return 8;

//       case 'Emergency':
//         return 7;

//       case 'Sterile':
//         return 10;

//       default:
//         return 10;
//     }
//   }
// }

// // ==================================================================
// // EMPTY SEARCH RESULT
// // ==================================================================

// class _EmptySearchResult
//     extends StatelessWidget {
//   final VoidCallback onClear;

//   const _EmptySearchResult({
//     required this.onClear,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,

//       padding:
//           const EdgeInsets.symmetric(
//         vertical: 35,
//         horizontal: 20,
//       ),

//       decoration:
//           BoxDecoration(
//         border: Border.all(
//           color: websiteTextGrey
//               .withOpacity(0.25),
//         ),

//         borderRadius:
//             BorderRadius.circular(10),
//       ),

//       child: Column(
//         children: [
//           Icon(
//             Icons.search_off,
//             size: 38,
//             color: websiteTextGrey,
//           ),

//           const SizedBox(height: 10),

//           const Text(
//             'No categories found',

//             style: TextStyle(
//               fontSize: 12,
//               fontWeight:
//                   FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),

//           const SizedBox(height: 5),

//           Text(
//             'Try searching for another equipment category.',

//             textAlign:
//                 TextAlign.center,

//             style: TextStyle(
//               fontSize: 9,
//               color:
//                   websiteTextGrey,
//             ),
//           ),

//           const SizedBox(height: 14),

//           SizedBox(
//             height: 32,

//             child: OutlinedButton(
//               onPressed: onClear,

//               style:
//                   OutlinedButton.styleFrom(
//                 side:
//                     const BorderSide(
//                   color: websiteTeal,
//                 ),

//                 padding:
//                     const EdgeInsets.symmetric(
//                   horizontal: 18,
//                 ),

//                 shape:
//                     RoundedRectangleBorder(
//                   borderRadius:
//                       BorderRadius.circular(
//                     7,
//                   ),
//                 ),
//               ),

//               child: const Text(
//                 'Clear Search',

//                 style: TextStyle(
//                   fontSize: 9,
//                   color: websiteTeal,
//                   fontWeight:
//                       FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../widgets/drskart_widgets.dart';
import '../website/website_widgets.dart';
import 'category_listing_screen.dart';
import '../website/side_menu_screen.dart';

// CHANGE THESE IMPORT PATHS IF YOUR FILE LOCATIONS ARE DIFFERENT.


class EquipmentCategoriesScreen extends StatefulWidget {
  const EquipmentCategoriesScreen({super.key});

  @override
  State<EquipmentCategoriesScreen> createState() =>
      _EquipmentCategoriesScreenState();
}

class _EquipmentCategoriesScreenState
    extends State<EquipmentCategoriesScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  final FocusNode _searchFocusNode = FocusNode();

  // ==============================================================
  // CATEGORY DATA
  // ==============================================================

  final List<_CategoryData> _allCategories = const [
    _CategoryData(
      label: 'MRI',
      title: 'Imaging Equipment',
      listings: '2,450+ Listings',
    ),
    _CategoryData(
      label: 'Monitor',
      title: 'Patient Monitoring',
      listings: '1,890+ Listings',
    ),
    _CategoryData(
      label: 'Surgical',
      title: 'Surgical Equipment',
      listings: '3,240+ Listings',
    ),
    _CategoryData(
      label: 'Lab',
      title: 'Lab Equipment',
      listings: '7,120+ Listings',
    ),
    _CategoryData(
      label: 'Furniture',
      title: 'Hospital Furniture',
      listings: '1,650+ Listings',
    ),
    _CategoryData(
      label: 'Emergency',
      title: 'Emergency Care',
      listings: '1,450+ Listings',
    ),
    _CategoryData(
      label: 'IT',
      title: 'IT & Software',
      listings: '980+ Listings',
    ),
    _CategoryData(
      label: 'Sterile',
      title: 'Sterilization',
      listings: '760+ Listings',
    ),
  ];

  late List<_CategoryData> _filteredCategories;

  // ==============================================================
  // INIT
  // ==============================================================

  @override
  void initState() {
    super.initState();

    _filteredCategories =
        List<_CategoryData>.from(_allCategories);
  }

  // ==============================================================
  // DISPOSE
  // ==============================================================

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();

    super.dispose();
  }

  // ==============================================================
  // SEARCH
  // ==============================================================

  void _filterCategories(String value) {
    final query = value.trim().toLowerCase();

    final List<_CategoryData> results;

    if (query.isEmpty) {
      results = List<_CategoryData>.from(_allCategories);
    } else {
      results = _allCategories.where((category) {
        return category.label
                .toLowerCase()
                .contains(query) ||
            category.title
                .toLowerCase()
                .contains(query) ||
            category.listings
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    if (mounted) {
      setState(() {
        _filteredCategories = results;
      });
    }
  }

  // ==============================================================
  // CLEAR SEARCH
  // ==============================================================

  void _clearSearch() {
    _searchController.clear();

    _filterCategories('');

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _searchFocusNode.requestFocus();
      }
    });
  }

  // ==============================================================
  // OPEN CATEGORY
  // ==============================================================

  void _openCategory(_CategoryData category) {
    FocusScope.of(context).unfocus();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CategoryListingScreen(),
        settings: RouteSettings(
          arguments: {
            'categoryLabel': category.label,
            'categoryTitle': category.title,
            'categoryListings': category.listings,
          },
        ),
      ),
    );
  }

  // ==============================================================
  // VIEW ALL
  // ==============================================================

  void _viewAllCategories() {
    FocusScope.of(context).unfocus();

    _searchController.clear();

    setState(() {
      _filteredCategories =
          List<_CategoryData>.from(_allCategories);
    });
  }

  // ==============================================================
  // OPEN SIDE MENU
  // ==============================================================

  void _openSideMenu() {
    FocusScope.of(context).unfocus();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ==============================================================
  // OPEN CART
  // ==============================================================

  void _openCart() {
    FocusScope.of(context).unfocus();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ==============================================================
  // OPEN NOTIFICATIONS
  // ==============================================================

  void _openNotifications() {
    FocusScope.of(context).unfocus();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ==============================================================
  // BUILD
  // ==============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            // ========================================================
            // EXISTING WEBSITE HEADER
            // ========================================================

            _topBar(),

            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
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
                    'Equipment Categories',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            // ========================================================
            // MAIN CONTENT
            // ========================================================

            Expanded(
              child: SingleChildScrollView(
                physics:
                    const BouncingScrollPhysics(),

                padding: const EdgeInsets.fromLTRB(
                  12,
                  10,
                  12,
                  12,
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [
                    // ==================================================
                    // SEARCH BAR
                    // ==================================================

                    Container(
                      width: double.infinity,
                      height: 46,

                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFF5F8FA,
                        ),

                        borderRadius:
                            BorderRadius.circular(8),

                        border: Border.all(
                          color: const Color(
                            0xFFD7E1E7,
                          ),
                          width: 1,
                        ),
                      ),

                      child: Row(
                        children: [
                          // ==================================================
                          // SEARCH ICON
                          // ==================================================

                          const Icon(
                            Icons.search,
                            size: 20,
                            color: websiteTeal,
                          ),

                          const SizedBox(width: 9),

                          // ==================================================
                          // SEARCH FIELD
                          // ==================================================

                          Expanded(
                            child: TextField(
                              controller:
                                  _searchController,

                              focusNode:
                                  _searchFocusNode,

                              onChanged:
                                  _filterCategories,

                              textInputAction:
                                  TextInputAction.search,

                              style:
                                  const TextStyle(
                                fontSize: 12,
                                color: websiteNavy,
                                fontWeight:
                                    FontWeight.w500,
                              ),

                              decoration:
                                  const InputDecoration(
                                hintText:
                                    'Search equipment categories',

                                hintStyle:
                                    TextStyle(
                                  fontSize: 12,
                                  color: Color(
                                    0xFF71849A,
                                  ),
                                  fontWeight:
                                      FontWeight.w400,
                                ),

                                border:
                                    InputBorder.none,

                                enabledBorder:
                                    InputBorder.none,

                                focusedBorder:
                                    InputBorder.none,

                                isDense: true,

                                contentPadding:
                                    EdgeInsets.zero,
                              ),
                            ),
                          ),

                          // ==================================================
                          // CLEAR BUTTON
                          // ==================================================

                          ValueListenableBuilder<
                              TextEditingValue>(
                            valueListenable:
                                _searchController,

                            builder: (
                              context,
                              value,
                              child,
                            ) {
                              if (value.text.isEmpty) {
                                return const SizedBox
                                    .shrink();
                              }

                              return GestureDetector(
                                onTap:
                                    _clearSearch,

                                child: const Padding(
                                  padding:
                                      EdgeInsets.only(
                                    left: 8,
                                  ),

                                  child: Icon(
                                    Icons.close,
                                    size: 18,
                                    color: Color(
                                      0xFF71849A,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ==================================================
                    // SEARCH RESULT COUNT
                    // ==================================================

                    ValueListenableBuilder<
                        TextEditingValue>(
                      valueListenable:
                          _searchController,

                      builder: (
                        context,
                        value,
                        child,
                      ) {
                        if (value.text.isEmpty) {
                          return const SizedBox
                              .shrink();
                        }

                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            left: 2,
                            bottom: 8,
                          ),

                          child: Text(
                            '${_filteredCategories.length} ${_filteredCategories.length == 1 ? 'category' : 'categories'} found',

                            style: TextStyle(
                              fontSize: 9,
                              color:
                                  websiteTextGrey,
                              fontWeight:
                                  FontWeight.w500,
                            ),
                          ),
                        );
                      },
                    ),

                    // ==================================================
                    // CATEGORY GRID
                    // ==================================================

                    if (_filteredCategories.isEmpty)
                      _EmptySearchResult(
                        onClear: _clearSearch,
                      )
                    else
                      GridView.builder(
                        itemCount:
                            _filteredCategories.length,

                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,

                          crossAxisSpacing: 9,

                          mainAxisSpacing: 9,

                          childAspectRatio: 0.93,
                        ),

                        itemBuilder:
                            (context, index) {
                          final category =
                              _filteredCategories[
                                  index];

                          return _CategoryCard(
                            label:
                                category.label,

                            title:
                                category.title,

                            listings:
                                category.listings,

                            onTap: () {
                              _openCategory(
                                category,
                              );
                            },
                          );
                        },
                      ),

                    const SizedBox(height: 14),

                    // ==================================================
                    // VIEW ALL
                    // ==================================================

                    SizedBox(
                      width: double.infinity,
                      height: 42,

                      child: OutlinedButton(
                        onPressed:
                            _viewAllCategories,

                        style:
                            OutlinedButton.styleFrom(
                          side:
                              const BorderSide(
                            color: websiteTeal,
                            width: 1,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(
                              8,
                            ),
                          ),
                        ),

                        child: const Text(
                          'View All Categories',

                          style: TextStyle(
                            color: websiteTeal,
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w600,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ),

            // ========================================================
            // EXISTING WEBSITE BOTTOM NAVIGATION
            // ========================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  // TOP BAR
  // ==============================================================

  Widget _topBar() {
    return Container(
      height: 47,
      color: Colors.white,
      padding:
          const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          // ==========================================================
          // HAMBURGER
          // ==========================================================

          GestureDetector(
            onTap: _openSideMenu,
            child: const Icon(
              Icons.menu,
              size: 21,
              color: websiteNavy,
            ),
          ),

          const SizedBox(width: 7),

          // ==========================================================
          // LOGO
          // ==========================================================

          SizedBox(
            width: 78,
            child: DrsKartLogo(
              width: 78,
            ),
          ),

          const Spacer(),

          // ==========================================================
          // CART
          // ==========================================================

          GestureDetector(
            onTap: _openCart,
            child: const Icon(
              Icons.shopping_cart_outlined,
              size: 19,
              color: websiteNavy,
            ),
          ),

          const SizedBox(width: 15),

          // ==========================================================
          // NOTIFICATIONS
          // ==========================================================

          GestureDetector(
            onTap: _openNotifications,
            child: const Icon(
              Icons.notifications_none,
              size: 20,
              color: websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================================================================
// CATEGORY DATA
// ==================================================================

class _CategoryData {
  final String label;
  final String title;
  final String listings;

  const _CategoryData({
    required this.label,
    required this.title,
    required this.listings,
  });
}

// ==================================================================
// CATEGORY CARD
// ==================================================================

class _CategoryCard extends StatelessWidget {
  final String label;
  final String title;
  final String listings;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.label,
    required this.title,
    required this.listings,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,

      borderRadius:
          BorderRadius.circular(10),

      child: InkWell(
        onTap: onTap,

        borderRadius:
            BorderRadius.circular(10),

        child: Container(
          width: double.infinity,

          padding:
              const EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 10,
          ),

          decoration: BoxDecoration(
            color: Colors.white,

            border: Border.all(
              color: websiteTextGrey
                  .withValues(alpha: 0.30),

              width: 1,
            ),

            borderRadius:
                BorderRadius.circular(10),

            boxShadow: [
              BoxShadow(
                color: Colors.black
                    .withValues(alpha: 0.025),

                blurRadius: 3,

                offset:
                    const Offset(0, 1),
              ),
            ],
          ),

          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [
              // ====================================================
              // CATEGORY ICON BOX
              // ====================================================

              Container(
                width: 58,
                height: 48,

                decoration:
                    BoxDecoration(
                  color: websiteTeal
                      .withValues(alpha: 0.09),

                  borderRadius:
                      BorderRadius.circular(7),
                ),

                alignment:
                    Alignment.center,

                child: Text(
                  label,

                  textAlign:
                      TextAlign.center,

                  maxLines: 2,

                  overflow:
                      TextOverflow.ellipsis,

                  style: TextStyle(
                    color: websiteTeal,

                    fontSize:
                        _labelFontSize(label),

                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
              ),

              const SizedBox(height: 9),

              // ====================================================
              // CATEGORY TITLE
              // ====================================================

              SizedBox(
                height: 27,

                child: Center(
                  child: Text(
                    title,

                    textAlign:
                        TextAlign.center,

                    maxLines: 2,

                    overflow:
                        TextOverflow.ellipsis,

                    style:
                        const TextStyle(
                      fontSize: 9.5,

                      fontWeight:
                          FontWeight.w700,

                      color: websiteNavy,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 4),

              // ====================================================
              // LISTINGS
              // ====================================================

              Text(
                listings,

                textAlign:
                    TextAlign.center,

                maxLines: 1,

                overflow:
                    TextOverflow.ellipsis,

                style: TextStyle(
                  fontSize: 8.5,

                  fontWeight:
                      FontWeight.w500,

                  color:
                      websiteTextGrey,
                ),
              ),

              const SizedBox(height: 5),

              // ====================================================
              // ARROW
              // ====================================================

              Icon(
                Icons.arrow_forward_ios,
                size: 8,

                color: websiteTeal,
              ),
            ],
          ),
        ),
      ),
    );
  }

  double _labelFontSize(
    String label,
  ) {
    switch (label) {
      case 'MRI':
        return 19;

      case 'Lab':
        return 19;

      case 'IT':
        return 19;

      case 'Monitor':
        return 9;

      case 'Surgical':
        return 9;

      case 'Furniture':
        return 8;

      case 'Emergency':
        return 7;

      case 'Sterile':
        return 10;

      default:
        return 10;
    }
  }
}

// ==================================================================
// EMPTY SEARCH RESULT
// ==================================================================

class _EmptySearchResult
    extends StatelessWidget {
  final VoidCallback onClear;

  const _EmptySearchResult({
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      padding:
          const EdgeInsets.symmetric(
        vertical: 35,
        horizontal: 20,
      ),

      decoration:
          BoxDecoration(
        border: Border.all(
          color: websiteTextGrey
              .withValues(alpha: 0.25),
        ),

        borderRadius:
            BorderRadius.circular(10),
      ),

      child: Column(
        children: [
          Icon(
            Icons.search_off,
            size: 38,
            color: websiteTextGrey,
          ),

          const SizedBox(height: 10),

          const Text(
            'No categories found',

            style: TextStyle(
              fontSize: 12,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            'Try searching for another equipment category.',

            textAlign:
                TextAlign.center,

            style: TextStyle(
              fontSize: 9,
              color:
                  websiteTextGrey,
            ),
          ),

          const SizedBox(height: 14),

          SizedBox(
            height: 32,

            child: OutlinedButton(
              onPressed: onClear,

              style:
                  OutlinedButton.styleFrom(
                side:
                    const BorderSide(
                  color: websiteTeal,
                ),

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 18,
                ),

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                    7,
                  ),
                ),
              ),

              child: const Text(
                'Clear Search',

                style: TextStyle(
                  fontSize: 9,
                  color: websiteTeal,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
