import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

import 'package:drskart/seller_portal/add_new_product_screen.dart';
import 'package:drskart/seller_portal/published_products_screen.dart';

class DraftProductsScreen extends StatefulWidget {
  const DraftProductsScreen({super.key});

  @override
  State<DraftProductsScreen> createState() =>
      _DraftProductsScreenState();
}

class _DraftProductsScreenState
    extends State<DraftProductsScreen> {
  // ==========================================================
  // SELECTED TAB
  // ==========================================================

  int _selectedTab = 0;

  // ==========================================================
  // SEARCH CONTROLLER
  // ==========================================================

  final TextEditingController _searchController =
      TextEditingController();

  // ==========================================================
  // DRAFT PRODUCTS
  // ==========================================================

  final List<Map<String, dynamic>> _draftProducts = [
    {
      'initials': 'LED',
      'name': 'Surgical LED Light OT Light',
      'edited': '12 May 2024',
      'date': DateTime(2024, 5, 12),
      'image': 'assets/images/anesthesia_ventilator.png',
    },
    {
      'initials': 'Cath',
      'name': 'Cath Lab System CE Inova IGS 530',
      'edited': '10 May 2024',
      'date': DateTime(2024, 5, 10),
      'image': 'assets/images/philips_cath_lab.png',
    },
    {
      'initials': 'Monitor',
      'name': 'Patient Monitor Philips IntelliVue MX750',
      'edited': '09 May 2024',
      'date': DateTime(2024, 5, 9),
      'image': 'assets/images/patient_monitor.png',
    },
    {
      'initials': 'ECG',
      'name': 'ECG Machine BPL CardiCare',
      'edited': '08 May 2024',
      'date': DateTime(2024, 5, 8),
      'image': 'assets/images/ECG_Cardiograph.png',
    },
    {
      'initials': 'X-Ray',
      'name': 'Digital X-Ray Machine',
      'edited': '06 May 2024',
      'date': DateTime(2024, 5, 6),
      'image': 'assets/images/xray_machine.png',
    },
    {
      'initials': 'Vent',
      'name': 'Hamilton C6 Ventilator Machine',
      'edited': '04 May 2024',
      'date': DateTime(2024, 5, 4),
      'image': 'assets/images/anesthesia_ventilator.png',
    },
  ];

  // ==========================================================
  // SEARCH TEXT
  // ==========================================================

  String _searchText = '';

  // ==========================================================
  // FILTERED DRAFTS
  // ==========================================================

  List<Map<String, dynamic>> get _filteredDrafts {
    List<Map<String, dynamic>> result =
        List<Map<String, dynamic>>.from(
      _draftProducts,
    );

    // --------------------------------------------------------
    // SEARCH FILTER
    // --------------------------------------------------------

    if (_searchText.trim().isNotEmpty) {
      final query =
          _searchText.trim().toLowerCase();

      result = result.where((draft) {
        final name =
            draft['name'].toString().toLowerCase();

        final initials =
            draft['initials'].toString().toLowerCase();

        return name.contains(query) ||
            initials.contains(query);
      }).toList();
    }

    // --------------------------------------------------------
    // RECENTLY EDITED
    // --------------------------------------------------------

    if (_selectedTab == 1) {
      result.sort(
        (a, b) =>
            (b['date'] as DateTime)
                .compareTo(a['date'] as DateTime),
      );
    }

    return result;
  }

  // ==========================================================
  // INIT STATE
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        _searchText =
            _searchController.text;
      });
    });
  }

  // ==========================================================
  // DISPOSE
  // ==========================================================

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ==========================================================
  // OPEN CREATE NEW PRODUCT
  // ==========================================================

  void _openSellPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const AddNewProductScreen(),
      ),
    );
  }

  // ==========================================================
  // OPEN PUBLISHED PRODUCTS
  // ==========================================================

  void _openPublishedProducts() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const PublishedProductsScreen(),
      ),
    );
  }

  // ==========================================================
  // SELECT TAB
  // ==========================================================

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final drafts = _filteredDrafts;

    return Scaffold(
      backgroundColor: Colors.white,

      // ======================================================
      // HEADER
      // ======================================================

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

      // ======================================================
      // BODY
      // ======================================================

      body: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // --------------------------------------------------
          // TITLE
          // --------------------------------------------------

          Padding(
            padding: EdgeInsets.fromLTRB(
              12,
              12,
              12,
              2,
            ),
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
                  'Draft Products',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
              ),
          ),

          // --------------------------------------------------
          // SUBTITLE
          // --------------------------------------------------

          const Padding(
            padding:
                EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Text(
              'Products saved as drafts',
              style: TextStyle(
                fontSize: 10,
                color: websiteTextGrey,
              ),
            ),
          ),

          // ==================================================
          // SEARCH
          // ==================================================

          Padding(
            padding:
                const EdgeInsets.only(
              top: 7,
            ),
            child: _searchBar(),
          ),

          // ==================================================
          // TABS
          // ==================================================

          _buildTabs(),

          const SizedBox(height: 5),

          // ==================================================
          // DRAFT LIST
          // ==================================================

          Expanded(
            child: drafts.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding:
                        const EdgeInsets.only(
                      top: 2,
                      bottom: 20,
                    ),
                    itemCount:
                        drafts.length + 1,
                    itemBuilder:
                        (context, index) {
                      // ------------------------------------------------
                      // CREATE NEW PRODUCT BUTTON
                      // ------------------------------------------------

                      if (index ==
                          drafts.length) {
                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            top: 12,
                            left: 12,
                            right: 12,
                          ),
                          child:
                              WebsiteBlueButton(
                            text:
                                '+ Create New Product',
                            onPressed:
                                _openSellPage,
                          ),
                        );
                      }

                      final draft =
                          drafts[index];

                      return _draftProduct(
                        initials:
                            draft['initials']
                                .toString(),
                        name:
                            draft['name']
                                .toString(),
                        edited:
                            'Last edited: ${draft['edited']}',
                        image:
                            draft['image']
                                ?.toString() ??
                            '',
                      );
                    },
                  ),
          ),
        ],
      ),

      // ======================================================
      // BOTTOM NAVIGATION
      // ======================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }

  // ==========================================================
  // SEARCH BAR
  // ==========================================================

  Widget _searchBar() {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      height: 36,
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: TextField(
        controller:
            _searchController,
        style: const TextStyle(
          fontSize: 9,
          color: websiteNavy,
        ),
        decoration:
            InputDecoration(
          hintText:
              'Search draft products',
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
              _searchText.isNotEmpty
                  ? IconButton(
                      padding:
                          EdgeInsets.zero,
                      icon:
                          const Icon(
                        Icons.close,
                        size: 15,
                        color:
                            websiteTextGrey,
                      ),
                      onPressed: () {
                        _searchController
                            .clear();
                      },
                    )
                  : null,

          border:
              InputBorder.none,

          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 9,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // TABS
  // ==========================================================

  Widget _buildTabs() {
    final tabs = [
      'All Drafts (${_draftProducts.length})',
      'Recently Edited',
    ];

    return Padding(
      padding:
          const EdgeInsets.only(
        left: 12,
        right: 12,
        top: 7,
      ),
      child: Row(
        children:
            List.generate(
          tabs.length,
          (index) {
            final bool selected =
                _selectedTab == index;

            return GestureDetector(
              onTap: () {
                _selectTab(index);
              },
              child:
                  AnimatedContainer(
                duration:
                    const Duration(
                  milliseconds: 180,
                ),
                margin:
                    const EdgeInsets.only(
                  right: 7,
                ),
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration:
                    BoxDecoration(
                  color: selected
                      ? websiteTeal
                      : websiteLightGrey,
                  borderRadius:
                      BorderRadius.circular(
                    15,
                  ),
                ),
                child: Text(
                  tabs[index],
                  style:
                      TextStyle(
                    fontSize: 9,
                    fontWeight:
                        FontWeight.w600,
                    color: selected
                        ? Colors.white
                        : websiteTextGrey,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // ==========================================================
  // DRAFT PRODUCT CARD
  // ==========================================================

  Widget _draftProduct({
    required String initials,
    required String name,
    required String edited,
    required String image,
  }) {
    return Container(
      margin:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 4,
      ),
      padding:
          const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // ==================================================
          // PRODUCT IMAGE
          // ==================================================

          Container(
            width: 43,
            height: 43,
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

            // ------------------------------------------------
            // IMAGE WITH FALLBACK
            // ------------------------------------------------

            child: image.isNotEmpty
                ? Image.asset(
                    image,
                    width: 43,
                    height: 43,
                    fit: BoxFit.cover,

                    // ----------------------------------------
                    // IF IMAGE DOES NOT EXIST
                    // ----------------------------------------

                    errorBuilder:
                        (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return _initialsPlaceholder(
                        initials,
                      );
                    },
                  )
                : _initialsPlaceholder(
                    initials,
                  ),
          ),

          const SizedBox(
            width: 9,
          ),

          // ==================================================
          // DETAILS
          // ==================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow:
                      TextOverflow.ellipsis,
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
                  height: 3,
                ),

                Text(
                  edited,
                  style:
                      const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(
            width: 5,
          ),

          // ==================================================
          // CONTINUE
          // ==================================================

          OutlinedButton(
            onPressed:
                _openPublishedProducts,
            style:
                OutlinedButton.styleFrom(
              foregroundColor:
                  websiteTeal,
              side:
                  const BorderSide(
                color:
                    websiteTeal,
              ),
              minimumSize:
                  const Size(
                55,
                30,
              ),
              padding:
                  const EdgeInsets
                      .symmetric(
                horizontal: 8,
              ),
              shape:
                  RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(
                  6,
                ),
              ),
            ),
            child:
                const Text(
              'Continue',
              style:
                  TextStyle(
                fontSize: 8,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // IMAGE FALLBACK
  // ==========================================================

  Widget _initialsPlaceholder(
    String initials,
  ) {
    return Center(
      child: Text(
        initials,
        textAlign:
            TextAlign.center,
        style:
            const TextStyle(
          color: websiteTeal,
          fontSize: 9,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 30,
        ),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inventory_2_outlined,
              size: 40,
              color:
                  websiteTextGrey,
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              _searchText.isNotEmpty
                  ? 'No drafts found'
                  : 'No draft products',
              style:
                  const TextStyle(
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
              _searchText.isNotEmpty
                  ? 'Try searching with another product name.'
                  : 'Create a product and save it as a draft.',
              textAlign:
                  TextAlign.center,
              style:
                  const TextStyle(
                fontSize: 8,
                color:
                    websiteTextGrey,
              ),
            ),

            const SizedBox(
              height: 14,
            ),

            OutlinedButton(
              onPressed:
                  _openSellPage,
              style:
                  OutlinedButton.styleFrom(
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
                '+ Create Product',
                style:
                    TextStyle(
                  fontSize: 8,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
