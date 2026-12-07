import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';
import '../website/website_widgets.dart';

class ProductAnalyticsScreen extends StatefulWidget {
  const ProductAnalyticsScreen({super.key});

  @override
  State<ProductAnalyticsScreen> createState() =>
      _ProductAnalyticsScreenState();
}

class _ProductAnalyticsScreenState
    extends State<ProductAnalyticsScreen> {
  // ==========================================================
  // SELECTED PERIOD
  // ==========================================================

  String _selectedPeriod = 'This Month';

  final List<String> _periods = [
    'This Week',
    'This Month',
    'Last Month',
    'Last 3 Months',
  ];

  // ==========================================================
  // SELECTED ANALYTICS CARD
  // ==========================================================

  int _selectedAnalytics = 0;

  // ==========================================================
  // SELECTED CHART BAR
  // ==========================================================

  int _selectedDay = 5;

  // ==========================================================
  // ANALYTICS DATA
  // ==========================================================

  final List<Map<String, dynamic>> _analytics = [
    {
      'value': '1.2K',
      'label': 'Views',
      'icon': Icons.visibility_outlined,
      'color': websiteTeal,
    },
    {
      'value': '86',
      'label': 'Enquiries',
      'icon': Icons.chat_bubble_outline,
      'color': Colors.blue,
    },
    {
      'value': '42',
      'label': 'RFQs',
      'icon': Icons.description_outlined,
      'color': Colors.orange,
    },
    {
      'value': '28',
      'label': 'Orders',
      'icon': Icons.shopping_bag_outlined,
      'color': Colors.green,
    },
  ];

  // ==========================================================
  // CHART DATA
  // ==========================================================

  final List<Map<String, dynamic>> _chartData = [
    {
      'day': 'Mon',
      'value': 48,
    },
    {
      'day': 'Tue',
      'value': 65,
    },
    {
      'day': 'Wed',
      'value': 42,
    },
    {
      'day': 'Thu',
      'value': 78,
    },
    {
      'day': 'Fri',
      'value': 58,
    },
    {
      'day': 'Sat',
      'value': 86,
    },
    {
      'day': 'Sun',
      'value': 70,
    },
  ];

  // ==========================================================
  // PRODUCT DATA
  // ==========================================================

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Siemens MAGNETOM Skyra MRI Machine',
      'category': 'MRI Machine',
      'price': '₹1,25,00,000',
      'image': 'assets/images/mri_machine.png',
      'views': '842',
      'enquiries': '38',
      'rfqs': '18',
      'orders': '12',
    },
    {
      'name': 'Philips Affiniti 70 Ultrasound System',
      'category': 'Ultrasound System',
      'price': '₹22,00,000',
      'image': 'assets/images/ultrasound.png',
      'views': '611',
      'enquiries': '26',
      'rfqs': '14',
      'orders': '9',
    },
    {
      'name': 'GE Optima XR220am X-Ray Machine',
      'category': 'X-Ray Machine',
      'price': '₹18,50,000',
      'image': 'assets/images/xray_machine.png',
      'views': '520',
      'enquiries': '22',
      'rfqs': '10',
      'orders': '7',
    },
  ];

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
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

      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // ==================================================
            // PAGE TITLE
            // ==================================================

            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () =>
                        Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints(),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 14,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(width: 8),

                  const Expanded(
                    child: Text(
                      'Product Analytics',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ),

                  // PERIOD SELECTOR
                  GestureDetector(
                    onTap: _showPeriodSelector,
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: websiteBorder,
                        ),
                        borderRadius:
                            BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Text(
                            _selectedPeriod,
                            style: const TextStyle(
                              fontSize: 8,
                              color:
                                  websiteTextGrey,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            Icons.keyboard_arrow_down,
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

            const SizedBox(height: 13),

            // ==================================================
            // ANALYTICS SUMMARY
            // ==================================================

            _buildAnalyticsSummary(),

            const SizedBox(height: 13),

            // ==================================================
            // VIEWS OVER TIME
            // ==================================================

            _buildViewsChart(),

            const SizedBox(height: 13),

            // ==================================================
            // TOP PRODUCTS
            // ==================================================

            const WebsiteSectionTitle(
              title: 'Top Performing Products',
            ),

            ..._products.map(
              (product) => _buildProduct(product),
            ),

            const SizedBox(height: 13),

            // ==================================================
            // DETAILED REPORT
            // ==================================================

            Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 12,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 34,
                child: ElevatedButton(
                  onPressed: _showDetailedReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteNavy,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(6),
                    ),
                  ),
                  child: const Text(
                    'View Detailed Report',
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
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
  // ANALYTICS SUMMARY
  // ==========================================================

  Widget _buildAnalyticsSummary() {
    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: List.generate(
          _analytics.length,
          (index) {
            final item = _analytics[index];
            final bool selected =
                _selectedAnalytics == index;

            final Color color =
                item['color'] as Color;

            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedAnalytics = index;
                  });

                  _showAnalyticsDetails(
                    item['label'],
                    item['value'],
                  );
                },
                child: AnimatedContainer(
                  duration:
                      const Duration(
                    milliseconds: 180,
                  ),
                  margin:
                      const EdgeInsets.symmetric(
                    horizontal: 2,
                  ),
                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? color.withValues(
                            alpha: 0.14,
                          )
                        : websiteLightTeal,
                    borderRadius:
                        BorderRadius.circular(7),
                    border: selected
                        ? Border.all(
                            color:
                                color.withValues(
                              alpha: 0.35,
                            ),
                          )
                        : null,
                  ),
                  child: Column(
                    children: [
                      Icon(
                        item['icon'],
                        size: 14,
                        color: color,
                      ),

                      const SizedBox(height: 3),

                      Text(
                        item['value'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight:
                              FontWeight.w700,
                          color: color,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        item['label'],
                        style:
                            const TextStyle(
                          fontSize: 6,
                          color:
                              websiteTextGrey,
                        ),
                      ),
                    ],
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
  // VIEWS CHART
  // ==========================================================

  Widget _buildViewsChart() {
    final selected =
        _chartData[_selectedDay];

    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Views Over Time',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: websiteLightTeal,
                  borderRadius:
                      BorderRadius.circular(5),
                ),
                child: Text(
                  '${selected['value']} views',
                  style: const TextStyle(
                    fontSize: 7,
                    fontWeight: FontWeight.w600,
                    color: websiteTeal,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            '${selected['day']} • ${_selectedPeriod}',
            style: const TextStyle(
              fontSize: 7,
              color: websiteTextGrey,
            ),
          ),

          const SizedBox(height: 13),

          SizedBox(
            height: 125,
            child: Row(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              mainAxisAlignment:
                  MainAxisAlignment.spaceAround,
              children: List.generate(
                _chartData.length,
                (index) {
                  final item =
                      _chartData[index];

                  final bool selectedBar =
                      _selectedDay == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedDay = index;
                      });
                    },
                    child: Column(
                      mainAxisAlignment:
                          MainAxisAlignment.end,
                      children: [
                        if (selectedBar)
                          Container(
                            margin:
                                const EdgeInsets.only(
                              bottom: 3,
                            ),
                            padding:
                                const EdgeInsets
                                    .symmetric(
                              horizontal: 4,
                              vertical: 2,
                            ),
                            decoration:
                                BoxDecoration(
                              color: websiteNavy,
                              borderRadius:
                                  BorderRadius.circular(
                                3,
                              ),
                            ),
                            child: Text(
                              '${item['value']}',
                              style:
                                  const TextStyle(
                                fontSize: 6,
                                color: Colors.white,
                                fontWeight:
                                    FontWeight.w600,
                              ),
                            ),
                          ),

                        AnimatedContainer(
                          duration:
                              const Duration(
                            milliseconds: 180,
                          ),
                          width: selectedBar
                              ? 17
                              : 14,
                          height:
                              (item['value'] as int)
                                  .toDouble(),
                          decoration:
                              BoxDecoration(
                            color: selectedBar
                                ? websiteNavy
                                : websiteTeal,
                            borderRadius:
                                const BorderRadius
                                    .vertical(
                              top: Radius.circular(
                                4,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 5),

          Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround,
            children: _chartData.map(
              (item) {
                final index =
                    _chartData.indexOf(item);

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDay = index;
                    });
                  },
                  child: Text(
                    item['day'],
                    style: TextStyle(
                      fontSize: 6,
                      fontWeight:
                          _selectedDay == index
                              ? FontWeight.w700
                              : FontWeight.w400,
                      color:
                          _selectedDay == index
                              ? websiteNavy
                              : websiteTextGrey,
                    ),
                  ),
                );
              },
            ).toList(),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // PRODUCT
  // ==========================================================

  Widget _buildProduct(
    Map<String, dynamic> product,
  ) {
    return InkWell(
      onTap: () {
        _showProductDetails(product);
      },
      child: Container(
        margin:
            const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 3,
        ),
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(8),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius:
                  BorderRadius.circular(6),
              child: Image.asset(
                product['image'],
                width: 52,
                height: 52,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) {
                  return Container(
                    width: 52,
                    height: 52,
                    color: websiteLightTeal,
                    child: const Icon(
                      Icons
                          .medical_services_outlined,
                      size: 20,
                      color: websiteTeal,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'],
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    product['category'],
                    style: const TextStyle(
                      fontSize: 6,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    product['price'],
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteTeal,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: websiteLightTeal,
                    borderRadius:
                        BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${product['views']} Views',
                    style: const TextStyle(
                      fontSize: 6,
                      fontWeight:
                          FontWeight.w600,
                      color: websiteTeal,
                    ),
                  ),
                ),

                const SizedBox(height: 4),

                const Icon(
                  Icons.chevron_right,
                  size: 15,
                  color: websiteTextGrey,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // PERIOD SELECTOR
  // ==========================================================

  void _showPeriodSelector() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.fromLTRB(
              16,
              14,
              16,
              20,
            ),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Period',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 8),

                ..._periods.map(
                  (period) {
                    final selected =
                        _selectedPeriod ==
                            period;

                    return InkWell(
                      onTap: () {
                        setState(() {
                          _selectedPeriod =
                              period;
                        });

                        Navigator.pop(
                          context,
                        );
                      },
                      child: Container(
                        width:
                            double.infinity,
                        padding:
                            const EdgeInsets
                                .symmetric(
                          vertical: 10,
                          horizontal: 8,
                        ),
                        margin:
                            const EdgeInsets
                                .only(
                          bottom: 2,
                        ),
                        decoration:
                            BoxDecoration(
                          color: selected
                              ? websiteLightTeal
                              : Colors
                                  .transparent,
                          borderRadius:
                              BorderRadius
                                  .circular(6),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                period,
                                style:
                                    TextStyle(
                                  fontSize: 9,
                                  fontWeight:
                                      selected
                                          ? FontWeight
                                              .w700
                                          : FontWeight
                                              .w400,
                                  color: selected
                                      ? websiteTeal
                                      : websiteNavy,
                                ),
                              ),
                            ),
                            if (selected)
                              const Icon(
                                Icons.check,
                                size: 15,
                                color:
                                    websiteTeal,
                              ),
                          ],
                        ),
                      ),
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

  // ==========================================================
  // ANALYTICS DETAILS
  // ==========================================================

  void _showAnalyticsDetails(
    String title,
    String value,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(18),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  _selectedPeriod,
                  style: const TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 15),

                Center(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight:
                          FontWeight.w700,
                      color: websiteTeal,
                    ),
                  ),
                ),

                const SizedBox(height: 5),

                Center(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 8,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pop(
                      context,
                    ),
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
                            BorderRadius.circular(
                          6,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 8,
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
  // PRODUCT DETAILS
  // ==========================================================

  void _showProductDetails(
    Map<String, dynamic> product,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.fromLTRB(
              16,
              16,
              16,
              20,
            ),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product['name'],
                        style:
                            const TextStyle(
                          fontSize: 13,
                          fontWeight:
                              FontWeight.w700,
                          color:
                              websiteNavy,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () =>
                          Navigator.pop(
                        context,
                      ),
                      icon: const Icon(
                        Icons.close,
                        size: 18,
                      ),
                    ),
                  ],
                ),

                Text(
                  product['category'],
                  style: const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 12),

                _productStat(
                  'Views',
                  product['views'],
                  Icons.visibility_outlined,
                ),

                _productStat(
                  'Enquiries',
                  product['enquiries'],
                  Icons.chat_bubble_outline,
                ),

                _productStat(
                  'RFQs',
                  product['rfqs'],
                  Icons.description_outlined,
                ),

                _productStat(
                  'Orders',
                  product['orders'],
                  Icons.shopping_bag_outlined,
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () =>
                        Navigator.pop(
                      context,
                    ),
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
                            BorderRadius.circular(
                          6,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Close',
                      style: TextStyle(
                        fontSize: 8,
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
  // PRODUCT STAT
  // ==========================================================

  Widget _productStat(
    String label,
    String value,
    IconData icon,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 5),
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 14,
            color: websiteTeal,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              fontSize: 9,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // DETAILED REPORT
  // ==========================================================

  void _showDetailedReport() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height:
                MediaQuery.of(context)
                        .size
                        .height *
                    0.68,
            child: Column(
              children: [
                const SizedBox(height: 12),

                Container(
                  width: 35,
                  height: 4,
                  decoration:
                      BoxDecoration(
                    color:
                        Colors.grey.shade300,
                    borderRadius:
                        BorderRadius.circular(
                      10,
                    ),
                  ),
                ),

                const SizedBox(height: 13),

                const Text(
                  'Detailed Analytics Report',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  _selectedPeriod,
                  style: const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: ListView(
                    padding:
                        const EdgeInsets
                            .symmetric(
                      horizontal: 14,
                    ),
                    children: [
                      _reportRow(
                        'Total Views',
                        '1,248',
                        Icons.visibility_outlined,
                      ),
                      _reportRow(
                        'Customer Enquiries',
                        '86',
                        Icons.chat_bubble_outline,
                      ),
                      _reportRow(
                        'RFQs Received',
                        '42',
                        Icons.description_outlined,
                      ),
                      _reportRow(
                        'Orders Received',
                        '28',
                        Icons.shopping_bag_outlined,
                      ),
                      _reportRow(
                        'Conversion Rate',
                        '2.24%',
                        Icons.trending_up,
                      ),
                      _reportRow(
                        'Top Product',
                        'Siemens MAGNETOM Skyra',
                        Icons.star_outline,
                      ),

                      const SizedBox(height: 15),

                      const Text(
                        'Performance Summary',
                        style:
                            TextStyle(
                          fontSize: 10,
                          fontWeight:
                              FontWeight.w700,
                          color:
                              websiteNavy,
                        ),
                      ),

                      const SizedBox(height: 7),

                      const Text(
                        'Your products are receiving strong customer interest. MRI and ultrasound products are currently generating the highest number of views and enquiries.',
                        style:
                            TextStyle(
                          fontSize: 8,
                          height: 1.5,
                          color:
                              websiteTextGrey,
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding:
                      const EdgeInsets
                          .symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 34,
                    child: ElevatedButton(
                      onPressed: () =>
                          Navigator.pop(
                        context,
                      ),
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
                                  .circular(
                            6,
                          ),
                        ),
                      ),
                      child: const Text(
                        'Close Report',
                        style: TextStyle(
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w600,
                        ),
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
  // REPORT ROW
  // ==========================================================

  Widget _reportRow(
    String label,
    String value,
    IconData icon,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 6),
      padding:
          const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          Container(
            width: 27,
            height: 27,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(6),
            ),
            child: Icon(
              icon,
              size: 14,
              color: websiteTeal,
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 8,
                color: websiteTextGrey,
              ),
            ),
          ),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              overflow:
                  TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9,
                fontWeight:
                    FontWeight.w700,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
