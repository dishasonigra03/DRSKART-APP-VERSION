import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class OrdersSellerScreen extends StatefulWidget {
  const OrdersSellerScreen({super.key});

  @override
  State<OrdersSellerScreen> createState() =>
      _OrdersSellerScreenState();
}

class _OrdersSellerScreenState
    extends State<OrdersSellerScreen> {
  // ==========================================================
  // SELECTED TAB
  // ==========================================================

  int _selectedTab = 0;

  // ==========================================================
  // ORDER DATA
  // ==========================================================

  final List<Map<String, dynamic>> _orders = [
    {
      'orderNo': 'ORD10001',
      'company': 'Skyra',
      'product': 'Siemens MAGNETOM Skyra',
      'amount': '₹1,25,00,000',
      'quantity': '1 Unit',
      'buyer': 'City Care Hospital',
      'date': '12 May 2024',
      'status': 'Processing',
      'image': 'assets/images/mri_machine.png',
    },
    {
      'orderNo': 'ORD10002',
      'company': 'Philips',
      'product': 'Philips Affiniti 70 Ultrasound System',
      'amount': '₹22,00,000',
      'quantity': '1 Unit',
      'buyer': 'Apollo Hospital',
      'date': '10 May 2024',
      'status': 'Shipped',
      'image': 'assets/images/ultrasound.png',
    },
    {
      'orderNo': 'ORD10003',
      'company': 'GE',
      'product': 'GE Optima XR220am X-Ray',
      'amount': '₹18,50,000',
      'quantity': '1 Unit',
      'buyer': 'Max Healthcare',
      'date': '08 May 2024',
      'status': 'Delivered',
      'image': 'assets/images/xray_machine.png',
    },
    {
      'orderNo': 'ORD10004',
      'company': 'Monitor',
      'product': 'Patient Monitor',
      'amount': '₹1,25,000',
      'quantity': '2 Units',
      'buyer': 'Care Diagnostics',
      'date': '05 May 2024',
      'status': 'Processing',
      'image': 'assets/images/patient_monitor.png',
    },
    {
      'orderNo': 'ORD10005',
      'company': 'Mindray',
      'product': 'Mindray BeneVision N1 Patient Monitor',
      'amount': '₹1,50,000',
      'quantity': '2 Units',
      'buyer': 'Sunrise Hospital',
      'date': '03 May 2024',
      'status': 'Shipped',
      'image': 'assets/images/philips_cath_lab.png',
    },
    {
      'orderNo': 'ORD10006',
      'company': 'Dräger',
      'product': 'Dräger Fabius Plus Anaesthesia Machine',
      'amount': '₹12,50,000',
      'quantity': '1 Unit',
      'buyer': 'Metro Medical Centre',
      'date': '01 May 2024',
      'status': 'Delivered',
      'image': 'assets/images/anesthesia_ventilator.png',
    },
    {
      'orderNo': 'ORD10007',
      'company': 'Siemens',
      'product': 'Siemens SOMATOM go. CT Scanner',
      'amount': '₹95,00,000',
      'quantity': '1 Unit',
      'buyer': 'City General Hospital',
      'date': '28 Apr 2024',
      'status': 'Processing',
      'image': 'assets/images/somatom_CT_Scanner.png',
    },
  ];

  // ==========================================================
  // TAB NAMES
  // ==========================================================

  final List<String> _tabs = [
    'All',
    'Processing',
    'Shipped',
    'Delivered',
  ];

  // ==========================================================
  // FILTERED ORDERS
  // ==========================================================

  List<Map<String, dynamic>> get _filteredOrders {
    if (_selectedTab == 0) {
      return _orders;
    }

    final selectedStatus = _tabs[_selectedTab];

    return _orders.where((order) {
      return order['status'] == selectedStatus;
    }).toList();
  }

  // ==========================================================
  // ORDER COUNTS
  // ==========================================================

  int _countForStatus(String status) {
    return _orders.where((order) {
      return order['status'] == status;
    }).length;
  }

  // ==========================================================
  // TAB LABEL
  // ==========================================================

  String _tabLabel(int index) {
    if (index == 0) {
      return 'All (${_orders.length})';
    }

    final status = _tabs[index];

    return '$status (${_countForStatus(status)})';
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
    final orders = _filteredOrders;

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
        children: [
          const SizedBox(height: 12),

          // ====================================================
          // PAGE TITLE
          // ====================================================

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 16,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Orders',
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

          const SizedBox(height: 12),

          // ====================================================
          // TABS
          // ====================================================

          Align(
            alignment: Alignment.centerLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: Row(
                children: List.generate(
                  _tabs.length,
                  (index) {
                    final selected =
                        _selectedTab == index;

                    return GestureDetector(
                      onTap: () {
                        _selectTab(index);
                      },
                      child: AnimatedContainer(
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
                        decoration: BoxDecoration(
                          color: selected
                              ? websiteTeal
                              : websiteLightGrey,
                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),
                        ),
                        child: Text(
                          _tabLabel(index),
                          style: TextStyle(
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
            ),
          ),

          const SizedBox(height: 7),

          // ====================================================
          // ORDERS
          // ====================================================

          Expanded(
            child: orders.isEmpty
                ? _emptyOrders()
                : ListView.builder(
                    padding:
                        const EdgeInsets.only(
                      bottom: 20,
                    ),
                    itemCount:
                        orders.length + 1,
                    itemBuilder:
                        (context, index) {
                      // ----------------------------------------
                      // VIEW ALL ORDERS BUTTON
                      // ----------------------------------------

                      if (index == orders.length) {
                        return Padding(
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            horizontal: 12,
                          ),
                          child:
                              WebsiteBlueButton(
                            text: _selectedTab == 0
                                ? 'View All Orders'
                                : 'View All Orders',
                            onPressed: () {
                              _selectTab(0);
                            },
                          ),
                        );
                      }

                      final order =
                          orders[index];

                      return _order(
                        order: order,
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
        selectedIndex: 2,
      ),
    );
  }

  // ==========================================================
  // ORDER CARD
  // ==========================================================

  Widget _order({
    required Map<String, dynamic> order,
  }) {
    final String status =
        order['status'] as String;

    final Color statusColor =
        _statusColor(status);

    return InkWell(
      onTap: () {
        _showOrderDetails(order);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 1,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 3,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: websiteBorder,
            ),
          ),
        ),
        child: Row(
          children: [
            // ==================================================
            // PRODUCT IMAGE
            // ==================================================

            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius:
                    BorderRadius.circular(7),
              ),
              clipBehavior: Clip.antiAlias,
              child: Image.asset(
                order['image'] as String,
                width: 44,
                height: 44,
                fit: BoxFit.cover,

                // ------------------------------------------------
                // FALLBACK
                // ------------------------------------------------

                errorBuilder:
                    (context, error, stackTrace) {
                  return Center(
                    child: Text(
                      order['company'] as String,
                      textAlign:
                          TextAlign.center,
                      style: const TextStyle(
                        fontSize: 9,
                        fontWeight:
                            FontWeight.w700,
                        color: websiteTeal,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 9),

            // ==================================================
            // ORDER INFORMATION
            // ==================================================

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Order #${order['orderNo']}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    order['product'],
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    '${order['amount']} • ${order['quantity']}',
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    'Buyer: ${order['buyer']}',
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            // ==================================================
            // DATE + STATUS
            // ==================================================

            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              children: [
                Text(
                  order['date'],
                  style: const TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 5),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor
                        .withValues(
                      alpha: 0.10,
                    ),
                    borderRadius:
                        BorderRadius.circular(8),
                  ),
                  child: Text(
                    status,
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
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // STATUS COLOR
  // ==========================================================

  Color _statusColor(String status) {
    switch (status) {
      case 'Processing':
        return Colors.orange;

      case 'Shipped':
        return Colors.blue;

      case 'Delivered':
        return Colors.green;

      default:
        return websiteTextGrey;
    }
  }

  // ==========================================================
  // EMPTY ORDERS
  // ==========================================================

  Widget _emptyOrders() {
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
              decoration: BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.inventory_2_outlined,
                color: websiteTeal,
                size: 25,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'No orders found',
              style: TextStyle(
                fontSize: 12,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              'There are no '
              '${_tabs[_selectedTab].toLowerCase()} '
              'orders.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: 130,
              child: WebsiteBlueButton(
                text: 'View All Orders',
                onPressed: () {
                  _selectTab(0);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // ORDER DETAILS
  // ==========================================================

  void _showOrderDetails(
    Map<String, dynamic> order,
  ) {
    final status =
        order['status'] as String;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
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
                // ----------------------------------------------
                // TITLE
                // ----------------------------------------------

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Order Details',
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

                // ----------------------------------------------
                // PRODUCT IMAGE
                // ----------------------------------------------

                Center(
                  child: Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: websiteLightTeal,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    clipBehavior:
                        Clip.antiAlias,
                    child: Image.asset(
                      order['image'] as String,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (context, error,
                              stackTrace) {
                        return Center(
                          child: Text(
                            order['company']
                                as String,
                            textAlign:
                                TextAlign.center,
                            style:
                                const TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w700,
                              color:
                                  websiteTeal,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                _detailRow(
                  'Order Number',
                  '#${order['orderNo']}',
                ),

                _detailRow(
                  'Product',
                  order['product'],
                ),

                _detailRow(
                  'Amount',
                  order['amount'],
                ),

                _detailRow(
                  'Quantity',
                  order['quantity'],
                ),

                _detailRow(
                  'Buyer',
                  order['buyer'],
                ),

                _detailRow(
                  'Order Date',
                  order['date'],
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Text(
                      'Status: ',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight:
                            FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    Container(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _statusColor(
                          status,
                        ).withValues(
                          alpha: 0.10,
                        ),
                        borderRadius:
                            BorderRadius.circular(
                          8,
                        ),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w600,
                          color:
                              _statusColor(
                            status,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  child: WebsiteBlueButton(
                    text: 'Close',
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
            width: 85,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 9,
                color: websiteNavy,
                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
