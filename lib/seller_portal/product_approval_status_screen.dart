import 'package:drskart/seller_portal/add_new_product_screen.dart';
import 'package:flutter/material.dart';
import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class ProductApprovalStatusScreen extends StatefulWidget {
  const ProductApprovalStatusScreen({super.key});

  @override
  State<ProductApprovalStatusScreen> createState() =>
      _ProductApprovalStatusScreenState();
}

class _ProductApprovalStatusScreenState
    extends State<ProductApprovalStatusScreen> {
  String _selectedStatus = 'All';

  final List<_ApprovalProduct> _products = [
    _ApprovalProduct(
      name: 'Siemens MAGNETOM Skyra MRI Machine',
      submittedDate: 'Submitted on 10 May 2024',
      image: 'assets/images/mri_machine.png',
      status: 'Under Review',
    ),
    _ApprovalProduct(
      name: 'Philips Affiniti 70 Ultrasound System',
      submittedDate: 'Approved on 08 May 2024',
      image: 'assets/images/ultrasound.png',
      status: 'Approved',
    ),
    _ApprovalProduct(
      name: 'GE Optima XR220amx X-Ray Machine',
      submittedDate: 'Reason: Incomplete Documents',
      image: 'assets/images/xray_machine.png',
      status: 'Rejected',
    ),
    _ApprovalProduct(
      name: 'Mindray BeneVision N1 Patient Monitor',
      submittedDate: 'Approved on 05 May 2024',
      image: 'assets/images/patient_monitor.png',
      status: 'Approved',
    ),
    _ApprovalProduct(
      name: 'Dräger Fabius Plus Anaesthesia Machine',
      submittedDate: 'Submitted on 04 May 2024',
      image: 'assets/images/anesthesia_ventilator.png',
      status: 'Pending',
    ),
  ];

  List<_ApprovalProduct> get _filteredProducts {
    if (_selectedStatus == 'All') {
      return _products;
    }

    return _products.where((product) {
      if (_selectedStatus == 'Pending') {
        return product.status == 'Pending' ||
            product.status == 'Under Review';
      }

      return product.status == _selectedStatus;
    }).toList();
  }

  int get _pendingCount {
    return _products.where((product) {
      return product.status == 'Pending' ||
          product.status == 'Under Review';
    }).length;
  }

  int get _approvedCount {
    return _products
        .where((product) => product.status == 'Approved')
        .length;
  }

  int get _rejectedCount {
    return _products
        .where((product) => product.status == 'Rejected')
        .length;
  }

  int get _underReviewCount {
    return _products
        .where((product) => product.status == 'Under Review')
        .length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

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


      body: Column(
        children: [
          _buildHeader(),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildStatusSummary(),

                  const SizedBox(height: 10),

                  _buildStatusTabs(),

                  const SizedBox(height: 8),

                  _buildProducts(),

                  const SizedBox(height: 12),

                  Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 12,
  ),
  child: WebsiteBlueButton(
    text: '+ Add New Product',
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              const AddNewProductScreen(),
        ),
      );
    },
  ),
),

                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        12,
        12,
        12,
        6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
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
                'Product Approval Status',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
            ],
            ),
          SizedBox(height: 3),
          Text(
            'Track status of your product listings',
            style: TextStyle(
              fontSize: 10,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusSummary() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
      ),
      child: Row(
        children: [
          _statusCard(
            count: _pendingCount,
            title: 'Pending',
            color: Colors.orange,
          ),
          _statusCard(
            count: _approvedCount,
            title: 'Approved',
            color: Colors.green,
          ),
          _statusCard(
            count: _rejectedCount,
            title: 'Rejected',
            color: Colors.red,
          ),
          _statusCard(
            count: _underReviewCount,
            title: 'Under\nReview',
            color: Colors.blue,
            showMargin: false,
          ),
        ],
      ),
    );
  }

  Widget _statusCard({
    required int count,
    required String title,
    required Color color,
    bool showMargin = true,
  }) {
    return Expanded(
      child: Container(
        height: 62,
        margin: EdgeInsets.only(
          right: showMargin ? 5 : 0,
        ),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            Text(
              '$count',
              style: TextStyle(
                color: color,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: color,
                fontSize: 8,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusTabs() {
    return SizedBox(
      height: 36,
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        scrollDirection: Axis.horizontal,
        children: [
          _tab(
            title: 'All (${_products.length})',
            value: 'All',
          ),
          _tab(
            title: 'Pending ($_pendingCount)',
            value: 'Pending',
          ),
          _tab(
            title: 'Approved ($_approvedCount)',
            value: 'Approved',
          ),
          _tab(
            title: 'Rejected ($_rejectedCount)',
            value: 'Rejected',
          ),
        ],
      ),
    );
  }

  Widget _tab({
    required String title,
    required String value,
  }) {
    final bool selected =
        _selectedStatus == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedStatus = value;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(
          right: 6,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 7,
        ),
        decoration: BoxDecoration(
          color: selected
              ? websiteTeal
              : websiteLightGrey,
          borderRadius:
              BorderRadius.circular(15),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : websiteTextGrey,
          ),
        ),
      ),
    );
  }

  Widget _buildProducts() {
    final products = _filteredProducts;

    if (products.isEmpty) {
      return _emptyState();
    }

    return Column(
      children: products.map((product) {
        return _productCard(product);
      }).toList(),
    );
  }

  Widget _productCard(
    _ApprovalProduct product,
  ) {
    Color statusColor;

    switch (product.status) {
      case 'Approved':
        statusColor = Colors.green;
        break;
      case 'Rejected':
        statusColor = Colors.red;
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      case 'Under Review':
        statusColor = Colors.blue;
        break;
      default:
        statusColor = websiteTextGrey;
    }

    return InkWell(
      onTap: () {
        if (product.status == 'Rejected') {
          Navigator.pushNamed(
            context,
            '/rejected-listings',
          );
        } else {
          _showProductDetails(product);
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        padding: const EdgeInsets.all(8),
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
            _productImage(product),

            const SizedBox(width: 9),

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
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    product.submittedDate,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 7.5,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Container(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration:
                        BoxDecoration(
                      color: statusColor
                          .withValues(alpha: .10),
                      borderRadius:
                          BorderRadius.circular(
                        8,
                      ),
                    ),
                    child: Text(
                      product.status,
                      style: TextStyle(
                        fontSize: 7,
                        fontWeight:
                            FontWeight.w600,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            const Icon(
              Icons.chevron_right,
              size: 18,
              color: websiteTextGrey,
            ),
          ],
        ),
      ),
    );
  }

  Widget _productImage(
    _ApprovalProduct product,
  ) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: websiteLightTeal,
        borderRadius:
            BorderRadius.circular(7),
      ),
      clipBehavior: Clip.antiAlias,
      child: Image.asset(
        product.image,
        fit: BoxFit.cover,
        errorBuilder:
            (context, error, stackTrace) {
          return Center(
            child: Text(
              _getInitials(product.name),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: websiteTeal,
                fontSize: 8,
                fontWeight:
                    FontWeight.w700,
              ),
            ),
          );
        },
      ),
    );
  }

  String _getInitials(String name) {
    final words = name.split(' ');

    if (words.length == 1) {
      return words.first
          .substring(
            0,
            words.first.length > 3
                ? 3
                : words.first.length,
          )
          .toUpperCase();
    }

    return words
        .take(2)
        .map(
          (word) => word.isNotEmpty
              ? word[0]
              : '',
        )
        .join()
        .toUpperCase();
  }

  Widget _emptyState() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(
        vertical: 30,
        horizontal: 20,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 35,
            color: websiteTextGrey,
          ),
          SizedBox(height: 8),
          Text(
            'No products found',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          SizedBox(height: 3),
          Text(
            'There are no products in this status.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 8,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  void _showProductDetails(
    _ApprovalProduct product,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                product.submittedDate,
                style: const TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Status: ${product.status}',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: product.status ==
                          'Approved'
                      ? Colors.green
                      : product.status ==
                              'Under Review'
                          ? Colors.blue
                          : Colors.orange,
                ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: 'Close',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),

              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }
}

class _ApprovalProduct {
  final String name;
  final String submittedDate;
  final String image;
  final String status;

  const _ApprovalProduct({
    required this.name,
    required this.submittedDate,
    required this.image,
    required this.status,
  });
}
