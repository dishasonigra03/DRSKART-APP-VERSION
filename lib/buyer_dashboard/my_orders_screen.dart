
import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/order_details_screen.dart';
import 'package:drskart/orders_payments/order_tracking_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class MyOrdersScreen extends StatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  State<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends State<MyOrdersScreen> {
  static const Color processingColor = Color(0xFFE59A00);
  static const Color shippedColor = Color(0xFF1265D5);
  static const Color deliveredColor = Color(0xFF00A878);

  int _selectedTab = 0;

  final List<String> _tabs = [
    'All',
    'Processing',
    'Shipped',
    'Delivered',
  ];

  final List<Map<String, String>> _orders = [
    {
      'orderNo': 'ORD12345',
      'date': '10 May, 2024',
      'product': 'Siemens SOMATOM go. CT Scanner',
      'price': '₹ 95,00,000 · 1 Unit',
      'status': 'Processing',
      'image': 'assets/images/somatom_ct_scanner.png',
    },
    {
      'orderNo': 'ORD22200',
      'date': '02 May, 2024',
      'product': 'Philips Affiniti 70 Ultrasound System',
      'price': '₹ 22,00,000 · 1 Unit',
      'status': 'Shipped',
      'image': 'assets/images/ultrasound.png',
    },
    {
      'orderNo': 'ORD12200',
      'date': '20 Apr, 2024',
      'product': 'Mindray BeneVision N1 Patient Monitor',
      'price': '₹ 1,25,000 · 2 Units',
      'status': 'Delivered',
      'image': 'assets/images/patient_monitor.png',
    },
  ];

  List<Map<String, String>> get _filteredOrders {
    if (_selectedTab == 0) {
      return _orders;
    }

    final selectedStatus = _tabs[_selectedTab];

    return _orders.where((order) {
      return order['status'] == selectedStatus;
    }).toList();
  }

  void _selectTab(int index) {
    if (_selectedTab == index) return;

    setState(() {
      _selectedTab = index;
    });
  }
  void _openSideMenu() {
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

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontSize: 14),
          ),
          backgroundColor: websiteNavy,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final orders = _filteredOrders;

    return Scaffold(
      backgroundColor: websiteLightGrey,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          top: true,
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                12,
                13,
                12,
                12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.maybePop(context),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          size: 18,
                          color: websiteNavy,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'My Orders',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Your purchased equipment',
                    style: TextStyle(
                      fontSize: 12,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _tabsWidget(),

                  const SizedBox(height: 10),

                  Text(
                    '${orders.length} ${orders.length == 1 ? 'Order' : 'Orders'}',
                    style: const TextStyle(
                      fontSize: 10,
                      color: websiteTextGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 7),

                  if (orders.isEmpty)
                    _emptyOrders()
                  else
                    ...orders.map((order) {
                      return _order(
                        orderNo: order['orderNo']!,
                        date: order['date']!,
                        product: order['product']!,
                        price: order['price']!,
                        status: order['status']!,
                        imagePath: order['image']!,
                      );
                    }),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  Widget _tabsWidget() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final bool active = _selectedTab == index;
          final int count = _countForTab(index);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _selectTab(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 7),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: active ? websiteTeal : websiteLightTeal,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _tabs[index],
                    style: TextStyle(
                      fontSize: 10,
                      color: active ? Colors.white : websiteTextGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 9,
                      color: active ? Colors.white : websiteTextGrey,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  int _countForTab(int index) {
    if (index == 0) return _orders.length;

    final status = _tabs[index];

    return _orders.where((order) {
      return order['status'] == status;
    }).length;
  }

  Widget _order({
    required String orderNo,
    required String date,
    required String product,
    required String price,
    required String status,
    required String imagePath,
  }) {
    return InkWell(
      onTap: () => _openOrder(orderNo, product, price, status, imagePath),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: websiteBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    'Order #$orderNo',
                    style: const TextStyle(
                      fontSize: 9.5,
                      color: websiteTextGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 7),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 47,
                  height: 47,
                  decoration: BoxDecoration(
                    color: websiteLightTeal,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    imagePath,
                    width: 47,
                    height: 47,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) {
                      return Container(
                        color: websiteLightTeal,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.medical_services_outlined,
                          size: 22,
                          color: websiteTextGrey,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        price,
                        style: const TextStyle(
                          fontSize: 10,
                          color: websiteNavy,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Status: $status',
                        style: TextStyle(
                          fontSize: 9.5,
                          color: _statusColor(status),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 5),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: websiteTeal),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      status == 'Processing' || status == 'Shipped'
                          ? 'Track Order'
                          : 'View Details',
                      style: const TextStyle(
                        fontSize: 9,
                        color: websiteTeal,
                        fontWeight: FontWeight.w700,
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

  Color _statusColor(String status) {
    switch (status) {
      case 'Processing':
        return processingColor;
      case 'Shipped':
        return shippedColor;
      case 'Delivered':
        return deliveredColor;
      default:
        return websiteTeal;
    }
  }

  void _openOrder(
    String orderNo,
    String product,
    String price,
    String status,
    String imagePath,
  ) {
    if (status == 'Processing' || status == 'Shipped') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const OrderTrackingScreen(),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const OrderDetailsScreen(),
        ),
      );
    }
  }

  Widget _emptyOrders() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 40,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: websiteBorder),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 35,
            color: websiteTextGrey,
          ),
          SizedBox(height: 10),
          Text(
            'No orders found',
            style: TextStyle(
              fontSize: 13,
              color: websiteNavy,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'There are no orders in this category.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }
}
