import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class RejectedListingsScreen extends StatefulWidget {
  const RejectedListingsScreen({super.key});

  @override
  State<RejectedListingsScreen> createState() =>
      _RejectedListingsScreenState();
}

class _RejectedListingsScreenState
    extends State<RejectedListingsScreen> {
  // ==========================================================
  // SELECTED TAB
  // ==========================================================

  int _selectedTab = 0;

  // ==========================================================
  // REJECTED LISTINGS DATA
  // ==========================================================

  final List<Map<String, dynamic>> _listings = [
    {
      'id': 'LIST1001',
      'label': 'Hitachi',
      'name': 'Hitachi Airis Elite 0.3T MRI Machine',
      'date': '12 May 2024',
      'reason': 'Low quality images',
      'status': 'Need Action',
      'image': 'assets/images/mri_machine.png',
    },
    {
      'id': 'LIST1002',
      'label': 'Table',
      'name': 'Surgical Table Electric Mindray HyBase 3000',
      'date': '09 May 2024',
      'reason': 'Missing documents',
      'status': 'Need Action',
      'image': 'assets/images/philips_cath_lab.png',
    },
    {
      'id': 'LIST1003',
      'label': 'Vent',
      'name': 'Ventilator Machine Hamilton C6',
      'date': '05 May 2024',
      'reason': 'Invalid certificate',
      'status': 'Resolved',
      'image': 'assets/images/anesthesia_ventilator.png',
    },
  ];

  // ==========================================================
  // TABS
  // ==========================================================

  final List<String> _tabs = [
    'All',
    'Need Action',
    'Resolved',
  ];

  // ==========================================================
  // FILTER LISTINGS
  // ==========================================================

  List<Map<String, dynamic>> get _filteredListings {
    if (_selectedTab == 0) {
      return _listings;
    }

    final selectedStatus = _tabs[_selectedTab];

    return _listings.where((listing) {
      return listing['status'] == selectedStatus;
    }).toList();
  }

  // ==========================================================
  // COUNT
  // ==========================================================

  int _countForStatus(String status) {
    return _listings.where((listing) {
      return listing['status'] == status;
    }).length;
  }

  // ==========================================================
  // TAB LABEL
  // ==========================================================

  String _tabLabel(int index) {
    if (index == 0) {
      return 'All (${_listings.length})';
    }

    final status = _tabs[index];

    return '$status (${_countForStatus(status)})';
  }

  // ==========================================================
  // CHANGE TAB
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
    final listings = _filteredListings;

    return Scaffold(
      backgroundColor: websiteLightGrey,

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

      // ========================================================
      // BODY
      // ========================================================

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // PAGE TITLE
          // ====================================================

          Padding(
            padding: const EdgeInsets.fromLTRB(
              12,
              12,
              12,
              0,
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
                  'Rejected Listings',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
          ),

          // ====================================================
          // SPACE BETWEEN HEADING AND TABS
          // ====================================================

          const SizedBox(height: 15),

          // ====================================================
          // TABS - LEFT ALIGNED
          // ====================================================

          _buildTabs(),

          // ====================================================
          // SPACE BETWEEN TABS AND CONTENT
          // ====================================================

          const SizedBox(height: 15),

          // ====================================================
          // WARNING
          // ====================================================

          if (_selectedTab != 2) ...[
            _buildWarning(),
            const SizedBox(height: 14),
          ],

          // ====================================================
          // LISTINGS
          // ====================================================

          Expanded(
            child: listings.isEmpty
                ? _emptyListings()
                : ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 20,
                    ),
                    itemCount: listings.length + 1,
                    itemBuilder: (context, index) {
                      // ----------------------------------------
                      // VIEW GUIDELINES
                      // ----------------------------------------

                      if (index == listings.length) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(
                            12,
                            8,
                            12,
                            0,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 42,
                            child: ElevatedButton(
                              onPressed: _showGuidelines,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: websiteNavy,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(7),
                                ),
                              ),
                              child: const Text(
                                'View Guidelines',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      final listing = listings[index];

                      return _rejectedProduct(listing);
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
  // TABS
  // ==========================================================

  Widget _buildTabs() {
    return Padding(
      padding: const EdgeInsets.only(
        left: 12,
        right: 12,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: List.generate(
              _tabs.length,
              (index) {
                final selected = _selectedTab == index;

                return GestureDetector(
                  onTap: () {
                    _selectTab(index);
                  },
                  child: AnimatedContainer(
                    duration:
                        const Duration(milliseconds: 180),
                    margin: const EdgeInsets.only(
                      right: 7,
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? websiteTeal
                          : Colors.white,
                      borderRadius:
                          BorderRadius.circular(15),
                      border: Border.all(
                        color: selected
                            ? websiteTeal
                            : websiteBorder,
                      ),
                    ),
                    child: Text(
                      _tabLabel(index),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                        color: selected
                            ? Colors.white
                            : websiteNavy,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // WARNING
  // ==========================================================

  Widget _buildWarning() {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.red.withValues(alpha: .07),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: Colors.red.withValues(alpha: .15),
        ),
      ),
      child: const Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: Colors.red,
            size: 17,
          ),
          SizedBox(width: 7),
          Expanded(
            child: Text(
              'Please update the details as per our guidelines and resubmit.',
              style: TextStyle(
                color: Colors.red,
                fontSize: 9,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // REJECTED PRODUCT
  // ==========================================================

  Widget _rejectedProduct(
    Map<String, dynamic> listing,
  ) {
    final String status = listing['status'];

    final bool needsAction =
        status == 'Need Action';

    final String image =
        listing['image'] ?? '';

    return InkWell(
      onTap: () {
        _showListingDetails(listing);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 4,
        ),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: websiteBorder,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            // ==================================================
            // PRODUCT IMAGE
            // ==================================================

            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius:
                    BorderRadius.circular(7),
              ),
              clipBehavior: Clip.antiAlias,
              child: image.isNotEmpty
                  ? Image.asset(
                      image,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error, stackTrace) {
                        return _productLabel(listing);
                      },
                    )
                  : _productLabel(listing),
            ),

            const SizedBox(width: 9),

            // ==================================================
            // PRODUCT DETAILS
            // ==================================================

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    listing['name'],
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    needsAction
                        ? 'Rejected on ${listing['date']}'
                        : 'Resolved on ${listing['date']}',
                    style: const TextStyle(
                      fontSize: 7,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Reason: ${listing['reason']}',
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 7,
                      color: needsAction
                          ? Colors.red
                          : Colors.green,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: needsAction
                          ? Colors.red.withValues(
                              alpha: .08,
                            )
                          : Colors.green.withValues(
                              alpha: .08,
                            ),
                      borderRadius:
                          BorderRadius.circular(6),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        fontSize: 6.5,
                        fontWeight:
                            FontWeight.w600,
                        color: needsAction
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            // ==================================================
            // ACTION
            // ==================================================

            if (needsAction)
              OutlinedButton(
                onPressed: () {
                  _editAndResubmit(listing);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: websiteTeal,
                  side: const BorderSide(
                    color: websiteTeal,
                  ),
                  minimumSize:
                      const Size(67, 29),
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 6,
                  ),
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  'Edit & Resubmit',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 7,
                  ),
                ),
              )
            else
              const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 18,
              ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PRODUCT LABEL FALLBACK
  // ==========================================================

  Widget _productLabel(
    Map<String, dynamic> listing,
  ) {
    return Center(
      child: Text(
        listing['label'],
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: websiteTeal,
          fontSize: 9,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  // ==========================================================
  // EDIT & RESUBMIT
  // ==========================================================

  void _editAndResubmit(
    Map<String, dynamic> listing,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Edit & Resubmit',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  listing['name'],
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Rejection reason: ${listing['reason']}',
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.red,
                  ),
                ),

                const SizedBox(height: 14),

                const Text(
                  'Update the listing details and submit it again for review.',
                  style: TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);

                      setState(() {
                        listing['status'] = 'Resolved';
                      });

                      ScaffoldMessenger.of(
                        this.context,
                      ).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Listing resubmitted successfully.',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: websiteNavy,
                      foregroundColor: Colors.white,
                      minimumSize:
                          const Size(double.infinity, 42),
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(7),
                      ),
                    ),
                    child: const Text(
                      'Resubmit Listing',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style:
                        OutlinedButton.styleFrom(
                      foregroundColor: websiteTeal,
                      side: const BorderSide(
                        color: websiteTeal,
                      ),
                      minimumSize:
                          const Size(double.infinity, 42),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 10,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================================
  // LISTING DETAILS
  // ==========================================================

  void _showListingDetails(
    Map<String, dynamic> listing,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Listing Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 20,
                      ),
                    ),
                  ],
                ),

                const Divider(),

                _detailRow(
                  'Listing ID',
                  listing['id'],
                ),

                _detailRow(
                  'Product',
                  listing['name'],
                ),

                _detailRow(
                  'Rejected',
                  listing['date'],
                ),

                _detailRow(
                  'Reason',
                  listing['reason'],
                ),

                _detailRow(
                  'Status',
                  listing['status'],
                ),

                const SizedBox(height: 12),

                if (listing['status'] ==
                    'Need Action')
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);

                        _editAndResubmit(
                          listing,
                        );
                      },
                      style:
                          ElevatedButton.styleFrom(
                        backgroundColor: websiteNavy,
                        foregroundColor: Colors.white,
                        minimumSize:
                            const Size(
                          double.infinity,
                          40,
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'Edit & Resubmit',
                        style: TextStyle(
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _detailRow(
    String label,
    String value,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 9),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 75,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 9,
                color: websiteNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _emptyListings() {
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
            Container(
              width: 55,
              height: 55,
              decoration:
                  const BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle_outline,
                color: websiteTeal,
                size: 27,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'No listings found',
              style: TextStyle(
                fontSize: 12,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'There are no ${_tabs[_selectedTab].toLowerCase()} listings.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                _selectTab(0);
              },
              style:
                  OutlinedButton.styleFrom(
                foregroundColor: websiteTeal,
                side: const BorderSide(
                  color: websiteTeal,
                ),
              ),
              child: const Text(
                'View All',
                style: TextStyle(
                  fontSize: 9,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // GUIDELINES
  // ==========================================================

  void _showGuidelines() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Listing Guidelines',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 14),

                _guideline(
                  Icons.image_outlined,
                  'Upload clear, high-quality product images.',
                ),

                _guideline(
                  Icons.description_outlined,
                  'Provide all required product documents.',
                ),

                _guideline(
                  Icons.verified_outlined,
                  'Upload valid certificates and licenses.',
                ),

                _guideline(
                  Icons.info_outline,
                  'Make sure product information is accurate.',
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: websiteNavy,
                      foregroundColor: Colors.white,
                      minimumSize:
                          const Size(double.infinity, 40),
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(7),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ==========================================================
  // GUIDELINE ITEM
  // ==========================================================

  Widget _guideline(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(bottom: 11),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              size: 17,
              color: websiteTeal,
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.only(top: 6),
              child: Text(
                text,
                style: const TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
