import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class PublishedProductsScreen extends StatefulWidget {
  const PublishedProductsScreen({super.key});

  @override
  State<PublishedProductsScreen> createState() =>
      _PublishedProductsScreenState();
}

class _PublishedProductsScreenState
    extends State<PublishedProductsScreen> {
  // ==========================================================
  // SEARCH
  // ==========================================================

  final TextEditingController _searchController =
      TextEditingController();

  String _searchText = '';

  // ==========================================================
  // SELECTED FILTER
  // ==========================================================

  int _selectedFilter = 0;

  final List<String> _filters = [
    'All',
    'Featured',
    'Expiring Soon',
  ];

  // ==========================================================
  // PRODUCT DATA
  // ==========================================================
  //
  // Added image for every product.
  //
  // Change the image paths if your actual asset filenames
  // are different.
  // ==========================================================

  final List<Map<String, dynamic>> _products = [
    {
      'label': 'Skyra',
      'name': 'Siemens MAGNETOM Skyra MRI Machine',
      'price': '₹1,25,00,000',
      'views': '842',
      'enquiries': '12',
      'featured': true,
      'expiring': false,
      'image': 'assets/images/mri_machine.png',
      'category': 'MRI Machines',
      'condition': 'Used',
      'location': 'Mumbai, Maharashtra',
      'description':
          'Siemens MAGNETOM Skyra 3T MRI Machine suitable for hospitals and diagnostic centres.',
      'active': true,
    },
    {
      'label': 'Drager',
      'name': 'Dräger Fabius Plus Anesthesia Machine',
      'price': '₹12,50,000',
      'views': '520',
      'enquiries': '8',
      'featured': false,
      'expiring': true,
      'image': 'assets/images/anesthesia_ventilator.png',
      'category': 'Anesthesia Machines',
      'condition': 'Used',
      'location': 'Delhi, India',
      'description':
          'Dräger Fabius Plus anesthesia machine in working condition.',
      'active': true,
    },
    {
      'label': 'GE',
      'name': 'GE Optima XR220amx X-Ray Machine',
      'price': '₹18,50,000',
      'views': '611',
      'enquiries': '9',
      'featured': true,
      'expiring': false,
      'image': 'assets/images/xray_machine.png',
      'category': 'X-Ray Machines',
      'condition': 'Refurbished',
      'location': 'Bengaluru, Karnataka',
      'description':
          'GE Optima XR220amx digital X-Ray system suitable for clinical imaging.',
      'active': true,
    },
    {
      'label': 'Philips',
      'name': 'Philips Affiniti 70 Ultrasound System',
      'price': '₹22,00,000',
      'views': '933',
      'enquiries': '15',
      'featured': true,
      'expiring': true,
      'image': 'assets/images/ultrasound.png',
      'category': 'Ultrasound',
      'condition': 'Used',
      'location': 'Pune, Maharashtra',
      'description':
          'Philips Affiniti 70 ultrasound system with advanced imaging capabilities.',
      'active': true,
    },
  ];

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _searchController.addListener(_onSearchChanged);
  }

  // ==========================================================
  // SEARCH CHANGE
  // ==========================================================

  void _onSearchChanged() {
    setState(() {
      _searchText = _searchController.text;
    });
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // FILTERED PRODUCTS
  // ==========================================================

  List<Map<String, dynamic>> get _filteredProducts {
    final query = _searchText.trim().toLowerCase();

    return _products.where((product) {
      // ------------------------------------------------------
      // SEARCH
      // ------------------------------------------------------

      final name =
          product['name'].toString().toLowerCase();

      final label =
          product['label'].toString().toLowerCase();

      final category =
          product['category'].toString().toLowerCase();

      final location =
          product['location'].toString().toLowerCase();

      final matchesSearch =
          query.isEmpty ||
          name.contains(query) ||
          label.contains(query) ||
          category.contains(query) ||
          location.contains(query);

      // ------------------------------------------------------
      // FILTER
      // ------------------------------------------------------

      bool matchesFilter = true;

      if (_selectedFilter == 1) {
        matchesFilter =
            product['featured'] == true;
      } else if (_selectedFilter == 2) {
        matchesFilter =
            product['expiring'] == true;
      }

      return matchesSearch && matchesFilter;
    }).toList();
  }

  // ==========================================================
  // FILTER COUNT
  // ==========================================================

  int _filterCount(int index) {
    if (index == 0) {
      return _products.length;
    }

    if (index == 1) {
      return _products
          .where(
            (product) =>
                product['featured'] == true,
          )
          .length;
    }

    if (index == 2) {
      return _products
          .where(
            (product) =>
                product['expiring'] == true,
          )
          .length;
    }

    return 0;
  }

  // ==========================================================
  // SELECT FILTER
  // ==========================================================

  void _selectFilter(int index) {
    setState(() {
      _selectedFilter = index;
    });
  }

  // ==========================================================
  // CLEAR SEARCH
  // ==========================================================

  void _clearSearch() {
    _searchController.clear();

    setState(() {
      _searchText = '';
    });
  }

  // ==========================================================
  // HEADER MENU
  // ==========================================================

  void _openMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const SideMenuScreen(),
      ),
    );
  }

  // ==========================================================
  // CART
  // ==========================================================

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const ShoppingCartScreen(),
      ),
    );
  }

  // ==========================================================
  // NOTIFICATIONS
  // ==========================================================

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final products = _filteredProducts;

    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // HEADER
      // ========================================================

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

      // ========================================================
      // BODY
      // ========================================================

      body: Column(
        children: [
          // ----------------------------------------------------
          // TITLE
          // ----------------------------------------------------

          Padding(
            padding: EdgeInsets.fromLTRB(
              12,
              12,
              12,
              2,
            ),
            child: Align(
              alignment:
                  Alignment.centerLeft,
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
                    'Published Products',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
                ),
            ),
          ),

          // ----------------------------------------------------
          // SUBTITLE
          // ----------------------------------------------------

          const Padding(
            padding:
                EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Align(
              alignment:
                  Alignment.centerLeft,
              child: Text(
                'Your live product listings',
                style: TextStyle(
                  fontSize: 9,
                  color:
                      websiteTextGrey,
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 6,
          ),

          // ====================================================
          // FILTERS
          // ====================================================

          _buildFilters(),

          // ====================================================
          // SEARCH
          // ====================================================

          _buildSearchBar(),

          // ====================================================
          // PRODUCT LIST
          // ====================================================

          Expanded(
            child: products.isEmpty
                ? _emptySearchResult()
                : ListView.builder(
                    padding:
                        const EdgeInsets.only(
                      bottom: 20,
                    ),
                    itemCount:
                        products.length,
                    itemBuilder:
                        (
                      context,
                      index,
                    ) {
                      final product =
                          products[index];

                      return _publishedProduct(
                        product:
                            product,
                      );
                    },
                  ),
          ),
        ],
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }

  // ==========================================================
  // SEARCH BAR
  // ==========================================================

  Widget _buildSearchBar() {
    return Container(
      margin:
          const EdgeInsets.fromLTRB(
        12,
        4,
        12,
        7,
      ),
      height: 38,
      decoration:
          BoxDecoration(
        color:
            websiteLightGrey,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color:
              websiteBorder,
        ),
      ),
      child: TextField(
        controller:
            _searchController,
        textInputAction:
            TextInputAction.search,
        style:
            const TextStyle(
          fontSize: 9,
          color:
              websiteNavy,
        ),
        decoration:
            InputDecoration(
          hintText:
              'Search products',
          hintStyle:
              const TextStyle(
            fontSize: 9,
            color:
                websiteTextGrey,
          ),

          prefixIcon:
              const Icon(
            Icons.search,
            size: 17,
            color:
                websiteTextGrey,
          ),

          suffixIcon:
              _searchText
                      .isNotEmpty
                  ? IconButton(
                      onPressed:
                          _clearSearch,
                      padding:
                          EdgeInsets.zero,
                      icon:
                          const Icon(
                        Icons.close,
                        size: 16,
                        color:
                            websiteTextGrey,
                      ),
                    )
                  : null,

          border:
              InputBorder.none,

          contentPadding:
              const EdgeInsets
                  .symmetric(
            vertical: 11,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // FILTERS
  // ==========================================================

  Widget _buildFilters() {
    return SizedBox(
      height: 35,
      child:
          ListView.builder(
        padding:
            const EdgeInsets
                .symmetric(
          horizontal: 12,
        ),
        scrollDirection:
            Axis.horizontal,
        itemCount:
            _filters.length,
        itemBuilder:
            (
          context,
          index,
        ) {
          final selected =
              _selectedFilter ==
                  index;

          final count =
              _filterCount(index);

          return GestureDetector(
            onTap: () {
              _selectFilter(
                index,
              );
            },
            child:
                AnimatedContainer(
              duration:
                  const Duration(
                milliseconds:
                    180,
              ),
              margin:
                  const EdgeInsets
                      .only(
                right: 6,
              ),
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration:
                  BoxDecoration(
                color: selected
                    ? websiteTeal
                    : websiteLightGrey,
                borderRadius:
                    BorderRadius
                        .circular(
                  15,
                ),
              ),
              child: Text(
                '${_filters[index]} ($count)',
                style:
                    TextStyle(
                  fontSize: 9,
                  fontWeight:
                      FontWeight
                          .w600,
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

  // ==========================================================
  // PRODUCT CARD
  // ==========================================================

  Widget _publishedProduct({
    required Map<String, dynamic>
        product,
  }) {
    final String image =
        product['image']
                ?.toString() ??
            '';

    return InkWell(
      onTap: () {
        _showProductDetails(
          product,
        );
      },
      child: Container(
        margin:
            const EdgeInsets
                .symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding:
            const EdgeInsets.all(
          8,
        ),
        decoration:
            BoxDecoration(
          color: Colors.white,
          border:
              Border.all(
            color:
                websiteBorder,
          ),
          borderRadius:
              BorderRadius.circular(
            8,
          ),
        ),
        child: Row(
          children: [
            // ==================================================
            // PRODUCT IMAGE
            // ==================================================

            _productImage(
              image: image,
              label:
                  product['label']
                      .toString(),
              size: 43,
            ),

            const SizedBox(
              width: 9,
            ),

            // ==================================================
            // PRODUCT DETAILS
            // ==================================================

            Expanded(
              child:
                  Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  Text(
                    product['name']
                        .toString(),
                    maxLines: 2,
                    overflow:
                        TextOverflow
                            .ellipsis,
                    style:
                        const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight
                              .w700,
                      color:
                          websiteNavy,
                    ),
                  ),

                  const SizedBox(
                    height: 3,
                  ),

                  Text(
                    product['price']
                        .toString(),
                    style:
                        const TextStyle(
                      fontSize: 11,
                      fontWeight:
                          FontWeight
                              .w700,
                      color:
                          websiteNavy,
                    ),
                  ),

                  const SizedBox(
                    height: 3,
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons
                            .visibility_outlined,
                        size: 11,
                        color:
                            websiteTextGrey,
                      ),

                      const SizedBox(
                        width: 3,
                      ),

                      Text(
                        product[
                                'views']
                            .toString(),
                        style:
                            const TextStyle(
                          fontSize: 8,
                          color:
                              websiteTextGrey,
                        ),
                      ),

                      const SizedBox(
                        width: 9,
                      ),

                      const Icon(
                        Icons
                            .chat_bubble_outline,
                        size: 10,
                        color:
                            websiteTextGrey,
                      ),

                      const SizedBox(
                        width: 3,
                      ),

                      Text(
                        product[
                                'enquiries']
                            .toString(),
                        style:
                            const TextStyle(
                          fontSize: 8,
                          color:
                              websiteTextGrey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 2,
                  ),

                  Row(
                    children: [
                      const Text(
                        'Active',
                        style:
                            TextStyle(
                          fontSize: 8,
                          color:
                              Colors.green,
                          fontWeight:
                              FontWeight
                                  .w600,
                        ),
                      ),

                      if (product[
                              'featured'] ==
                          true) ...[
                        const SizedBox(
                          width: 7,
                        ),
                        const Text(
                          'Featured',
                          style:
                              TextStyle(
                            fontSize: 7,
                            color:
                                websiteTeal,
                            fontWeight:
                                FontWeight
                                    .w600,
                          ),
                        ),
                      ],

                      if (product[
                              'expiring'] ==
                          true) ...[
                        const SizedBox(
                          width: 7,
                        ),
                        const Text(
                          'Expiring Soon',
                          style:
                              TextStyle(
                            fontSize: 7,
                            color:
                                Colors.orange,
                            fontWeight:
                                FontWeight
                                    .w600,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: 4,
            ),

            const Icon(
              Icons.chevron_right,
              size: 18,
              color:
                  websiteTextGrey,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PRODUCT IMAGE
  // ==========================================================

  Widget _productImage({
    required String image,
    required String label,
    required double size,
  }) {
    return Container(
      width: size,
      height: size,
      alignment:
          Alignment.center,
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
      child: image.isNotEmpty
          ? Image.asset(
              image,
              width: size,
              height: size,
              fit: BoxFit.cover,
              errorBuilder:
                  (
                context,
                error,
                stackTrace,
              ) {
                return _imageFallback(
                  label,
                );
              },
            )
          : _imageFallback(
              label,
            ),
    );
  }

  // ==========================================================
  // IMAGE FALLBACK
  // ==========================================================

  Widget _imageFallback(
    String label,
  ) {
    return Center(
      child: Text(
        label,
        textAlign:
            TextAlign.center,
        style:
            const TextStyle(
          color:
              websiteTeal,
          fontSize: 9,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY SEARCH RESULT
  // ==========================================================

  Widget _emptySearchResult() {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(
          30,
        ),
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            const Icon(
              Icons.search_off,
              size: 40,
              color:
                  websiteTextGrey,
            ),

            const SizedBox(
              height: 10,
            ),

            const Text(
              'No products found',
              style:
                  TextStyle(
                fontSize: 12,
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
              _searchText
                      .isNotEmpty
                  ? 'No products match "$_searchText".'
                  : 'There are no products in this category.',
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                fontSize: 8,
                color:
                    websiteTextGrey,
              ),
            ),

            if (_searchText
                .isNotEmpty) ...[
              const SizedBox(
                height: 10,
              ),

              OutlinedButton(
                onPressed:
                    _clearSearch,
                style:
                    OutlinedButton
                        .styleFrom(
                  foregroundColor:
                      websiteTeal,
                  side:
                      const BorderSide(
                    color:
                        websiteTeal,
                  ),
                ),
                child:
                    const Text(
                  'Clear Search',
                  style:
                      TextStyle(
                    fontSize: 8,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PRODUCT DETAILS
  // ==========================================================

  void _showProductDetails(
    Map<String, dynamic>
        product,
  ) {
    final String image =
        product['image']
                ?.toString() ??
            '';

    showModalBottomSheet(
      context: context,
      backgroundColor:
          Colors.white,
      isScrollControlled:
          true,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(
            16,
          ),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(
              18,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
              children: [
                // ==============================================
                // DRAG HANDLE
                // ==============================================

                Center(
                  child:
                      Container(
                    width: 35,
                    height: 4,
                    decoration:
                        BoxDecoration(
                      color:
                          websiteBorder,
                      borderRadius:
                          BorderRadius
                              .circular(
                        5,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 15,
                ),

                // ==============================================
                // PRODUCT IMAGE
                // ==============================================

                Center(
                  child:
                      Container(
                    width: double
                        .infinity,
                    height: 170,
                    decoration:
                        BoxDecoration(
                      color:
                          websiteLightTeal,
                      borderRadius:
                          BorderRadius
                              .circular(
                        10,
                      ),
                    ),
                    clipBehavior:
                        Clip.antiAlias,
                    child:
                        image.isNotEmpty
                            ? Image.asset(
                                image,
                                fit: BoxFit
                                    .contain,
                                errorBuilder:
                                    (
                                  context,
                                  error,
                                  stackTrace,
                                ) {
                                  return _largeImageFallback(
                                    product[
                                            'label']
                                        .toString(),
                                  );
                                },
                              )
                            : _largeImageFallback(
                                product[
                                        'label']
                                    .toString(),
                              ),
                  ),
                ),

                const SizedBox(
                  height: 14,
                ),

                // ==============================================
                // PRODUCT NAME
                // ==============================================

                Text(
                  product['name']
                      .toString(),
                  style:
                      const TextStyle(
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(
                  height: 7,
                ),

                // ==============================================
                // PRICE
                // ==============================================

                Text(
                  product['price']
                      .toString(),
                  style:
                      const TextStyle(
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(
                  height: 12,
                ),

                // ==============================================
                // PRODUCT INFORMATION
                // ==============================================

                _detailRow(
                  'Category',
                  product[
                          'category']
                      .toString(),
                ),

                _detailRow(
                  'Condition',
                  product[
                          'condition']
                      .toString(),
                ),

                _detailRow(
                  'Location',
                  product[
                          'location']
                      .toString(),
                ),

                _detailRow(
                  'Views',
                  product[
                          'views']
                      .toString(),
                ),

                _detailRow(
                  'Enquiries',
                  product[
                          'enquiries']
                      .toString(),
                ),

                const SizedBox(
                  height: 10,
                ),

                // ==============================================
                // STATUS
                // ==============================================

                Wrap(
                  spacing: 7,
                  runSpacing: 5,
                  children: [
                    _statusChip(
                      'Active',
                      Colors.green,
                    ),

                    if (product[
                            'featured'] ==
                        true)
                      _statusChip(
                        'Featured',
                        websiteTeal,
                      ),

                    if (product[
                            'expiring'] ==
                        true)
                      _statusChip(
                        'Expiring Soon',
                        Colors.orange,
                      ),
                  ],
                ),

                const SizedBox(
                  height: 12,
                ),

                // ==============================================
                // DESCRIPTION
                // ==============================================

                const Text(
                  'Description',
                  style:
                      TextStyle(
                    fontSize: 11,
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
                  product[
                          'description']
                      .toString(),
                  style:
                      const TextStyle(
                    fontSize: 9,
                    height: 1.4,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(
                  height: 18,
                ),

                // ==============================================
                // CLOSE BUTTON
                // ==============================================

                WebsiteBlueButton(
                  text: 'Close',
                  onPressed: () {
                    Navigator.pop(
                      context,
                    );
                  },
                ),

                const SizedBox(
                  height: 5,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================================
  // LARGE IMAGE FALLBACK
  // ==========================================================

  Widget _largeImageFallback(
    String label,
  ) {
    return Center(
      child: Text(
        label,
        style:
            const TextStyle(
          fontSize: 28,
          fontWeight:
              FontWeight.w700,
          color:
              websiteTeal,
        ),
      ),
    );
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _detailRow(
    String title,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 6,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,
        children: [
          SizedBox(
            width: 75,
            child: Text(
              title,
              style:
                  const TextStyle(
                fontSize: 9,
                color:
                    websiteTextGrey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style:
                  const TextStyle(
                fontSize: 9,
                fontWeight:
                    FontWeight.w600,
                color:
                    websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // STATUS CHIP
  // ==========================================================

  Widget _statusChip(
    String text,
    Color color,
  ) {
    return Container(
      padding:
          const EdgeInsets
              .symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration:
          BoxDecoration(
        color: color
            .withValues(
          alpha: 0.10,
        ),
        borderRadius:
            BorderRadius.circular(
          12,
        ),
      ),
      child: Text(
        text,
        style:
            TextStyle(
          fontSize: 8,
          fontWeight:
              FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
