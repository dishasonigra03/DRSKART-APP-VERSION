import 'package:drskart/website/side_menu_screen.dart' show SideMenuScreen;
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../services/equipment_service.dart';
import '../website/website_widgets.dart';
import '../product_catalogue/product_details_screen.dart';
import 'filters_screen.dart';

class SearchResultsScreen extends StatefulWidget {
  final String searchQuery;

  const SearchResultsScreen({
    super.key,
    this.searchQuery = '',
  });

  @override
  State<SearchResultsScreen> createState() =>
      _SearchResultsScreenState();
}

class _SearchResultsScreenState
    extends State<SearchResultsScreen> {
  // ============================================================
  // SEARCH
  // ============================================================

  late String searchText;

  // ============================================================
  // FILTER STATE
  // ============================================================

  double minPrice = 0;

  double maxPrice = 20000000;

  String selectedCondition = 'All';

  String selectedLocation = '';

  String selectedBrand = '';

  String selectedCategory = 'All Categories';

  // ============================================================
  // SORT
  // ============================================================

  String selectedSort = 'Relevance';

  // ============================================================
  // FAVORITES
  // ============================================================

  final Set<String> favoriteProducts = {};

  // ============================================================
  // INIT
  // ============================================================

  @override
  void initState() {
    super.initState();

    searchText = widget.searchQuery.trim();
    _loadLiveSearchResults();
  }

  bool _isLoading = true;

  Future<void> _loadLiveSearchResults() async {
    setState(() => _isLoading = true);
    try {
      final res = await EquipmentService.listEquipment(
        search: searchText.isNotEmpty ? searchText : null,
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
              subcategory: eq.category,
              location: '${eq.city}${eq.state != null ? ', ${eq.state}' : ''}',
              price: eq.formattedPrice,
              priceValue: eq.price?.toInt() ?? 0,
              brand: eq.brand.isNotEmpty ? eq.brand : 'Other',
              condition: eq.condition,
              shortName: eq.brand.isNotEmpty ? '${eq.brand} ${eq.model}' : eq.title,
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

  // ============================================================
  // PRODUCT DATA
  // ============================================================

  List<_SearchProductData> allProducts = [];

  // ============================================================
  // DISPLAYED PRODUCTS
  // ============================================================

  List<_SearchProductData> get displayedProducts {
    List<_SearchProductData> products =
        List<_SearchProductData>.from(allProducts);

    final query = searchText.trim().toLowerCase();

    // ----------------------------------------------------------
    // SEARCH
    // ----------------------------------------------------------

    if (query.isNotEmpty) {
      products = products.where((product) {
        return product.title
                .toLowerCase()
                .contains(query) ||
            product.category
                .toLowerCase()
                .contains(query) ||
            product.subcategory
                .toLowerCase()
                .contains(query) ||
            product.location
                .toLowerCase()
                .contains(query) ||
            product.brand
                .toLowerCase()
                .contains(query) ||
            product.shortName
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    // ----------------------------------------------------------
    // PRICE FILTER
    // ----------------------------------------------------------

    products = products.where((product) {
      return product.priceValue >= minPrice &&
          product.priceValue <= maxPrice;
    }).toList();

    // ----------------------------------------------------------
    // LOCATION FILTER
    // ----------------------------------------------------------

    if (selectedLocation.trim().isNotEmpty) {
      final location =
          selectedLocation.trim().toLowerCase();

      products = products.where((product) {
        return product.location
            .toLowerCase()
            .contains(location);
      }).toList();
    }

    // ----------------------------------------------------------
    // BRAND FILTER
    // ----------------------------------------------------------

    if (selectedBrand.trim().isNotEmpty) {
      final brand =
          selectedBrand.trim().toLowerCase();

      products = products.where((product) {
        return product.brand
            .toLowerCase()
            .contains(brand);
      }).toList();
    }

    // ----------------------------------------------------------
    // CONDITION FILTER
    // ----------------------------------------------------------

    if (selectedCondition != 'All') {
      products = products.where((product) {
        return product.condition.toLowerCase() ==
            selectedCondition.toLowerCase();
      }).toList();
    }

    // ----------------------------------------------------------
    // CATEGORY FILTER
    // ----------------------------------------------------------

    if (selectedCategory != 'All Categories') {
      products = products.where((product) {
        return product.category.toLowerCase() ==
            selectedCategory.toLowerCase();
      }).toList();
    }

    // ----------------------------------------------------------
    // RELEVANCE
    //
    // Relevance keeps the original product order.
    // If a search query exists, exact/strong matches appear first.
    // ----------------------------------------------------------

    if (selectedSort == 'Relevance' && query.isNotEmpty) {
      products.sort((a, b) {
        int scoreA = _relevanceScore(a, query);
        int scoreB = _relevanceScore(b, query);

        return scoreB.compareTo(scoreA);
      });
    }

    return products;
  }

  // ============================================================
  // RELEVANCE SCORE
  // ============================================================

  int _relevanceScore(
    _SearchProductData product,
    String query,
  ) {
    int score = 0;

    final title =
        product.title.toLowerCase();

    final category =
        product.category.toLowerCase();

    final subcategory =
        product.subcategory.toLowerCase();

    final brand =
        product.brand.toLowerCase();

    final shortName =
        product.shortName.toLowerCase();

    if (title == query) {
      score += 100;
    }

    if (title.startsWith(query)) {
      score += 50;
    }

    if (title.contains(query)) {
      score += 30;
    }

    if (category == query) {
      score += 25;
    }

    if (category.contains(query)) {
      score += 20;
    }

    if (subcategory.contains(query)) {
      score += 15;
    }

    if (brand.contains(query)) {
      score += 10;
    }

    if (shortName.contains(query)) {
      score += 15;
    }

    return score;
  }

  // ============================================================
  // BACK
  // ============================================================

  void _goBack() {
    Navigator.pop(context);
  }

  // ============================================================
// SIDE MENU
// ============================================================

void _openSideMenu() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const SideMenuScreen(),
    ),
  );
}

// ============================================================
// CART
// ============================================================

void _openCart() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const ShoppingCartScreen(),
    ),
  );
}

// ============================================================
// NOTIFICATION
// ============================================================

void _openNotification() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) =>
          const NotificationsScreen(),
    ),
  );
}


  // ============================================================
  // SEARCH AGAIN
  // ============================================================

  void _searchAgain() {
    Navigator.pushNamed(
      context,
      '/search',
    );
  }

  // ============================================================
  // CLEAR ALL FILTERS
  // ============================================================

  void _clearFilters() {
    setState(() {
      minPrice = 0;
      maxPrice = 20000000;

      selectedCondition = 'All';

      selectedLocation = '';

      selectedBrand = '';

      selectedCategory = 'All Categories';

     selectedSort = 'Relevance';
  });

  Navigator.pushNamed(
    context,
    '/search',
  );
}
  // ============================================================
  // OPEN FILTER SCREEN
  //
  // "Sort by: Relevance" now opens FiltersScreen.
  // ============================================================

  Future<void> _openFilters() async {
    final result =
        await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => FiltersScreen(
          searchQuery: searchText,
        ),
      ),
    );

    if (result == null) {
      return;
    }

    setState(() {
      minPrice =
          _doubleValue(
        result['minPrice'],
        0,
      );

      maxPrice =
          _doubleValue(
        result['maxPrice'],
        20000000,
      );

      selectedCondition =
          _stringValue(
        result['condition'],
        'All',
      );

      selectedLocation =
          _stringValue(
        result['location'],
        '',
      );

      selectedBrand =
          _stringValue(
        result['brand'],
        '',
      );

      selectedCategory =
          _stringValue(
        result['category'],
        'All Categories',
      );

      selectedSort = 'Relevance';
    });
  }

  // ============================================================
  // SAFE DOUBLE VALUE
  // ============================================================

  double _doubleValue(
    dynamic value,
    double fallback,
  ) {
    if (value is num) {
      return value.toDouble();
    }

    if (value is String) {
      return double.tryParse(value) ?? fallback;
    }

    return fallback;
  }

  // ============================================================
  // SAFE STRING VALUE
  // ============================================================

  String _stringValue(
    dynamic value,
    String fallback,
  ) {
    if (value == null) {
      return fallback;
    }

    return value.toString();
  }

  // ============================================================
  // REMOVE INDIVIDUAL FILTER
  // ============================================================

  void _removePriceFilter() {
    setState(() {
      minPrice = 0;
      maxPrice = 20000000;
    });
  }

  void _removeLocationFilter() {
    setState(() {
      selectedLocation = '';
    });
  }

  void _removeBrandFilter() {
    setState(() {
      selectedBrand = '';
    });
  }

  void _removeConditionFilter() {
    setState(() {
      selectedCondition = 'All';
    });
  }

  void _removeCategoryFilter() {
    setState(() {
      selectedCategory = 'All Categories';
    });
  }

  // ============================================================
  // HAS ACTIVE FILTERS
  // ============================================================

  bool _hasActiveFilters() {
    return minPrice > 0 ||
        maxPrice < 20000000 ||
        selectedCondition != 'All' ||
        selectedLocation.isNotEmpty ||
        selectedBrand.isNotEmpty ||
        selectedCategory != 'All Categories';
  }

  // ============================================================
  // ACTIVE FILTERS
  // ============================================================

  Widget _buildActiveFilters() {
    return SizedBox(
      height: 38,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding:
            const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        children: [
          if (selectedCategory !=
              'All Categories')
            _activeFilterChip(
              selectedCategory,
              _removeCategoryFilter,
            ),

          if (selectedCondition != 'All')
            _activeFilterChip(
              selectedCondition,
              _removeConditionFilter,
            ),

          if (selectedLocation.isNotEmpty)
            _activeFilterChip(
              selectedLocation,
              _removeLocationFilter,
            ),

          if (selectedBrand.isNotEmpty)
            _activeFilterChip(
              selectedBrand,
              _removeBrandFilter,
            ),

          if (minPrice > 0 ||
              maxPrice < 20000000)
            _activeFilterChip(
              _priceText(),
              _removePriceFilter,
            ),

          GestureDetector(
            onTap: _clearFilters,
            child: const Padding(
              padding:
                  EdgeInsets.only(left: 8),
              child: Center(
                child: Text(
                  'Clear All',
                  style: TextStyle(
                    fontSize: 8,
                    color: websiteTeal,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PRICE TEXT
  // ============================================================

  String _priceText() {
    if (minPrice > 0 &&
        maxPrice < 20000000) {
      return '₹${_formatPrice(minPrice)} - ₹${_formatPrice(maxPrice)}';
    }

    if (minPrice > 0) {
      return 'Above ₹${_formatPrice(minPrice)}';
    }

    return 'Up to ₹${_formatPrice(maxPrice)}';
  }

  // ============================================================
  // FORMAT PRICE
  // ============================================================

  String _formatPrice(double value) {
    if (value >= 10000000) {
      return '${(value / 10000000).toStringAsFixed(1)} Cr';
    }

    if (value >= 100000) {
      return '${(value / 100000).toStringAsFixed(1)} L';
    }

    if (value >= 1000) {
      return '${(value / 1000).toStringAsFixed(0)} K';
    }

    return value.toStringAsFixed(0);
  }

  // ============================================================
  // ACTIVE FILTER CHIP
  // ============================================================

  Widget _activeFilterChip(
    String text,
    VoidCallback onRemove,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(right: 6),
      padding:
          const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: websiteLightTeal,
        borderRadius:
            BorderRadius.circular(10),
        border: Border.all(
          color:
              websiteTeal.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 7,
              color: websiteTeal,
              fontWeight:
                  FontWeight.w600,
            ),
          ),
          const SizedBox(width: 3),
          GestureDetector(
            onTap: onRemove,
            child: const Icon(
              Icons.close,
              size: 10,
              color: websiteTeal,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // FAVORITE
  // ============================================================

  void _toggleFavorite(
    _SearchProductData product,
  ) {
    setState(() {
      if (favoriteProducts.contains(
        product.title,
      )) {
        favoriteProducts.remove(
          product.title,
        );
      } else {
        favoriteProducts.add(
          product.title,
        );
      }
    });

    final isFavorite =
        favoriteProducts.contains(
      product.title,
    );

    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        duration:
            const Duration(
          milliseconds: 900,
        ),
        behavior:
            SnackBarBehavior.floating,
        content: Text(
          isFavorite
              ? '${product.shortName} added to favorites'
              : '${product.shortName} removed from favorites',
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final products = displayedProducts;

    return Scaffold(
      backgroundColor: Colors.white,

      // ==========================================================
      // HEADER
      // ==========================================================

      appBar: PreferredSize(
        preferredSize:
            const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification:
                  _openNotification,
            ),
          ),
        ),
      ),

      // ==========================================================
      // BODY
      // ==========================================================

      body: SafeArea(
        child: Column(
          children: [
            // ====================================================
            // SEARCH BAR
            // ====================================================

            Container(
              height: 43,
              margin:
                  const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 8,
              ),
              decoration: BoxDecoration(
                color: websiteLightGrey,
                borderRadius:
                    BorderRadius.circular(22),
                border: Border.all(
                  color: websiteBorder,
                ),
              ),
              child: Row(
                children: [
                  // BACK

                  GestureDetector(
                    onTap: _goBack,
                    behavior:
                        HitTestBehavior.opaque,
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 5,
                      ),
                      child: Icon(
                        Icons.arrow_back,
                        size: 18,
                        color: websiteNavy,
                      ),
                    ),
                  ),

                  const SizedBox(width: 5),

                  // SEARCH

                  Expanded(
                    child: GestureDetector(
                      onTap: _searchAgain,
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search,
                            size: 18,
                            color:
                                websiteTextGrey,
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                            child: Text(
                              searchText.isEmpty
                                  ? 'Search MRI machines, X-Ray, Ultrasound...'
                                  : searchText,
                              maxLines: 1,
                              overflow:
                                  TextOverflow
                                      .ellipsis,
                              style: TextStyle(
                                fontSize: 10,
                                color: searchText
                                        .isEmpty
                                    ? websiteTextGrey
                                    : websiteNavy,
                                fontWeight: searchText
                                        .isEmpty
                                    ? FontWeight
                                        .w400
                                    : FontWeight
                                        .w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // SEARCH ICON

                  GestureDetector(
                    onTap: _searchAgain,
                    behavior:
                        HitTestBehavior.opaque,
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(
                        horizontal: 6,
                      ),
                      child: Icon(
                        Icons.search,
                        size: 18,
                        color: websiteTeal,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ====================================================
            // TITLE
            // ====================================================

            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                12,
                2,
                12,
                0,
              ),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      searchText.isEmpty
                          ? 'All Equipment'
                          : 'Search Results',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight:
                            FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ),

                  Text(
                    '${products.length} Listings',
                    style: const TextStyle(
                      fontSize: 9,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // ====================================================
            // SORT BY RELEVANCE
            //
            // This replaces Filter / Sort / Price / Location.
            // Tapping it opens FiltersScreen.
            // ====================================================

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Row(
                children: [
                  const Spacer(),

                  GestureDetector(
                    onTap: _openFilters,
                    behavior:
                        HitTestBehavior.opaque,
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisSize:
                            MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.sort,
                            size: 13,
                            color:
                                websiteNavy,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Sort by: Relevance',
                            style: TextStyle(
                              fontSize: 8,
                              color:
                                  websiteTextGrey,
                            ),
                          ),
                          SizedBox(width: 2),
                          Icon(
                            Icons
                                .keyboard_arrow_down,
                            size: 13,
                            color:
                                websiteTextGrey,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),

            // ====================================================
            // ACTIVE FILTERS
            // ====================================================

            if (_hasActiveFilters())
              _buildActiveFilters(),

            // ====================================================
            // PRODUCTS
            // ====================================================

            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: websiteTeal),
                    )
                  : products.isEmpty
                      ? _SearchEmptyState(
                          searchText:
                              searchText,
                          onClear:
                              _clearFilters,
                          onSearchAgain:
                              _searchAgain,
                        )
                      : ListView.builder(
                      padding:
                          const EdgeInsets
                              .fromLTRB(
                        10,
                        2,
                        10,
                        8,
                      ),
                      itemCount:
                          products.length,
                      itemBuilder:
                          (context, index) {
                        final product =
                            products[index];

                        return _SearchProductListItem(
                          product: product,
                          isFavorite:
                              favoriteProducts
                                  .contains(
                            product.title,
                          ),
                          onFavoriteTap: () {
                            _toggleFavorite(
                              product,
                            );
                          },
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProductDetailsScreen(
                                  equipmentId: product.id,
                                  productName:
                                      product.title,
                                  category:
                                      product.category,
                                  location:
                                      product.location,
                                  price:
                                      product.price,
                                  image:
                                      product.image,
                                  shortName:
                                      product.shortName,
                                  product: {},
                                ),
                              ),
                            );
                          },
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
        selectedIndex: 1,
      ),
    );
  }
}

// ============================================================
// PRODUCT MODEL
// ============================================================

class _SearchProductData {
  final dynamic id;
  final String image;
  final String title;
  final String category;
  final String subcategory;
  final String location;
  final String price;
  final int priceValue;
  final String brand;
  final String condition;
  final String shortName;

  const _SearchProductData({
    this.id,
    required this.image,
    required this.title,
    required this.category,
    required this.subcategory,
    required this.location,
    required this.price,
    required this.priceValue,
    required this.brand,
    required this.condition,
    required this.shortName,
  });
}

// ============================================================
// PRODUCT LIST ITEM
// ============================================================

class _SearchProductListItem
    extends StatelessWidget {
  final _SearchProductData product;

  final bool isFavorite;

  final VoidCallback onFavoriteTap;

  final VoidCallback onTap;

  const _SearchProductListItem({
    required this.product,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin:
            const EdgeInsets.only(bottom: 7),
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
            // IMAGE

            ProductImage(
              image: product.image,
              width: 70,
              height: 70,
            ),

            const SizedBox(width: 10),

            // DETAILS

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    product.category,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color:
                          websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    product.location,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color:
                          websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    product.price,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Row(
                    children: [
                      Icon(
                        Icons.check_circle,
                        size: 10,
                        color: websiteTeal,
                      ),
                      SizedBox(width: 3),
                      Text(
                        'Verified Seller',
                        style: TextStyle(
                          fontSize: 7,
                          color:
                              websiteTeal,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // FAVORITE

            GestureDetector(
              onTap: onFavoriteTap,
              behavior:
                  HitTestBehavior.opaque,
              child: Padding(
                padding:
                    const EdgeInsets.all(7),
                child: Icon(
                  isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  size: 19,
                  color: isFavorite
                      ? websiteTeal
                      : websiteTextGrey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// EMPTY STATE
// ============================================================

class _SearchEmptyState
    extends StatelessWidget {
  final String searchText;

  final VoidCallback onClear;

  final VoidCallback onSearchAgain;

  const _SearchEmptyState({
    required this.searchText,
    required this.onClear,
    required this.onSearchAgain,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.search_off,
              size: 35,
              color: websiteTextGrey,
            ),

            const SizedBox(height: 10),

            Text(
              searchText.isEmpty
                  ? 'No products found'
                  : 'No results for "$searchText"',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12,
                fontWeight:
                    FontWeight.w600,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              'Try another search or change your filters.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 9,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                SizedBox(
                  height: 34,
                  child:
                      ElevatedButton(
                    onPressed:
                        onSearchAgain,
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          websiteNavy,
                      foregroundColor:
                          Colors.white,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(7),
                      ),
                    ),
                    child:
                        const Text(
                      'Search Again',
                      style:
                          TextStyle(
                        fontSize: 10,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                SizedBox(
                  height: 34,
                  child:
                      OutlinedButton(
                    onPressed: onClear,
                    style:
                        OutlinedButton
                            .styleFrom(
                      foregroundColor:
                          websiteNavy,
                      side:
                          const BorderSide(
                        color:
                            websiteBorder,
                      ),
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(7),
                      ),
                    ),
                    child:
                        const Text(
                      'Clear',
                      style:
                          TextStyle(
                        fontSize: 9,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
