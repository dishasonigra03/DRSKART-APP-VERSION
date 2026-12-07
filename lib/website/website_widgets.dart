// import 'package:drskart/chat_negotiation/messages_screen.dart';
// import 'package:drskart/screens/login_screen.dart';
// import 'package:drskart/seller_portal/add_new_product_screen.dart';
// import 'package:drskart/website/categories_screen.dart';
// import 'package:drskart/website/home_screen.dart';
// import 'package:drskart/website/profile_screen.dart';
// import 'package:flutter/material.dart';


// // ------------------------------------------------------------
// // WEBSITE COLORS
// // ------------------------------------------------------------

// const Color websiteNavy = Color(0xFF12345B);
// const Color websiteBlue = Color(0xFF0869A5);
// const Color websiteTeal = Color(0xFF18B5B5);
// const Color websiteLightTeal = Color(0xFFEAF8F7);
// const Color websiteLightGrey = Color(0xFFF5F7F8);
// const Color websiteBorder = Color(0xFFE1E7EA);
// const Color websiteTextGrey = Color(0xFF71849A);

// // ------------------------------------------------------------
// // USER SESSION
// // ------------------------------------------------------------

// class UserSession {
//   static bool isLoggedIn = false;
// }

// // ------------------------------------------------------------
// // WEBSITE HEADER
// // ------------------------------------------------------------

// class WebsiteHeader extends StatelessWidget {
//   final VoidCallback? onMenu;
//   final VoidCallback? onCart;
//   final VoidCallback? onNotification;

//   const WebsiteHeader({
//     super.key,
//     this.onMenu,
//     this.onCart,
//     this.onNotification,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         border: Border(
//           bottom: BorderSide(
//             color: websiteBorder,
//             width: 1,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           // ========================================================
//           // HAMBURGER
//           // ========================================================

//           SizedBox(
//             width: 52,
//             height: 60,
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 onTap: onMenu,
//                 borderRadius: BorderRadius.circular(30),
//                 child: const Center(
//                   child: Icon(
//                     Icons.menu,
//                     color: Colors.black87,
//                     size: 22,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // ========================================================
//           // LOGO
//           // ========================================================

//           Image.asset(
//             'assets/images/drskart_logo.jpg',
//             width: 82,
//             fit: BoxFit.contain,
//             errorBuilder: (
//               context,
//               error,
//               stackTrace,
//             ) {
//               return const SizedBox(
//                 width: 82,
//                 child: Text(
//                   'DrsKart',
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: websiteNavy,
//                   ),
//                 ),
//               );
//             },
//           ),

//           const Spacer(),

//           // ========================================================
//           // CART
//           // ========================================================

//           SizedBox(
//             width: 48,
//             height: 60,
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 onTap: onCart,
//                 borderRadius: BorderRadius.circular(30),
//                 child: const Center(
//                   child: Icon(
//                     Icons.shopping_cart_outlined,
//                     size: 21,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // ========================================================
//           // NOTIFICATION
//           // ========================================================

//           SizedBox(
//             width: 48,
//             height: 60,
//             child: Material(
//               color: Colors.transparent,
//               child: InkWell(
//                 onTap: onNotification,
//                 borderRadius: BorderRadius.circular(30),
//                 child: const Center(
//                   child: Icon(
//                     Icons.notifications_none,
//                     size: 22,
//                     color: Colors.black87,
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

// // ------------------------------------------------------------
// // WEBSITE BOTTOM NAVIGATION
// // ------------------------------------------------------------

// // ------------------------------------------------------------
// // WEBSITE BOTTOM NAVIGATION
// // ------------------------------------------------------------

// // ------------------------------------------------------------
// // WEBSITE BOTTOM NAVIGATION
// // ------------------------------------------------------------

// class WebsiteBottomNavigation extends StatelessWidget {
//   final int selectedIndex;

//   const WebsiteBottomNavigation({
//     super.key,
//     this.selectedIndex = 0,
//   });

//   // ------------------------------------------------------------
//   // NAVIGATION
//   // ------------------------------------------------------------

//   void _navigate(
//     BuildContext context,
//     int index,
//   ) {
//     // ----------------------------------------------------------
//     // HOME - INDEX 0
//     // ----------------------------------------------------------

//     if (index == 0) {
//       if (selectedIndex == 0) {
//         return;
//       }

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const HomeScreen(),
//         ),
//       );
//     }

//     // ----------------------------------------------------------
//     // CATEGORY - INDEX 1
//     // ----------------------------------------------------------

//     else if (index == 1) {
//       if (selectedIndex == 1) {
//         return;
//       }

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const CategoriesScreen(),
//         ),
//       );
//     }

//     // ----------------------------------------------------------
//     // INDEX 2
//     // EMPTY SPACE FOR +
//     // ----------------------------------------------------------

//     else if (index == 2) {
//       return;
//     }

//     // ----------------------------------------------------------
//     // MESSAGES - INDEX 3
//     // ----------------------------------------------------------

//     else if (index == 3) {
//       if (selectedIndex == 3) {
//         return;
//       }

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (_) => const MessagesScreen(),
//         ),
//       );
//     }
//    else if (index == 4) {
//   if (selectedIndex == 4) {
//     return;
//   }

//   if (!UserSession.isLoggedIn) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const LoginScreen(),
//       ),
//     );
//     return;
//   }

//   Navigator.push(
//     context,
//     MaterialPageRoute(
//       builder: (_) => const ProfileScreen(),
//     ),
//   );
// }
//   }
//   //   // ----------------------------------------------------------
//   //   // PROFILE - INDEX 4
//   //   // ----------------------------------------------------------

//   //   else if (index == 4) {
//   //     if (selectedIndex == 4) {
//   //       return;
//   //     }

//   //     // --------------------------------------------------------
//   //     // NOT LOGGED IN
//   //     // First go to LoginScreen
//   //     // --------------------------------------------------------

//   //     if (!UserSession.isLoggedIn) {
//   //       Navigator.push(
//   //         context,
//   //         MaterialPageRoute(
//   //           builder: (_) => const LoginScreen(),
//   //         ),
//   //       );
//   //       return;
//   //     }

//   //     // --------------------------------------------------------
//   //     // LOGGED IN
//   //     // Always go directly to ProfileScreen
//   //     // --------------------------------------------------------

//   //     Navigator.pushReplacement(
//   //       context,
//   //       MaterialPageRoute(
//   //         builder: (_) => const ProfileScreen(),
//   //       ),
//   //     );
//   //   }
//   // }

//   // ------------------------------------------------------------
//   // ADD NEW PRODUCT
//   // ------------------------------------------------------------

//   void _openAddProduct(BuildContext context) {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => const AddNewProductScreen(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 70,
//       child: Stack(
//         clipBehavior: Clip.none,
//         children: [
//           // ------------------------------------------------------
//           // BOTTOM NAVIGATION
//           // ------------------------------------------------------

//           BottomNavigationBar(
//             currentIndex: selectedIndex,
//             type: BottomNavigationBarType.fixed,
//             backgroundColor: Colors.white,
//             selectedItemColor: websiteNavy,
//             unselectedItemColor: websiteTextGrey,
//             selectedFontSize: 9,
//             unselectedFontSize: 9,
//             iconSize: 20,
//             elevation: 5,
//             onTap: (index) {
//               _navigate(
//                 context,
//                 index,
//               );
//             },
//             items: const [
//               // ==================================================
//               // HOME - INDEX 0
//               // ==================================================

//               BottomNavigationBarItem(
//                 icon: Icon(
//                   Icons.home_outlined,
//                 ),
//                 activeIcon: Icon(
//                   Icons.home,
//                 ),
//                 label: 'Home',
//               ),

//               // ==================================================
//               // CATEGORY - INDEX 1
//               // ==================================================

//               BottomNavigationBarItem(
//                 icon: Icon(
//                   Icons.category_outlined,
//                 ),
//                 activeIcon: Icon(
//                   Icons.category,
//                 ),
//                 label: 'Category',
//               ),

//               // ==================================================
//               // EMPTY ITEM - INDEX 2
//               // Space for +
//               // ==================================================

//               BottomNavigationBarItem(
//                 icon: SizedBox(
//                   height: 20,
//                 ),
//                 label: '',
//               ),

//               // ==================================================
//               // MESSAGE - INDEX 3
//               // ==================================================

//               BottomNavigationBarItem(
//                 icon: Icon(
//                   Icons.chat_bubble_outline,
//                 ),
//                 activeIcon: Icon(
//                   Icons.chat_bubble,
//                 ),
//                 label: 'Message',
//               ),

//               // ==================================================
//               // PROFILE - INDEX 4
//               // ==================================================

//               BottomNavigationBarItem(
//                 icon: Icon(
//                   Icons.person_outline,
//                 ),
//                 activeIcon: Icon(
//                   Icons.person,
//                 ),
//                 label: 'Profile',
//               ),
//             ],
//           ),

//           // ------------------------------------------------------
//           // CIRCULAR + BUTTON
//           // ------------------------------------------------------

//           Positioned(
//             left: MediaQuery.of(context).size.width / 2 - 28,
//             top: -8,
//             child: GestureDetector(
//               onTap: () {
//                 _openAddProduct(context);
//               },
//               child: Container(
//                 width: 56,
//                 height: 56,
//                 decoration: BoxDecoration(
//                   color: websiteNavy,
//                   shape: BoxShape.circle,
//                   border: Border.all(
//                     color: Colors.white,
//                     width: 4,
//                   ),
//                   boxShadow: const [
//                     BoxShadow(
//                       color: Colors.black26,
//                       blurRadius: 6,
//                       offset: Offset(0, 2),
//                     ),
//                   ],
//                 ),
//                 child: const Center(
//                   child: Icon(
//                     Icons.add,
//                     color: Colors.white,
//                     size: 30,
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
// // ------------------------------------------------------------
// // WEBSITE SEARCH BAR
// // ------------------------------------------------------------

// class WebsiteSearchBar extends StatelessWidget {
//   final VoidCallback? onTap;
//   final String hint;

//   const WebsiteSearchBar({
//     super.key,
//     this.onTap,
//     this.hint =
//         'Search MRI machines, X-Ray, Ultrasound...',
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 43,
//         margin: const EdgeInsets.symmetric(
//           horizontal: 12,
//           vertical: 10,
//         ),
//         padding: const EdgeInsets.symmetric(
//           horizontal: 12,
//         ),
//         decoration: BoxDecoration(
//           color: websiteLightGrey,
//           borderRadius: BorderRadius.circular(22),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Row(
//           children: [
//             const Icon(
//               Icons.search,
//               size: 18,
//               color: websiteTextGrey,
//             ),
//             const SizedBox(width: 8),
//             Expanded(
//               child: Text(
//                 hint,
//                 style: const TextStyle(
//                   fontSize: 10,
//                   color: websiteTextGrey,
//                 ),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//             const Icon(
//               Icons.mic_none,
//               size: 17,
//               color: websiteTextGrey,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ------------------------------------------------------------
// // SECTION TITLE
// // ------------------------------------------------------------

// class WebsiteSectionTitle extends StatelessWidget {
//   final String title;
//   final VoidCallback? onViewAll;

//   const WebsiteSectionTitle({
//     super.key,
//     required this.title,
//     this.onViewAll,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(
//         horizontal: 12,
//         vertical: 8,
//       ),
//       child: Row(
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w700,
//               color: websiteNavy,
//             ),
//           ),
//           const Spacer(),
//           if (onViewAll != null)
//             GestureDetector(
//               onTap: onViewAll,
//               child: const Text(
//                 'View All',
//                 style: TextStyle(
//                   fontSize: 10,
//                   fontWeight: FontWeight.w600,
//                   color: websiteTeal,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// // ------------------------------------------------------------
// // PRODUCT IMAGE
// // ------------------------------------------------------------

// class ProductImage extends StatelessWidget {
//   final String image;
//   final double width;
//   final double height;

//   const ProductImage({
//     super.key,
//     required this.image,
//     this.width = 80,
//     this.height = 65,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width,
//       height: height,
//       decoration: BoxDecoration(
//         color: websiteLightGrey,
//         borderRadius: BorderRadius.circular(7),
//       ),
//       clipBehavior: Clip.antiAlias,
//       child: Image.asset(
//         image,
//         fit: BoxFit.cover,
//         errorBuilder: (
//           context,
//           error,
//           stackTrace,
//         ) {
//           return const Icon(
//             Icons.medical_services_outlined,
//             color: websiteTeal,
//             size: 30,
//           );
//         },
//       ),
//     );
//   }
// }

// // ------------------------------------------------------------
// // PRODUCT CARD
// // ------------------------------------------------------------

// class ProductCard extends StatelessWidget {
//   final String name;
//   final String category;
//   final String price;
//   final String image;
//   final String tag;
//   final VoidCallback? onTap;

//   const ProductCard({
//     super.key,
//     required this.name,
//     required this.category,
//     required this.price,
//     required this.image,
//     this.tag = '',
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 150,
//         margin: const EdgeInsets.only(
//           left: 8,
//           right: 2,
//         ),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(9),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Column(
//           crossAxisAlignment:
//               CrossAxisAlignment.start,
//           children: [
//             ProductImage(
//               image: image,
//               width: double.infinity,
//               height: 85,
//             ),
//             const SizedBox(height: 7),
//             Text(
//               name,
//               maxLines: 2,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                 fontSize: 10,
//                 fontWeight: FontWeight.w600,
//                 color: websiteNavy,
//               ),
//             ),
//             const SizedBox(height: 3),
//             Text(
//               category,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: const TextStyle(
//                 fontSize: 8,
//                 color: websiteTextGrey,
//               ),
//             ),
//             const SizedBox(height: 5),
//             Text(
//               price,
//               style: const TextStyle(
//                 fontSize: 11,
//                 fontWeight: FontWeight.w700,
//                 color: websiteNavy,
//               ),
//             ),
//             if (tag.isNotEmpty) ...[
//               const SizedBox(height: 3),
//               Text(
//                 tag,
//                 style: const TextStyle(
//                   fontSize: 8,
//                   color: websiteTeal,
//                 ),
//               ),
//             ],
//           ],
//         ),
//       ),
//     );
//   }
// }

// // ------------------------------------------------------------
// // WEBSITE LIST PRODUCT
// // ------------------------------------------------------------

// class WebsiteListProduct extends StatelessWidget {
//   final String name;
//   final String category;
//   final String price;
//   final String image;
//   final String tag;
//   final VoidCallback? onTap;

//   const WebsiteListProduct({
//     super.key,
//     required this.name,
//     required this.category,
//     required this.price,
//     required this.image,
//     this.tag = '',
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       behavior: HitTestBehavior.opaque,
//       child: Container(
//         margin: const EdgeInsets.symmetric(
//           horizontal: 10,
//           vertical: 4,
//         ),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(9),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Row(
//           children: [
//             ProductImage(
//               image: image,
//               width: 65,
//               height: 65,
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 2,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 10,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),
//                   const SizedBox(height: 3),
//                   Text(
//                     category,
//                     maxLines: 2,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 8,
//                       color: websiteTextGrey,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     price,
//                     style: const TextStyle(
//                       fontSize: 11,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),
//                   if (tag.isNotEmpty)
//                     Text(
//                       tag,
//                       style: const TextStyle(
//                         fontSize: 8,
//                         color: websiteTeal,
//                       ),
//                     ),
//                 ],
//               ),
//             ),
//             const Icon(
//               Icons.favorite_border,
//               size: 19,
//               color: websiteTextGrey,
//             ),
//             const SizedBox(width: 3),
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
// }

// // ------------------------------------------------------------
// // BLUE BUTTON
// // ------------------------------------------------------------

// class WebsiteBlueButton extends StatelessWidget {
//   final String text;
//   final VoidCallback? onPressed;

//   const WebsiteBlueButton({
//     super.key,
//     required this.text,
//     this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 43,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: websiteNavy,
//           foregroundColor: Colors.white,
//           elevation: 0,
//           shape: RoundedRectangleBorder(
//             borderRadius:
//                 BorderRadius.circular(7),
//           ),
//         ),
//         child: Text(
//           text,
//           style: const TextStyle(
//             fontSize: 11,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ------------------------------------------------------------
// // FEATURED EQUIPMENT LIST PRODUCT
// // ------------------------------------------------------------

// class FeaturedEquipmentListProduct
//     extends StatelessWidget {
//   final String name;
//   final String category;
//   final String price;
//   final String image;
//   final String tag;
//   final VoidCallback? onTap;

//   const FeaturedEquipmentListProduct({
//     super.key,
//     required this.name,
//     required this.category,
//     required this.price,
//     required this.image,
//     this.tag = '',
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       behavior: HitTestBehavior.opaque,
//       child: Container(
//         margin: const EdgeInsets.symmetric(
//           horizontal: 10,
//           vertical: 4,
//         ),
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius:
//               BorderRadius.circular(9),
//           border: Border.all(
//             color: websiteBorder,
//           ),
//         ),
//         child: Row(
//           children: [
//             ProductImage(
//               image: image,
//               width: 65,
//               height: 65,
//             ),
//             const SizedBox(width: 10),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment:
//                     CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     name,
//                     maxLines: 2,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 10,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),
//                   const SizedBox(height: 3),
//                   Text(
//                     category,
//                     maxLines: 2,
//                     overflow:
//                         TextOverflow.ellipsis,
//                     style: const TextStyle(
//                       fontSize: 8,
//                       color: websiteTextGrey,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   Text(
//                     price,
//                     style: const TextStyle(
//                       fontSize: 11,
//                       fontWeight:
//                           FontWeight.w700,
//                       color: websiteNavy,
//                     ),
//                   ),
//                   if (tag.isNotEmpty)
//                     Text(
//                       tag,
//                       style: const TextStyle(
//                         fontSize: 8,
//                         color: websiteTeal,
//                       ),
//                     ),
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
// }

import 'package:drskart/chat_negotiation/messages_screen.dart';
import 'package:drskart/screens/login_screen.dart';
import 'package:drskart/seller_portal/add_new_product_screen.dart';
import 'package:drskart/website/categories_screen.dart';
import 'package:drskart/website/home_screen.dart';
import 'package:drskart/website/profile_screen.dart';
import 'package:flutter/material.dart';
import '../core/auth_guard.dart';
import '../core/seller_guard.dart';
import '../screens/wishlist_screen.dart';
import '../services/session_manager.dart';
import '../services/wishlist_service.dart';

// ------------------------------------------------------------
// WEBSITE COLORS
// ------------------------------------------------------------

const Color websiteNavy = Color(0xFF12345B);
const Color websiteBlue = Color(0xFF0869A5);
const Color websiteTeal = Color(0xFF18B5B5);
const Color websiteLightTeal = Color(0xFFEAF8F7);
const Color websiteLightGrey = Color(0xFFF5F7F8);
const Color websiteBorder = Color(0xFFE1E7EA);
const Color websiteTextGrey = Color(0xFF71849A);

// ------------------------------------------------------------
// USER SESSION
// ------------------------------------------------------------

class UserSession {
  static bool isLoggedIn = false;
}

// ------------------------------------------------------------
// WEBSITE HEADER
// ------------------------------------------------------------

class WebsiteHeader extends StatelessWidget {
  final VoidCallback? onMenu;
  final VoidCallback? onCart;
  final VoidCallback? onWishlist;
  final VoidCallback? onNotification;
  final VoidCallback? onLogin;
  final VoidCallback? onProfile;

  const WebsiteHeader({
    super.key,
    this.onMenu,
    this.onCart,
    this.onWishlist,
    this.onNotification,
    this.onLogin,
    this.onProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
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
          // HAMBURGER

          SizedBox(
            width: 52,
            height: 60,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onMenu,
                borderRadius: BorderRadius.circular(30),
                child: const Center(
                  child: Icon(
                    Icons.menu,
                    color: Colors.black87,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),

          // LOGO

          Image.asset(
            'assets/images/drskart_logo.jpg',
            width: 82,
            fit: BoxFit.contain,
            errorBuilder: (
              context,
              error,
              stackTrace,
            ) {
              return const SizedBox(
                width: 82,
                child: Text(
                  'DrsKart',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: websiteNavy,
                  ),
                ),
              );
            },
          ),

          const Spacer(),

          // WISHLIST (replaces cart)

          SizedBox(
            width: 44,
            height: 60,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  if (onWishlist != null) {
                    onWishlist!();
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const WishlistScreen()),
                    );
                  }
                },
                borderRadius: BorderRadius.circular(30),
                child: Center(
                  child: ValueListenableBuilder<int>(
                    valueListenable: WishlistService.countNotifier,
                    builder: (context, count, _) {
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const Icon(
                            Icons.favorite_border_rounded,
                            size: 22,
                            color: Colors.black87,
                          ),
                          if (count > 0)
                            Positioned(
                              top: -4,
                              right: -6,
                              child: Container(
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEF4444),
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                                child: Text(
                                  count > 99 ? '99+' : '$count',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),

          // NOTIFICATION

          SizedBox(
            width: 44,
            height: 60,
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onNotification,
                borderRadius: BorderRadius.circular(30),
                child: const Center(
                  child: Icon(
                    Icons.notifications_none,
                    size: 22,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),

          // LOGIN OR PROFILE BUTTON
          if (SessionManager.isLoggedIn)
            Padding(
              padding: const EdgeInsets.only(left: 4, right: 12),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onProfile ??
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE5F0FF),
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      (SessionManager.currentUser?.displayName.isNotEmpty == true)
                          ? SessionManager.currentUser!.displayName.substring(0, 1).toUpperCase()
                          : 'U',
                      style: const TextStyle(
                        color: websiteBlue,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ),
            )
          else
            Padding(
              padding: const EdgeInsets.only(left: 4, right: 12),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: onLogin ??
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: websiteNavy,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.login_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Login',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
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

// ------------------------------------------------------------
// WEBSITE BOTTOM NAVIGATION
// ------------------------------------------------------------

class WebsiteBottomNavigation extends StatelessWidget {
  final int selectedIndex;

  const WebsiteBottomNavigation({
    super.key,
    this.selectedIndex = 0,
  });

  // NAVIGATION

  void _navigate(
    BuildContext context,
    int index,
  ) {
    // HOME - INDEX 0

    if (index == 0) {
      if (selectedIndex == 0) {
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
      );
    }

    // CATEGORY - INDEX 1

    else if (index == 1) {
      if (selectedIndex == 1) {
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const CategoriesScreen(),
        ),
      );
    }

    // INDEX 2 - EMPTY SPACE FOR +

    else if (index == 2) {
      return;
    }

    // MESSAGES - INDEX 3

    else if (index == 3) {
      if (!AuthGuard.protect(
        context,
        onAuthenticated: () {
          if (selectedIndex == 3) return;
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const MessagesScreen(),
            ),
          );
        },
        title: 'Messages & Inquiries',
        message: 'Please sign in or register to access chats and inquiries with sellers.',
      )) return;
    }

    // PROFILE - INDEX 4

    else if (index == 4) {
      if (selectedIndex == 4) {
        return;
      }

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
        ),
      );
    }
  }

  // ADD NEW PRODUCT

  void _openAddProduct(BuildContext context) {
    SellerGuard.checkAndProtect(
      context,
      onAllowed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const AddNewProductScreen(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // BOTTOM NAVIGATION

          BottomNavigationBar(
            currentIndex: selectedIndex,
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: websiteNavy,
            unselectedItemColor: websiteTextGrey,
            selectedFontSize: 9,
            unselectedFontSize: 9,
            iconSize: 20,
            elevation: 5,
            onTap: (index) {
              _navigate(context, index);
            },
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.category_outlined),
                activeIcon: Icon(Icons.category),
                label: 'Category',
              ),
              BottomNavigationBarItem(
                icon: SizedBox(height: 20),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble_outline),
                activeIcon: Icon(Icons.chat_bubble),
                label: 'Message',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),

          // CIRCULAR + BUTTON

          Positioned(
            left: MediaQuery.of(context).size.width / 2 - 28,
            top: -8,
            child: GestureDetector(
              onTap: () {
                _openAddProduct(context);
              },
              child: Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: websiteNavy,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 4,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    Icons.add,
                    color: Colors.white,
                    size: 30,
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

// ------------------------------------------------------------
// WEBSITE SEARCH BAR
// ------------------------------------------------------------

class WebsiteSearchBar extends StatelessWidget {
  final VoidCallback? onTap;
  final String hint;

  const WebsiteSearchBar({
    super.key,
    this.onTap,
    this.hint =
        'Search MRI machines, X-Ray, Ultrasound...',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 43,
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: websiteLightGrey,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.search,
              size: 18,
              color: websiteTextGrey,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                hint,
                style: const TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(
              Icons.mic_none,
              size: 17,
              color: websiteTextGrey,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// SECTION TITLE
// ------------------------------------------------------------

class WebsiteSectionTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onViewAll;

  const WebsiteSectionTitle({
    super.key,
    required this.title,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          const Spacer(),
          if (onViewAll != null)
            GestureDetector(
              onTap: onViewAll,
              child: const Text(
                'View All',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: websiteTeal,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// PRODUCT IMAGE
// ------------------------------------------------------------

class ProductImage extends StatelessWidget {
  final String image;
  final double width;
  final double height;

  const ProductImage({
    super.key,
    required this.image,
    this.width = 80,
    this.height = 65,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(7),
      ),
      clipBehavior: Clip.antiAlias,
      child: image.startsWith('http://') || image.startsWith('https://')
          ? Image.network(
              image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.medical_services_outlined,
                  color: websiteTeal,
                  size: 30,
                );
              },
            )
          : Image.asset(
              image,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return const Icon(
                  Icons.medical_services_outlined,
                  color: websiteTeal,
                  size: 30,
                );
              },
            ),
    );
  }
}

// ------------------------------------------------------------
// PRODUCT CARD
// ------------------------------------------------------------

class ProductCard extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final String image;
  final String tag;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.tag = '',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(
          left: 8,
          right: 2,
        ),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImage(
              image: image,
              width: double.infinity,
              height: 85,
            ),
            const SizedBox(height: 7),
            Text(
              name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              price,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
            if (tag.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(
                tag,
                style: const TextStyle(
                  fontSize: 8,
                  color: websiteTeal,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// WEBSITE LIST PRODUCT
// ------------------------------------------------------------

class WebsiteListProduct extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final String image;
  final String tag;
  final VoidCallback? onTap;

  // WISHLIST PROPERTIES
  // Optional so existing pages remain compatible.

  final bool isWishlisted;
  final VoidCallback? onWishlistTap;

  const WebsiteListProduct({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.tag = '',
    this.onTap,
    this.isWishlisted = false,
    this.onWishlistTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            ProductImage(
              image: image,
              width: 65,
              height: 65,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  if (tag.isNotEmpty)
                    Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 8,
                        color: websiteTeal,
                      ),
                    ),
                ],
              ),
            ),

            // EXISTING HEART ICON - INTERACTIVE

            IconButton(
              onPressed: onWishlistTap,
              tooltip: isWishlisted
                  ? 'Remove from wishlist'
                  : 'Add to wishlist',
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(
                minWidth: 32,
                minHeight: 36,
              ),
              icon: Icon(
                isWishlisted
                    ? Icons.favorite
                    : Icons.favorite_border,
                size: 19,
                color: isWishlisted
                    ? websiteTeal
                    : websiteTextGrey,
              ),
            ),

            const SizedBox(width: 3),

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
}

// ------------------------------------------------------------
// BLUE BUTTON
// ------------------------------------------------------------

class WebsiteBlueButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const WebsiteBlueButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 43,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: websiteNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// FEATURED EQUIPMENT LIST PRODUCT
// ------------------------------------------------------------

class FeaturedEquipmentListProduct
    extends StatelessWidget {
  final String name;
  final String category;
  final String price;
  final String image;
  final String tag;
  final VoidCallback? onTap;

  const FeaturedEquipmentListProduct({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    this.tag = '',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            ProductImage(
              image: image,
              width: 65,
              height: 65,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    category,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  if (tag.isNotEmpty)
                    Text(
                      tag,
                      style: const TextStyle(
                        fontSize: 8,
                        color: websiteTeal,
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
}



















