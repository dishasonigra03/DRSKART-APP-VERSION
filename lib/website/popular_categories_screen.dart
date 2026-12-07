import 'package:drskart/product_catalogue/category_listing_screen.dart';
import 'package:flutter/material.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';

class PopularCategoriesScreen extends StatelessWidget {
  const PopularCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Imaging Equipment',
        'count': '245+',
        'icon': Icons.medical_information_outlined,
      },
      {
        'name': 'Patient Monitoring',
        'count': '450+',
        'icon': Icons.monitor_heart_outlined,
      },
      {
        'name': 'Surgical Equipment',
        'count': '310+',
        'icon': Icons.medical_services_outlined,
      },
      {
        'name': 'Lab Equipment',
        'count': '280+',
        'icon': Icons.science_outlined,
      },
      {
        'name': 'Hospital Furniture',
        'count': '160+',
        'icon': Icons.chair_outlined,
      },
      {
        'name': 'Emergency Care',
        'count': '190+',
        'icon': Icons.emergency_outlined,
      },
      {
        'name': 'IT & Software',
        'count': '120+',
        'icon': Icons.computer_outlined,
      },
      {
        'name': 'Sterilization',
        'count': '95+',
        'icon': Icons.clean_hands_outlined,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,

      // ==========================================================
      // HEADER
      // ==========================================================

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
                    builder: (context) => const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ------------------------------------------------------
            // TITLE
            // ------------------------------------------------------

            WebsiteSectionTitle(
              title: 'Popular Categories',
              onViewAll: () {},
            ),

            // ------------------------------------------------------
            // CATEGORY GRID
            // ------------------------------------------------------

            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(
                  10,
                  4,
                  10,
                  15,
                ),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.2,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category =
                      categories[index];

                  return GestureDetector(
                    onTap: () {
                      if (category['name'] ==
                          'Imaging Equipment') {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const CategoryListingScreen(),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${category['name']} selected',
                            ),
                            duration:
                                const Duration(
                              seconds: 1,
                            ),
                          ),
                        );
                      }
                    },
                    child: Container(
                      padding:
                          const EdgeInsets.all(12),
                      decoration:
                          BoxDecoration(
                        color:
                            websiteLightGrey,
                        borderRadius:
                            BorderRadius.circular(
                          9,
                        ),
                        border:
                            Border.all(
                          color:
                              websiteBorder,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          // ------------------------------------------------
                          // CATEGORY ICON
                          // ------------------------------------------------

                          Container(
                            width: 48,
                            height: 48,
                            decoration:
                                BoxDecoration(
                              color:
                                  websiteLightTeal,
                              borderRadius:
                                  BorderRadius.circular(
                                10,
                              ),
                            ),
                            child: Icon(
                              category['icon']
                                  as IconData,
                              color:
                                  websiteTeal,
                              size: 25,
                            ),
                          ),

                          const SizedBox(
                            height: 9,
                          ),

                          // ------------------------------------------------
                          // CATEGORY NAME
                          // ------------------------------------------------

                          Text(
                            category['name']
                                as String,
                            textAlign:
                                TextAlign.center,
                            maxLines: 2,
                            overflow:
                                TextOverflow
                                    .ellipsis,
                            style:
                                const TextStyle(
                              fontSize: 10,
                              fontWeight:
                                  FontWeight.w700,
                              color:
                                  websiteNavy,
                            ),
                          ),

                          const SizedBox(
                            height: 5,
                          ),

                          // ------------------------------------------------
                          // LISTING COUNT
                          // ------------------------------------------------

                          Text(
                            '${category['count']} Listings',
                            style:
                                const TextStyle(
                              fontSize: 9,
                              fontWeight:
                                  FontWeight.w600,
                              color:
                                  websiteTeal,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),

      // ==========================================================
      // BOTTOM NAVIGATION
      // ==========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }
}
