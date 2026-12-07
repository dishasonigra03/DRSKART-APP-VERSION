import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class OrderHistoryScreen extends StatefulWidget {
  const OrderHistoryScreen({super.key});

  @override
  State<OrderHistoryScreen> createState() =>
      _OrderHistoryScreenState();
}

class _OrderHistoryScreenState extends State<OrderHistoryScreen> {
  int selectedFilter = 0;

  final TextEditingController searchController =
      TextEditingController();

  final List<String> filters = [
    'All',
    'Completed',
    'Processing',
    'Cancelled',
    'Returned',
  ];

  final List<OrderItem> orders = [
    const OrderItem(
      brand: 'Skyra',
      orderId: 'ORD12567890',
      items: '2 Items',
      price: '₹ 73,46,000',
      date: '18 May 2024',
      status: 'Delivered',
      statusColor: Color(0xFF299447),
      statusBackground: Color(0xFFE8F5EA),
    ),
    const OrderItem(
      brand: 'Philips',
      orderId: 'ORD12457890',
      items: '1 Item',
      price: '₹ 22,00,000',
      date: '05 May 2024',
      status: 'Delivered',
      statusColor: Color(0xFF299447),
      statusBackground: Color(0xFFE8F5EA),
    ),
    const OrderItem(
      brand: 'GE',
      orderId: 'ORD12345678',
      items: '1 Item',
      price: '₹ 18,50,000',
      date: '28 Apr 2024',
      status: 'Cancelled',
      statusColor: Color(0xFFE53935),
      statusBackground: Color(0xFFFFEAEA),
    ),
    const OrderItem(
      brand: 'Monitor',
      orderId: 'ORD12234567',
      items: '1 Item',
      price: '₹ 1,05,00,000',
      date: '15 Apr 2024',
      status: 'Returned',
      statusColor: Color(0xFFFF7A00),
      statusBackground: Color(0xFFFFF0E3),
    ),
    const OrderItem(
      brand: 'Light',
      orderId: 'ORD12123456',
      items: '1 Item',
      price: '₹ 12,50,000',
      date: '30 Mar 2024',
      status: 'Delivered',
      statusColor: Color(0xFF299447),
      statusBackground: Color(0xFFE8F5EA),
    ),
  ];

  @override
  void initState() {
    super.initState();
    searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {});
  }

  List<OrderItem> get filteredOrders {
    Iterable<OrderItem> result = orders;

    // FILTER
    if (selectedFilter != 0) {
      final filter = filters[selectedFilter].toLowerCase();

      result = result.where((order) {
        if (filter == 'completed') {
          return order.status.toLowerCase() == 'delivered';
        }

        return order.status.toLowerCase() == filter;
      });
    }

    // SEARCH
    final query = searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      result = result.where((order) {
        return order.orderId.toLowerCase().contains(query) ||
            order.brand.toLowerCase().contains(query) ||
            order.status.toLowerCase().contains(query) ||
            order.items.toLowerCase().contains(query) ||
            order.price.toLowerCase().contains(query);
      });
    }

    return result.toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            PreferredSize(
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
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },

              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ShoppingCartScreen(),
                  ),
                );
              },

              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),


            // ------------------------------------------------------
            // TITLE
            // ------------------------------------------------------

            _buildTitle(),

            // ------------------------------------------------------
            // FILTERS
            // ------------------------------------------------------

            _buildFilters(),

            // ------------------------------------------------------
            // SEARCH
            // ------------------------------------------------------

            _buildSearch(),

            // ------------------------------------------------------
            // ORDERS
            // ------------------------------------------------------

            Expanded(
              child: _buildOrders(),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------------
      // EXISTING WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------------

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ==============================================================
  // TITLE
  // ==============================================================

  Widget _buildTitle() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          12,
          11,
          12,
          6,
        ),
        child: Row(
          children: [
            Builder(
              builder: (context) => IconButton(
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 16,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Order History',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  // FILTERS
  // ==============================================================

  Widget _buildFilters() {
    return SizedBox(
      height: 29,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
        ),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final selected = selectedFilter == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(
                milliseconds: 180,
              ),
              margin: const EdgeInsets.only(
                right: 7,
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 13,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: selected
                    ? websiteTeal
                    : const Color(0xFFF4F6F6),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                filters[index],
                style: TextStyle(
                  fontSize: 8.5,
                  fontWeight: selected
                      ? FontWeight.w600
                      : FontWeight.w500,
                  color: selected
                      ? Colors.white
                      : const Color(0xFF5F6568),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==============================================================
  // SEARCH
  // ==============================================================

  Widget _buildSearch() {
    return Container(
      height: 31,
      margin: const EdgeInsets.fromLTRB(
        12,
        9,
        12,
        7,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F6F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            size: 15,
            color: Color(0xFF9AA2A5),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              style: const TextStyle(
                fontSize: 9,
                color: Colors.black87,
              ),
              decoration: const InputDecoration(
                hintText: 'Search orders',
                hintStyle: TextStyle(
                  fontSize: 9,
                  color: Color(0xFF9AA2A5),
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

          // CLEAR SEARCH
          if (searchController.text.isNotEmpty)
            GestureDetector(
              onTap: () {
                searchController.clear();
              },
              child: const Icon(
                Icons.close,
                size: 14,
                color: Color(0xFF9AA2A5),
              ),
            ),
        ],
      ),
    );
  }

  // ==============================================================
  // ORDERS
  // ==============================================================

  Widget _buildOrders() {
    final data = filteredOrders;

    if (data.isEmpty) {
      return const Center(
        child: Text(
          'No orders found',
          style: TextStyle(
            fontSize: 11,
            color: websiteTextGrey,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: data.length,
      itemBuilder: (context, index) {
        return _buildOrderCard(data[index]);
      },
    );
  }

  // ==============================================================
  // ORDER CARD
  // ==============================================================

  Widget _buildOrderCard(OrderItem order) {
    return Container(
      height: 67,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: websiteBorder,
            width: 0.8,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 7,
        ),
        child: Row(
          children: [
            // ----------------------------------------------------
            // BRAND BOX
            // ----------------------------------------------------

            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                order.brand,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: order.brand.length > 6 ? 8 : 16,
                  fontWeight: FontWeight.w700,
                  color: websiteTeal,
                ),
              ),
            ),

            const SizedBox(width: 9),

            // ----------------------------------------------------
            // ORDER INFORMATION
            // ----------------------------------------------------

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    order.orderId,
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Text(
                        order.items,
                        style: const TextStyle(
                          fontSize: 7.5,
                          color: websiteTextGrey,
                        ),
                      ),
                      const Text(
                        ' • ',
                        style: TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                      Text(
                        order.price,
                        style: const TextStyle(
                          fontSize: 7.5,
                          color: websiteTextGrey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    order.date,
                    style: const TextStyle(
                      fontSize: 7,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            // ----------------------------------------------------
            // STATUS + VIEW DETAILS
            // ----------------------------------------------------

            SizedBox(
              width: 66,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    height: 18,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: order.statusBackground,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Text(
                      order.status,
                      style: TextStyle(
                        fontSize: 7.5,
                        fontWeight: FontWeight.w600,
                        color: order.statusColor,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  SizedBox(
                    height: 20,
                    width: 65,
                    child: OutlinedButton(
                      onPressed: () {
                        _showOrderDetails(order);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: websiteTeal,
                        side: const BorderSide(
                          color: websiteTeal,
                          width: 0.8,
                        ),
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'View Details',
                        style: TextStyle(
                          fontSize: 7.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==============================================================
  // ORDER DETAILS
  // ==============================================================

  void _showOrderDetails(OrderItem order) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              20,
              20,
              24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ------------------------------------------------
                // HEADER
                // ------------------------------------------------

                Row(
                  children: [
                    Container(
                      width: 45,
                      height: 45,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: websiteLightTeal,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        order.brand,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: websiteTeal,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            order.orderId,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            order.date,
                            style: const TextStyle(
                              fontSize: 10,
                              color: websiteTextGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    _statusChip(order),
                  ],
                ),

                const SizedBox(height: 22),

                // ------------------------------------------------
                // DETAILS
                // ------------------------------------------------

                _detailRow(
                  'Items',
                  order.items,
                ),

                _detailRow(
                  'Amount',
                  order.price,
                ),

                _detailRow(
                  'Order Date',
                  order.date,
                ),

                _detailRow(
                  'Status',
                  order.status,
                ),

                const SizedBox(height: 8),

                // ------------------------------------------------
                // OPEN FULL ORDER DETAILS
                // ------------------------------------------------

                if (order.status.toLowerCase() != 'cancelled')
                  SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);

                        Navigator.pushNamed(
                          context,
                          '/order-details',
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: websiteTeal,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      child: const Text(
                        'Open Order Details',
                        style: TextStyle(
                          fontSize: 9,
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

  // ==============================================================
  // STATUS CHIP
  // ==============================================================

  Widget _statusChip(OrderItem order) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: order.statusBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        order.status,
        style: TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.w600,
          color: order.statusColor,
        ),
      ),
    );
  }

  // ==============================================================
  // DETAIL ROW
  // ==============================================================

  Widget _detailRow(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                color: websiteTextGrey,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: websiteNavy,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// ORDER MODEL
// ================================================================

class OrderItem {
  final String brand;
  final String orderId;
  final String items;
  final String price;
  final String date;
  final String status;
  final Color statusColor;
  final Color statusBackground;

  const OrderItem({
    required this.brand,
    required this.orderId,
    required this.items,
    required this.price,
    required this.date,
    required this.status,
    required this.statusColor,
    required this.statusBackground,
  });
}
