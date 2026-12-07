import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'search_results_screen.dart';
import 'side_menu_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  // ==================================================
  // POPULAR SEARCHES
  // ==================================================

  final List<String> popular = [
    'MRI Machine',
    'X-Ray Machine',
    'Ultrasound',
    'Patient Monitor',
    'Ventilator',
    'ECG Machine',
  ];

  // ==================================================
  // RECENT SEARCHES
  // ==================================================

  final List<String> recent = [
    'MRI Machine',
    'Ultrasound',
    'Patient Monitor',
    'X-Ray Machine',
    'Surgical Light',
  ];

  // ==================================================
  // DISPOSE
  // ==================================================

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ==================================================
  // PERFORM SEARCH
  // ==================================================

  void _performSearch(String value) {
    final query = value.trim();

    if (query.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter a product to search',
          ),
        ),
      );

      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SearchResultsScreen(
          searchQuery: query,
        ),
      ),
    );
  }

  // ==================================================
  // SEARCH POPULAR / RECENT ITEM
  // ==================================================

  void _searchItem(String item) {
    _searchController.text = item;
    _performSearch(item);
  }

  // ==================================================
  // CLEAR SEARCH
  // ==================================================

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
  }

  // ==================================================
  // BUILD
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ==================================================
      // HEADER
      // ==================================================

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
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ShoppingCartScreen(),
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

      // ==================================================
      // BODY
      // ==================================================

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () =>
                          Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 18,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Search',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ==================================================
            // SEARCH BAR
            // ==================================================

            Container(
              height: 40,
              decoration: BoxDecoration(
                color: websiteLightGrey,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: websiteBorder,
                ),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 12),

                  // SEARCH ICON

                  const Icon(
                    Icons.search,
                    size: 20,
                    color: websiteTextGrey,
                  ),

                  const SizedBox(width: 8),

                  // TEXT FIELD

                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      textInputAction:
                          TextInputAction.search,
                      onChanged: (_) {
                        setState(() {});
                      },
                      onSubmitted: (value) {
                        _performSearch(value);
                      },
                      decoration:
                          const InputDecoration(
                        hintText:
                            'Search medical equipment...',
                        hintStyle: TextStyle(
                          fontSize: 12,
                          color: websiteTextGrey,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteNavy,
                      ),
                    ),
                  ),

                  // CLEAR BUTTON

                  if (_searchController.text.isNotEmpty)
                    GestureDetector(
                      onTap: _clearSearch,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 18,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                  // SEARCH BUTTON

                  GestureDetector(
                    onTap: () {
                      _performSearch(
                        _searchController.text,
                      );
                    },
                    child: Container(
                      width: 34,
                      height: 34,
                      margin: const EdgeInsets.only(
                        right: 3,
                      ),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: websiteNavy,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  const SizedBox(width: 3),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ==================================================
            // POPULAR SEARCHES
            // ==================================================

            const Text(
              'Popular Searches',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 8),

            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: popular.map((item) {
                return GestureDetector(
                  onTap: () {
                    _searchItem(item);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: websiteLightGrey,
                      borderRadius: BorderRadius.circular(17),
                      border: Border.all(
                        color: websiteBorder,
                      ),
                    ),
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 11,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 25),

            // ==================================================
            // RECENT SEARCHES
            // ==================================================

            const Text(
              'Recent Searches',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 8),

            ...recent.map((item) {
              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,

                // HISTORY ICON

                leading: const Icon(
                  Icons.history,
                  size: 19,
                  color: websiteTextGrey,
                ),

                // SEARCH TEXT

                title: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 12,
                    color: websiteNavy,
                  ),
                ),

                // CLICK RECENT SEARCH

                onTap: () {
                  _searchItem(item);
                },

                // CLOSE ICON

                trailing: GestureDetector(
                  onTap: () {
                    // Recent searches are
                    // kept unchanged.
                  },
                  child: const Icon(
                    Icons.close,
                    size: 16,
                    color: websiteTextGrey,
                  ),
                ),
              );
            }),
          ],
        ),
      ),

      // ==================================================
      // BOTTOM NAVIGATION
      // ==================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }
}
