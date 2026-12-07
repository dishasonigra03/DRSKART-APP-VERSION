import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'accept_offer_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
class OffersReceivedScreen extends StatefulWidget {
  const OffersReceivedScreen({super.key});

  @override
  State<OffersReceivedScreen> createState() =>
      _OffersReceivedScreenState();
}

class _OffersReceivedScreenState
    extends State<OffersReceivedScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>();

  int selectedFilter = 0;

  final List<Map<String, dynamic>> offers = [
    {
      'name': 'Siemens MAGNETOM Skyra 3T MRI Machine',
      'category': 'MRI',
      'offer': '₹ 1,10,00,000',
      'date': 'Received on 16 May 2024',
      'status': 'Pending',
      'color': Colors.orange,
      'image': 'assets/images/mri_machine.png',
    },
    {
      'name': 'Philips Affiniti 70 Ultrasound System',
      'category': 'Philips',
      'offer': '₹ 20,00,000',
      'date': 'Received on 12 May 2024',
      'status': 'Accepted',
      'color': Colors.green,
      'image': 'assets/images/ultrasound.png',
    },
    {
      'name': 'Dräger Fabius Plus Anaesthesia Machine',
      'category': 'Dräger',
      'offer': '₹ 10,00,000',
      'date': 'Received on 09 May 2024',
      'status': 'Rejected',
      'color': Colors.red,
      'image': 'assets/images/anesthesia_ventilator.png',
    },
  ];

  List<Map<String, dynamic>> get filteredOffers {
    if (selectedFilter == 0) {
      return offers;
    }

    const filters = [
      'Pending',
      'Accepted',
      'Rejected',
    ];

    final selectedStatus =
        filters[selectedFilter - 1];

    return offers.where((offer) {
      return offer['status'] == selectedStatus;
    }).toList();
  }

  // ------------------------------------------------------------
  // OPEN OFFER
  // ------------------------------------------------------------

  Future<void> _openOffer(
    Map<String, dynamic> offer,
  ) async {
    if (offer['status'] != 'Pending') {
      return;
    }

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AcceptOfferScreen(
          offer: offer,
        ),
      ),
    );

    if (!mounted) {
      return;
    }

    setState(() {});
  }

  // ------------------------------------------------------------
  // HEADER ACTIONS
  // ------------------------------------------------------------

  void _openMenu() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const SideMenuScreen(),
    ),
  );
}

  void _openCart() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const ShoppingCartScreen(),
    ),
  );
}

// ------------------------------------------------------------
// NOTIFICATION
// ------------------------------------------------------------

void _openNotifications() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const NotificationsScreen(),
    ),
  );
}

  // ------------------------------------------------------------
  // SEARCH
  // ------------------------------------------------------------

  void _openSearch() {
    showSearch(
      context: context,
      delegate: _OffersSearchDelegate(
        offers: offers,
        onOfferSelected: (offer) {
          Navigator.pop(context);

          if (offer['status'] == 'Pending') {
            _openOffer(offer);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,

      // --------------------------------------------------------
      // EXISTING WEBSITE HEADER / HAMBURGER / LOGO
      // --------------------------------------------------------

     appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: _openMenu,
        onCart: _openCart,
        onNotification: _openNotifications,
      ),
    ),
  ),
),

      // --------------------------------------------------------
      // EXISTING DRAWER
      // --------------------------------------------------------

      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                height: 130,
                color: websiteTeal,
                padding: const EdgeInsets.all(20),
                child: Image.asset(
                  'assets/images/drskart_logo.jpg',
                  fit: BoxFit.contain,
                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return const Center(
                      child: Text(
                        'DrsKart',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ),

              // HOME
              ListTile(
                leading: const Icon(
                  Icons.home_outlined,
                ),
                title: const Text('Home'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(
                    context,
                    '/home',
                  );
                },
              ),

              // CATEGORIES
              ListTile(
                leading: const Icon(
                  Icons.category_outlined,
                ),
                title: const Text('Categories'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(
                    context,
                    '/categories',
                  );
                },
              ),

              // SELL
              ListTile(
                leading: const Icon(
                  Icons.monetization_on_outlined,
                ),
                title: const Text('Sell'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(
                    context,
                    '/sell',
                  );
                },
              ),

              // MESSAGES
              ListTile(
                leading: const Icon(
                  Icons.chat_bubble_outline,
                ),
                title: const Text('Messages'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(
                    context,
                    '/messages',
                  );
                },
              ),

              const Divider(),

              // OFFERS RECEIVED
              ListTile(
                leading: const Icon(
                  Icons.local_offer_outlined,
                ),
                title: const Text('Offers Received'),
                selected: true,
                selectedColor: websiteTeal,
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),

      // --------------------------------------------------------
      // BODY
      // --------------------------------------------------------

      body: Column(
        children: [
          // ------------------------------------------------------
          // OFFERS RECEIVED HEADING
          // ------------------------------------------------------

          SizedBox(
            height: 43,
            child: Row(
              children: [
                // Small back arrow
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  padding: const EdgeInsets.only(
                    left: 10,
                    right: 8,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 34,
                    minHeight: 40,
                  ),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 15,
                    color: Colors.black87,
                  ),
                ),

                // Heading
                const Expanded(
                  child: Text(
                    'Offers Received',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ),

                // Search
                IconButton(
                  onPressed: _openSearch,
                  padding: const EdgeInsets.only(
                    right: 9,
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 34,
                    minHeight: 40,
                  ),
                  icon: const Icon(
                    Icons.search,
                    size: 20,
                    color: Colors.black87,
                  ),
                  tooltip: 'Search offers',
                ),
              ],
            ),
          ),

          const Divider(
            height: 1,
            color: websiteBorder,
          ),

          // ------------------------------------------------------
          // SMALL RECTANGULAR TABS
          // ------------------------------------------------------

          _buildFilters(),

          // ------------------------------------------------------
          // OFFER LIST
          // ------------------------------------------------------

          Expanded(
            child: filteredOffers.isEmpty
                ? const Center(
                    child: Text(
                      'No offers found',
                      style: TextStyle(
                        fontSize: 12,
                        color: websiteTextGrey,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(
                      top: 5,
                      bottom: 10,
                    ),
                    itemCount: filteredOffers.length,
                    itemBuilder: (
                      context,
                      index,
                    ) {
                      final offer =
                          filteredOffers[index];

                      return _buildOfferCard(
                        offer,
                      );
                    },
                  ),
          ),
        ],
      ),

      // --------------------------------------------------------
      // EXISTING WEBSITE BOTTOM NAVIGATION
      // --------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),

      // --------------------------------------------------------
      // EXISTING ADD / SELL BUTTON
      // --------------------------------------------------------

      floatingActionButton:
          FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/sell',
          );
        },
        backgroundColor: websiteTeal,
        elevation: 2,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
    );
  }

  // ------------------------------------------------------------
  // SMALL TABS
  // ------------------------------------------------------------

  Widget _buildFilters() {
    const filters = [
      'All',
      'Pending',
      'Accepted',
      'Rejected',
    ];

    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(
          left: 14,
          right: 10,
          top: 5,
          bottom: 5,
        ),
        itemCount: filters.length,
        itemBuilder: (
          context,
          index,
        ) {
          final selected =
              selectedFilter == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(
                right: 7,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: selected
                    ? websiteTeal
                    : const Color(0xFFF3F5F5),
                borderRadius:
                    BorderRadius.circular(14),
              ),
              child: Text(
                filters[index],
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                  color: selected
                      ? Colors.white
                      : websiteTextGrey,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ------------------------------------------------------------
  // OFFER CARD
  // ------------------------------------------------------------

  Widget _buildOfferCard(
    Map<String, dynamic> offer,
  ) {
    final String status =
        offer['status'] as String;

    final Color statusColor =
        offer['color'] as Color;

    final bool isPending =
        status == 'Pending';

    return InkWell(
      onTap: isPending
          ? () => _openOffer(offer)
          : null,
      borderRadius:
          BorderRadius.circular(9),
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding:
            const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(9),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            // --------------------------------------------------
            // PRODUCT IMAGE
            // --------------------------------------------------

            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius:
                    BorderRadius.circular(7),
              ),
              clipBehavior:
                  Clip.antiAlias,
              child: Image.asset(
                offer['image'] as String,
                fit: BoxFit.cover,
                errorBuilder: (
                  context,
                  error,
                  stackTrace,
                ) {
                  return Center(
                    child: Text(
                      offer['category']
                          as String,
                      textAlign:
                          TextAlign.center,
                      style:
                          const TextStyle(
                        color: websiteTeal,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 9),

            // --------------------------------------------------
            // OFFER INFORMATION
            // --------------------------------------------------

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    offer['name']
                        as String,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style:
                        const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(
                    height: 3,
                  ),

                  Text(
                    'Buyer Offer ${offer['offer']}',
                    style:
                        const TextStyle(
                      fontSize: 8,
                      color:
                          websiteTextGrey,
                    ),
                  ),

                  Text(
                    offer['date']
                        as String,
                    style:
                        const TextStyle(
                      fontSize: 7,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            // --------------------------------------------------
            // STATUS
            // --------------------------------------------------

            Container(
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 7,
                vertical: 4,
              ),
              decoration:
                  BoxDecoration(
                color: statusColor
                    .withValues(alpha: .10),
                borderRadius:
                    BorderRadius.circular(
                  5,
                ),
              ),
              child: Text(
                status,
                style: TextStyle(
                  color: statusColor,
                  fontSize: 7,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// SEARCH DELEGATE
// ------------------------------------------------------------

class _OffersSearchDelegate
    extends SearchDelegate<
        Map<String, dynamic>?> {
  final List<Map<String, dynamic>>
      offers;

  final void Function(
    Map<String, dynamic> offer,
  ) onOfferSelected;

  _OffersSearchDelegate({
    required this.offers,
    required this.onOfferSelected,
  });

  @override
  List<Widget>? buildActions(
    BuildContext context,
  ) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () {
            query = '';
          },
          icon: const Icon(
            Icons.clear,
          ),
        ),
    ];
  }

  @override
  Widget? buildLeading(
    BuildContext context,
  ) {
    return IconButton(
      onPressed: () {
        close(context, null);
      },
      icon: const Icon(
        Icons.arrow_back,
      ),
    );
  }

  @override
  Widget buildResults(
    BuildContext context,
  ) {
    return _buildResults();
  }

  @override
  Widget buildSuggestions(
    BuildContext context,
  ) {
    return _buildResults();
  }

  Widget _buildResults() {
    final searchText =
        query.trim().toLowerCase();

    final results = searchText.isEmpty
        ? offers
        : offers.where((offer) {
            final name =
                (offer['name'] as String)
                    .toLowerCase();

            final category =
                (offer['category'] as String)
                    .toLowerCase();

            final status =
                (offer['status'] as String)
                    .toLowerCase();

            return name.contains(
                  searchText,
                ) ||
                category.contains(
                  searchText,
                ) ||
                status.contains(
                  searchText,
                );
          }).toList();

    if (results.isEmpty) {
      return const Center(
        child: Text(
          'No offers found',
          style: TextStyle(
            color: websiteTextGrey,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (
        context,
        index,
      ) {
        final offer =
            results[index];

        return ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration:
                BoxDecoration(
              color:
                  websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(
                7,
              ),
            ),
            clipBehavior:
                Clip.antiAlias,
            child: Image.asset(
              offer['image'] as String,
              fit: BoxFit.cover,
              errorBuilder: (
                context,
                error,
                stackTrace,
              ) {
                return Center(
                  child: Text(
                    offer['category']
                        as String,
                    style:
                        const TextStyle(
                      color: websiteTeal,
                      fontSize: 8,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),

          title: Text(
            offer['name'],
            maxLines: 2,
            overflow:
                TextOverflow.ellipsis,
            style:
                const TextStyle(
              fontSize: 11,
              fontWeight:
                  FontWeight.w600,
              color: websiteNavy,
            ),
          ),

          subtitle: Text(
            '${offer['offer']} • ${offer['status']}',
            style:
                const TextStyle(
              fontSize: 9,
              color: websiteTextGrey,
            ),
          ),

          onTap: () {
            onOfferSelected(
              offer,
            );
          },
        );
      },
    );
  }
}