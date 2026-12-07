import 'package:flutter/material.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'website_widgets.dart';
import 'side_menu_screen.dart';
class FiltersScreen extends StatefulWidget {
  final String? searchQuery;

  const FiltersScreen({
    super.key,
    this.searchQuery,
  });

  @override
  State<FiltersScreen> createState() =>
      _FiltersScreenState();
}

class _FiltersScreenState
    extends State<FiltersScreen> {
  // ==================================================
  // FILTER VALUES
  // ==================================================

  RangeValues priceRange =
      const RangeValues(0, 20000000);

  String condition = 'All';

  String selectedCategory = 'All Categories';

  final TextEditingController locationController =
      TextEditingController();

  final TextEditingController brandController =
      TextEditingController();

  // ==================================================
  // CATEGORIES
  // ==================================================

  final List<String> categories = [
    'All Categories',
    'MRI Machine',
    'X-Ray Machine',
    'Ultrasound',
    'Patient Monitor',
    'Ventilator',
    'ECG Machine',
    'CT Scanner',
    'Surgical Equipment',
  ];

  // ==================================================
  // RESET FILTERS
  // ==================================================

  void _resetFilters() {
    setState(() {
      priceRange =
          const RangeValues(0, 20000000);

      condition = 'All';

      selectedCategory =
          'All Categories';

      locationController.clear();

      brandController.clear();
    });
  }

  // ==================================================
  // APPLY FILTERS
  // ==================================================

  void _applyFilters() {
    Navigator.pop(
      context,
      {
        'minPrice': priceRange.start,
        'maxPrice': priceRange.end,
        'condition': condition,
        'location':
            locationController.text.trim(),
        'brand':
            brandController.text.trim(),
        'category': selectedCategory,
      },
    );
  }

  // ==================================================
  // DISPOSE
  // ==================================================

  @override
  void dispose() {
    locationController.dispose();
    brandController.dispose();
    super.dispose();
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

      // ==================================================
      // BODY
      // ==================================================

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // ==========================================
            // FILTER TITLE
            // ==========================================

            Row(
              children: [

                const Text(
                  'Filters',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const Spacer(),

                TextButton(
                  onPressed: _resetFilters,
                  child: const Text(
                    'Reset',
                    style: TextStyle(
                      fontSize: 9,
                      color: websiteTeal,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // ==========================================
            // PRICE RANGE
            // ==========================================

            const Text(
              'Price Range',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 5),

            Row(
              children: [

                Text(
                  '₹${_formatPrice(priceRange.start)}',
                  style: const TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),

                const Spacer(),

                Text(
                  '₹${_formatPrice(priceRange.end)}',
                  style: const TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),

            RangeSlider(
              values: priceRange,
              min: 0,
              max: 20000000,
              divisions: 100,

              activeColor:
                  websiteTeal,

              inactiveColor:
                  websiteBorder,

              onChanged: (values) {
                setState(() {
                  priceRange = values;
                });
              },
            ),

            const SizedBox(height: 5),

            // ==========================================
            // LOCATION
            // ==========================================

            const Text(
              'Location',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 6),

            _textInput(
              controller:
                  locationController,
              hint:
                  'Enter city or state',
              icon:
                  Icons.location_on_outlined,
            ),

            const SizedBox(height: 15),

            // ==========================================
            // BRAND
            // ==========================================

            const Text(
              'Brand',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 6),

            _textInput(
              controller:
                  brandController,
              hint:
                  'Search brand',
              icon:
                  Icons.business_outlined,
            ),

            const SizedBox(height: 15),

            // ==========================================
            // CONDITION
            // ==========================================

            const Text(
              'Condition',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 7),

            Wrap(
              spacing: 6,
              runSpacing: 6,

              children: [
                'All',
                'New',
                'Used',
                'Refurbished',
              ].map((item) {

                final selected =
                    condition == item;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      condition = item;
                    });
                  },

                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),

                    decoration:
                        BoxDecoration(
                      color: selected
                          ? websiteBlue
                          : Colors.white,

                      borderRadius:
                          BorderRadius.circular(
                        6,
                      ),

                      border:
                          Border.all(
                        color:
                            websiteBorder,
                      ),
                    ),

                    child: Text(
                      item,

                      style: TextStyle(
                        fontSize: 8,
                        fontWeight:
                            FontWeight.w600,

                        color: selected
                            ? Colors.white
                            : websiteNavy,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 18),

            // ==========================================
            // EQUIPMENT CATEGORY
            // ==========================================

            const Text(
              'Equipment Category',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 7),

            GestureDetector(
              onTap: () {
                _showCategoryBottomSheet();
              },

              child: Container(
                height: 40,

                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 12,
                ),

                decoration:
                    BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                    7,
                  ),

                  border:
                      Border.all(
                    color:
                        websiteBorder,
                  ),
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: Text(
                        selectedCategory,

                        style:
                            const TextStyle(
                          fontSize: 9,
                          color:
                              websiteNavy,
                        ),
                      ),
                    ),

                    const Icon(
                      Icons
                          .keyboard_arrow_down,
                      size: 17,
                      color:
                          websiteTextGrey,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // ==========================================
            // BUTTONS
            // ==========================================

            Row(
              children: [

                // CLEAR ALL
                Expanded(
                  child:
                      OutlinedButton(
                    onPressed:
                        _resetFilters,

                    style:
                        OutlinedButton
                            .styleFrom(
                      minimumSize:
                          const Size(
                        0,
                        42,
                      ),

                      side:
                          const BorderSide(
                        color:
                            websiteBorder,
                      ),

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          7,
                        ),
                      ),
                    ),

                    child:
                        const Text(
                      'Clear All',

                      style:
                          TextStyle(
                        fontSize: 10,
                        color:
                            websiteNavy,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // APPLY FILTERS
                Expanded(
                  child:
                      WebsiteBlueButton(
                    text:
                        'Apply Filters',

                    onPressed:
                        _applyFilters,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),

      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }

  // ==================================================
  // TEXT INPUT
  // ==================================================

  Widget _textInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {
    return Container(
      height: 40,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
      ),

      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(7),

        border: Border.all(
          color: websiteBorder,
        ),
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 16,
            color: websiteTextGrey,
          ),

          const SizedBox(width: 7),

          Expanded(
            child: TextField(
              controller:
                  controller,

              decoration:
                  InputDecoration(
                hintText:
                    hint,

                hintStyle:
                    const TextStyle(
                  fontSize: 9,
                  color:
                      websiteTextGrey,
                ),

                border:
                    InputBorder.none,

                isDense: true,

                contentPadding:
                    EdgeInsets.zero,
              ),

              style:
                  const TextStyle(
                fontSize: 9,
                color:
                    websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // CATEGORY BOTTOM SHEET
  // ==================================================

  void _showCategoryBottomSheet() {
    showModalBottomSheet(
      context: context,

      backgroundColor:
          Colors.white,

      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),

      builder: (context) {

        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(
              16,
            ),

            child: Column(
              mainAxisSize:
                  MainAxisSize.min,

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                const Text(
                  'Select Category',

                  style:
                      TextStyle(
                    fontSize: 15,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(height: 10),

                ...categories.map(
                  (category) {

                    final selected =
                        selectedCategory ==
                            category;

                    return ListTile(
                      dense: true,

                      contentPadding:
                          EdgeInsets.zero,

                      title: Text(
                        category,

                        style:
                            TextStyle(
                          fontSize: 10,
                          color:
                              websiteNavy,
                          fontWeight:
                              selected
                                  ? FontWeight
                                      .w700
                                  : FontWeight
                                      .w400,
                        ),
                      ),

                      trailing:
                          selected
                              ? const Icon(
                                  Icons.check,
                                  size: 18,
                                  color:
                                      websiteTeal,
                                )
                              : null,

                      onTap: () {

                        setState(() {
                          selectedCategory =
                              category;
                        });

                        Navigator.pop(
                          context,
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==================================================
  // PRICE FORMAT
  // ==================================================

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
}