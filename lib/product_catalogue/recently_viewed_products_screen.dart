import 'package:flutter/material.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';


class RecentlyViewedProductsScreen extends StatefulWidget {
  const RecentlyViewedProductsScreen({
    super.key, required List<dynamic> images, required String productName,
  });

  @override
  State<RecentlyViewedProductsScreen> createState() =>
      _RecentlyViewedProductsScreenState();
}

class _RecentlyViewedProductsScreenState
    extends State<RecentlyViewedProductsScreen> {
  final List<Map<String, String>> products = [
    {
      'name': 'Siemens MAGNETOM Skyra 3T MRI Machine',
      'shortName': 'Skyra',
      'price': '₹ 1,25,00,000',
      'date': 'Viewed 10 May 2024, 10:30 AM',
    },
    {
      'name': 'GE Optima XR220am X-Ray Machine',
      'shortName': 'GE XRay',
      'price': '₹ 18,50,000',
      'date': 'Viewed 10 May 2024, 09:45 AM',
    },
    {
      'name': 'Philips Affiniti 70 Ultrasound System',
      'shortName': 'Philips',
      'price': '₹ 22,00,000',
      'date': 'Viewed 09 May 2024, 06:15 PM',
    },
    {
      'name': 'Mindray BeneVision N1 Patient Monitor',
      'shortName': 'Mindray',
      'price': '₹ 1,25,000',
      'date': 'Viewed 09 May 2024, 05:20 PM',
    },
  ];

  Widget _productItem(
    Map<String, String> product,
    int index,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 9,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: websiteNavy.withValues(alpha: 0.08),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: websiteTextGrey,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Text(
              product['shortName']!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
                color: websiteTeal,
              ),
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  product['name']!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  product['price']!,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  product['date']!,
                  style: TextStyle(
                    fontSize: 7,
                    color: websiteNavy.withValues(
                      alpha: 0.45,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          IconButton(
            onPressed: () {
              setState(() {
                products.removeAt(index);
              });
            },
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 28,
              minHeight: 28,
            ),
            icon: Icon(
              Icons.favorite_border,
              size: 19,
              color: websiteNavy.withValues(
                alpha: 0.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Shared website header
            WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ShoppingCartScreen(),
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

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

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
                          'Recently Viewed Products',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 5),

                    Expanded(
                      child: products.isEmpty
                          ? Center(
                              child: Text(
                                'No recently viewed products',
                                style: TextStyle(
                                  fontSize: 10,
                                  color:
                                      websiteNavy.withValues(
                                    alpha: 0.5,
                                  ),
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: EdgeInsets.zero,
                              itemCount: products.length,
                              itemBuilder:
                                  (context, index) {
                                return _productItem(
                                  products[index],
                                  index,
                                );
                              },
                            ),
                    ),

                    if (products.isNotEmpty)
                      Padding(
                        padding:
                            const EdgeInsets.only(
                          bottom: 14,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 33,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                products.clear();
                              });
                            },
                            style:
                                OutlinedButton.styleFrom(
                              foregroundColor:
                                  websiteTeal,
                              side: BorderSide(
                                color: websiteTeal,
                              ),
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                  6,
                                ),
                              ),
                            ),
                            child: const Text(
                              'Clear History',
                              style: TextStyle(
                                fontSize: 10,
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
            ),

            // Shared website bottom navigation
            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }
}