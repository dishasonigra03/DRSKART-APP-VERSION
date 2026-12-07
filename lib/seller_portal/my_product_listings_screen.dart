import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../models/equipment_model.dart';
import '../product_catalogue/product_details_screen.dart';
import '../services/equipment_service.dart';
import '../website/website_widgets.dart';
import 'add_new_product_screen.dart';
import 'edit_product_screen.dart';

class MyProductListingsScreen extends StatefulWidget {
  const MyProductListingsScreen({super.key});

  @override
  State<MyProductListingsScreen> createState() =>
      _MyProductListingsScreenState();
}

class _MyProductListingsScreenState
    extends State<MyProductListingsScreen> {
  int selectedTab = 0;

  // ==========================================================
  // SEARCH CONTROLLER
  // ==========================================================

  final TextEditingController _searchController =
      TextEditingController();

  String searchQuery = '';
  bool isLoading = true;

  // ==========================================================
  // PRODUCTS
  // ==========================================================

  List<_Product> products = [];

  // ==========================================================
  // INIT
  // ==========================================================

  @override
  void initState() {
    super.initState();

    _searchController.addListener(() {
      setState(() {
        searchQuery = _searchController.text.trim();
      });
    });

    _loadMyEquipment();
  }

  Future<void> _loadMyEquipment() async {
    try {
      final list = await EquipmentService.getMyEquipment();
      if (mounted) {
        setState(() {
          if (list.isNotEmpty) {
            products = list.map((item) {
              return _Product(
                id: item.id,
                brand: item.brand.isNotEmpty ? item.brand : 'MedEquip',
                name: item.title,
                price: item.formattedPrice,
                active: item.status.toLowerCase() == 'active',
                draft: item.status.toLowerCase() == 'draft',
                image: item.primaryImageUrl,
                equipment: item,
              );
            }).toList();
          } else {
            products = const [
              _Product(
                brand: 'Siemens',
                name: 'Siemens MAGNETOM Skyra MRI Machine',
                price: '₹1,25,00,000',
                active: true,
                draft: false,
                image: 'assets/images/mri_machine.png',
              ),
              _Product(
                brand: 'Philips',
                name: 'Philips Affiniti 70 Ultrasound System',
                price: '₹22,00,000',
                active: true,
                draft: false,
                image: 'assets/images/ultrasound.png',
              ),
            ];
          }
          isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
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
  // NOTIFICATIONS
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // ADD NEW PRODUCT
  // ==========================================================

  Future<void> _openAddProduct(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AddNewProductScreen(),
      ),
    );
    if (result == true) {
      _loadMyEquipment();
    }
  }

  // ==========================================================
  // FILTER PRODUCTS
  // ==========================================================

  List<_Product> _getVisibleProducts() {
    final query = searchQuery.toLowerCase();

    return products.where((product) {
      // --------------------------------------------------------
      // TAB FILTER
      // --------------------------------------------------------

      bool matchesTab;

      if (selectedTab == 0) {
        matchesTab = true;
      } else if (selectedTab == 1) {
        matchesTab =
            product.active && !product.draft;
      } else if (selectedTab == 2) {
        matchesTab =
            !product.active && !product.draft;
      } else if (selectedTab == 3) {
        matchesTab = product.draft;
      } else {
        matchesTab = true;
      }

      if (!matchesTab) {
        return false;
      }

      // --------------------------------------------------------
      // SEARCH FILTER
      // --------------------------------------------------------

      if (query.isEmpty) {
        return true;
      }

      final name =
          product.name.toLowerCase();

      final brand =
          product.brand.toLowerCase();

      final price =
          product.price.toLowerCase();

      return name.contains(query) ||
          brand.contains(query) ||
          price.contains(query);
    }).toList();
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final visibleProducts =
        _getVisibleProducts();

    return Scaffold(
      backgroundColor: Colors.white,

      // ========================================================
      // APP BAR
      // ========================================================

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        titleSpacing: 0,

        // ======================================================
        // BACK BUTTON + TITLE
        // ======================================================

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 16,
            color: Colors.black87,
          ),
        ),

        title: const Text(
          'My Product Listings',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),

        // ======================================================
        // NOTIFICATION
        // ======================================================

        actions: [
          IconButton(
            onPressed: () {
              _openNotifications(context);
            },
            icon: const Icon(
              Icons.notifications_none,
              size: 21,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 4),
        ],

        bottom: const PreferredSize(
          preferredSize:
              Size.fromHeight(1),
          child: Divider(
            height: 1,
            color: websiteBorder,
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: Column(
        children: [
          // ======================================================
          // TABS
          // ======================================================

          _tabs(),

          // ======================================================
          // SEARCH
          // ======================================================

          Container(
            height: 34,
            margin: const EdgeInsets.fromLTRB(
              10,
              2,
              10,
              5,
            ),
            padding:
                const EdgeInsets.symmetric(
              horizontal: 9,
            ),
            decoration: BoxDecoration(
              color: websiteLightGrey,
              borderRadius:
                  BorderRadius.circular(6),
              border: Border.all(
                color: websiteBorder,
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.search,
                  size: 15,
                  color: websiteTextGrey,
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: TextField(
                    controller:
                        _searchController,
                    textInputAction:
                        TextInputAction.search,
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteNavy,
                    ),
                    decoration:
                        const InputDecoration(
                      hintText:
                          'Search products',
                      hintStyle:
                          TextStyle(
                        fontSize: 8,
                        color:
                            websiteTextGrey,
                      ),
                      border:
                          InputBorder.none,
                      isDense: true,
                      contentPadding:
                          EdgeInsets.zero,
                    ),
                  ),
                ),

                // ------------------------------------------------
                // CLEAR SEARCH
                // ------------------------------------------------

                if (searchQuery.isNotEmpty)
                  GestureDetector(
                    onTap: () {
                      _searchController
                          .clear();
                    },
                    child: const Padding(
                      padding:
                          EdgeInsets.all(2),
                      child: Icon(
                        Icons.close,
                        size: 14,
                        color:
                            websiteTextGrey,
                      ),
                    ),
                  )
                else
                  const Icon(
                    Icons.search,
                    size: 14,
                    color:
                        websiteTextGrey,
                  ),
              ],
            ),
          ),

          // ======================================================
          // PRODUCTS + ADD PRODUCT
          // ======================================================

          Expanded(
            child: visibleProducts.isEmpty
                ? _emptySearchResult()
                : ListView.builder(
                    padding: EdgeInsets.zero,
                    itemCount:
                        visibleProducts.length + 1,
                    itemBuilder:
                        (context, index) {
                      // ------------------------------------------
                      // PRODUCT ITEMS
                      // ------------------------------------------

                      if (index <
                          visibleProducts.length) {
                        final product =
                            visibleProducts[index];

                        return _productItem(
                          product,
                        );
                      }

                      // ------------------------------------------
                      // ADD NEW PRODUCT
                      // Directly below last product
                      // ------------------------------------------

                      return Padding(
                        padding:
                            const EdgeInsets.fromLTRB(
                          10,
                          10,
                          10,
                          10,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 35,
                          child: ElevatedButton(
                            onPressed: () {
                              _openAddProduct(
                                context,
                              );
                            },
                            style:
                                ElevatedButton.styleFrom(
                              backgroundColor:
                                  websiteNavy,
                              foregroundColor:
                                  Colors.white,
                              elevation: 0,
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                  7,
                                ),
                              ),
                            ),
                            child: const Text(
                              '+ Add New Product',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ========================================================
      // WEBSITE BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }

  // ==========================================================
  // EMPTY SEARCH RESULT
  // ==========================================================

  Widget _emptySearchResult() {
    return Center(
      child: Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          const Icon(
            Icons.search_off,
            size: 28,
            color: websiteTextGrey,
          ),
          const SizedBox(height: 7),
          Text(
            searchQuery.isNotEmpty
                ? 'No products found'
                : 'No products available',
            style: const TextStyle(
              fontSize: 9,
              color: websiteTextGrey,
            ),
          ),
          if (searchQuery.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              'Try another product name or brand',
              style: const TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),
          ],
        ],
      ),
    );
  }

  // ==========================================================
  // TABS
  // ==========================================================

  Widget _tabs() {
    final allCount = products.length;

    final activeCount = products
        .where(
          (product) =>
              product.active &&
              !product.draft,
        )
        .length;

    final inactiveCount = products
        .where(
          (product) =>
              !product.active &&
              !product.draft,
        )
        .length;

    final draftCount = products
        .where(
          (product) => product.draft,
        )
        .length;

    final tabs = [
      'All ($allCount)',
      'Active ($activeCount)',
      'Inactive ($inactiveCount)',
      'Drafts ($draftCount)',
    ];

    return SizedBox(
      height: 39,
      child: ListView.builder(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        scrollDirection:
            Axis.horizontal,
        itemCount: tabs.length,
        itemBuilder:
            (context, index) {
          final selected =
              selectedTab == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedTab = index;
              });
            },
            child: Container(
              margin:
                  const EdgeInsets.only(
                right: 7,
                top: 7,
                bottom: 5,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
              ),
              alignment:
                  Alignment.center,
              decoration:
                  BoxDecoration(
                color: selected
                    ? websiteTeal
                    : websiteLightGrey,
                borderRadius:
                    BorderRadius.circular(
                  13,
                ),
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  fontSize: 7,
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
    );
  }

  // ==========================================================
  // PRODUCT ITEM
  // ==========================================================

  Widget _productItem(
    _Product product,
  ) {
    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration:
          const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: websiteBorder,
            width: .8,
          ),
        ),
      ),
      child: Row(
        children: [
          // ====================================================
          // PRODUCT IMAGE
          // ====================================================

          Container(
            width: 42,
            height: 42,
            clipBehavior:
                Clip.antiAlias,
            decoration:
                BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(
                7,
              ),
            ),
            child: product.image.startsWith('http://') || product.image.startsWith('https://')
                ? Image.network(
                    product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Text(
                        product.brand,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 8,
                          fontWeight: FontWeight.bold,
                          color: websiteTeal,
                        ),
                      ),
                    ),
                  )
                : Image.asset(
                    product.image,
                    fit: BoxFit.cover,
                    errorBuilder: (
                      context,
                      error,
                      stackTrace,
                    ) {
                      return Center(
                        child: Text(
                          product.brand,
                          textAlign:
                              TextAlign.center,
                          style:
                              const TextStyle(
                            fontSize: 8,
                            fontWeight:
                                FontWeight.bold,
                            color:
                                websiteTeal,
                          ),
                        ),
                      );
                    },
                  ),
          ),

          const SizedBox(width: 9),

          // ====================================================
          // PRODUCT DETAILS
          // ====================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 2,
                  overflow:
                      TextOverflow.ellipsis,
                  style:
                      const TextStyle(
                    fontSize: 8,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  product.price,
                  style:
                      const TextStyle(
                    fontSize: 9,
                    fontWeight:
                        FontWeight.bold,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                Container(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration:
                      BoxDecoration(
                    color: product.draft
                        ? const Color(
                            0xFFFFF3CD,
                          )
                        : product.active
                            ? const Color(
                                0xFFE5F5E9,
                              )
                            : const Color(
                                0xFFFFE6E6,
                              ),
                    borderRadius:
                        BorderRadius
                            .circular(
                      7,
                    ),
                  ),
                  child: Text(
                    product.draft
                        ? 'Draft'
                        : product.active
                            ? 'Active'
                            : 'Inactive',
                    style:
                        TextStyle(
                      fontSize: 6,
                      fontWeight:
                          FontWeight.w600,
                      color: product.draft
                          ? Colors.orange
                              .shade800
                          : product.active
                              ? Colors.green
                                  .shade700
                              : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // MORE MENU
          // ====================================================

          IconButton(
            onPressed: () {
              _showMenu(product);
            },
            padding:
                EdgeInsets.zero,
            constraints:
                const BoxConstraints(
              minWidth: 25,
            ),
            icon: const Icon(
              Icons.more_vert,
              size: 17,
              color:
                  websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PRODUCT MENU
  // ==========================================================

  void _showMenu(
    _Product product,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(15),
        ),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(
                  Icons.edit_outlined,
                  color: websiteNavy,
                ),
                title: const Text(
                  'Edit Product',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  _openEditProduct(product);
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.visibility_outlined,
                  color: websiteNavy,
                ),
                title: const Text(
                  'View Product',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  _openViewProduct(product);
                },
              ),

              ListTile(
                leading: const Icon(
                  Icons.delete_outline,
                  color: Colors.red,
                ),
                title: const Text(
                  'Delete Product',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.red,
                  ),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  _confirmDelete(product);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _openEditProduct(_Product product) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditProductScreen(
          equipment: product.equipment,
          product: ProductDraft(
            category: product.equipment?.category ?? 'Imaging Equipment',
            subCategory: product.equipment?.model ?? '',
            productName: product.name,
            brand: product.brand,
            model: product.equipment?.model ?? '',
            condition: product.equipment?.condition ?? 'Used',
            images: [product.image],
          ),
        ),
      ),
    );

    if (result == true) {
      _loadMyEquipment();
    }
  }

  void _openViewProduct(_Product product) {
    final location = [product.equipment?.city, product.equipment?.state]
        .where((s) => s != null && s.isNotEmpty)
        .join(', ');

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsScreen(
          equipmentId: product.id,
          productName: product.name,
          category: product.equipment?.category ?? 'Medical Equipment',
          location: location.isNotEmpty ? location : 'India',
          price: product.price,
          image: product.image,
          shortName: '${product.brand} ${product.equipment?.model ?? ''}'.trim(),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(_Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Delete Equipment Listing',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: websiteNavy,
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${product.name}"? This listing will be archived.',
          style: const TextStyle(
            fontSize: 11,
            color: websiteNavy,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx, false),
            child: const Text(
              'Cancel',
              style: TextStyle(color: websiteTextGrey, fontSize: 11),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogCtx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        if (product.id != null) {
          await EquipmentService.deleteEquipment(product.id);
        }
        setState(() {
          products.removeWhere(
            (p) => p == product || (p.id != null && p.id == product.id),
          );
        });
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Equipment listing deleted successfully',
                style: TextStyle(fontSize: 11),
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
        _loadMyEquipment();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Failed to delete: $e',
                style: const TextStyle(fontSize: 11),
              ),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }
}

// ============================================================
// PRODUCT MODEL
// ============================================================

class _Product {
  final dynamic id;
  final String brand;
  final String name;
  final String price;
  final bool active;
  final bool draft;
  final String image;
  final EquipmentModel? equipment;

  const _Product({
    this.id,
    required this.brand,
    required this.name,
    required this.price,
    required this.active,
    required this.draft,
    required this.image,
    this.equipment,
  });
}
