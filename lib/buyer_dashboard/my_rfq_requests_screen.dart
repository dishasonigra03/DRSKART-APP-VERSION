
import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../services/inquiry_service.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class MyRfqRequestsScreen extends StatefulWidget {
  const MyRfqRequestsScreen({super.key});

  @override
  State<MyRfqRequestsScreen> createState() =>
      _MyRfqRequestsScreenState();
}

class _MyRfqRequestsScreenState
    extends State<MyRfqRequestsScreen> {
  int _selectedTab = 0;
  bool _isLoading = true;

  final List<String> _tabs = [
    'All',
    'Pending',
    'Responded',
    'Closed',
  ];

  List<Map<String, String>> _rfqRequests = [];

  @override
  void initState() {
    super.initState();
    _loadInquiries();
  }

  Future<void> _loadInquiries() async {
    try {
      final list = await InquiryService.getBuyerInquiries();
      if (mounted) {
        setState(() {
          if (list.isNotEmpty) {
            _rfqRequests = list.map((item) {
              final status = (item['status'] ?? 'Pending').toString();
              return {
                'number': 'INQ #${item['id'] ?? ''}',
                'date': _formatDate(item['created_at']),
                'product': (item['equipment_name'] ?? 'Equipment Inquiry').toString(),
                'quantity': item['price'] != null ? 'Price: ₹${item['price']}' : 'Status: $status',
                'status': status,
                'statusText': 'Status: $status',
                'action': 'View Details',
              };
            }).toList();
          } else {
            _rfqRequests = [
              {
                'number': 'RFQ #RFQ6789',
                'date': '10 May, 2024',
                'product': 'MRI Machine – 1.5 Tesla',
                'quantity': 'Quantity: 1 Unit',
                'status': 'Responded',
                'statusText': 'Status: Responded (3)',
                'action': 'View Responses',
              },
              {
                'number': 'RFQ #RFQ5678',
                'date': '05 May, 2024',
                'product': 'X-Ray Machine',
                'quantity': 'Quantity: 2 Units',
                'status': 'Pending',
                'statusText': 'Status: Pending',
                'action': 'View Details',
              },
            ];
          }
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  String _formatDate(dynamic dateStr) {
    if (dateStr == null) return 'Recent';
    try {
      final dt = DateTime.parse(dateStr.toString());
      return '${dt.day} ${_getMonth(dt.month)}, ${dt.year}';
    } catch (_) {
      return dateStr.toString().substring(0, 10);
    }
  }

  String _getMonth(int month) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    if (month >= 1 && month <= 12) return months[month - 1];
    return '';
  }

  List<Map<String, String>> get _filteredRfqRequests {
    if (_selectedTab == 0) {
      return _rfqRequests;
    }

    final selectedStatus = _tabs[_selectedTab];

    return _rfqRequests.where((rfq) {
      return rfq['status'] == selectedStatus;
    }).toList();
  }

  void _selectTab(int index) {
    if (_selectedTab == index) return;

    setState(() {
      _selectedTab = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredRequests = _filteredRfqRequests;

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
              onMenu: () {
                Navigator.of(context).push(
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 13, 12, 12),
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
                    size: 18,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'My RFQ Requests',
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
              'Your quotation requests',
              style: TextStyle(
                fontSize: 12,
                color: websiteTextGrey,
              ),
            ),
            const SizedBox(height: 10),
            _tabsWidget(),
            const SizedBox(height: 10),
            if (filteredRequests.isEmpty)
              _emptyRfq()
            else
              ...filteredRequests.map(
                (rfq) => _rfqCard(context, rfq),
              ),
            const SizedBox(height: 4),
            _button(
              'New RFQ Request',
              onTap: () => _newRfqRequest(context),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }

  // TABS

  Widget _tabsWidget() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final bool active = _selectedTab == index;

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _selectTab(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              margin: const EdgeInsets.only(right: 7),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: active ? websiteTeal : websiteLightTeal,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                _tabs[index],
                style: TextStyle(
                  fontSize: 10,
                  color: active ? Colors.white : websiteTextGrey,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // RFQ CARD

  Widget _rfqCard(
    BuildContext context,
    Map<String, String> rfq,
  ) {
    final String status = rfq['status'] ?? '';
    final String statusText = rfq['statusText'] ?? '';
    final String action = rfq['action'] ?? 'View Details';

    return Container(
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
                  rfq['number'] ?? '',
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                    color: websiteTextGrey,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                rfq['date'] ?? '',
                style: const TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),
            ],
          ),
          const SizedBox(height: 7),
          Text(
            rfq['product'] ?? '',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            rfq['quantity'] ?? '',
            style: const TextStyle(
              fontSize: 9.5,
              color: websiteTextGrey,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  statusText,
                  style: TextStyle(
                    fontSize: 9.5,
                    color: _statusColor(status),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _rfqAction(context, rfq),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: websiteTeal),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    action,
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
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Pending':
        return websiteTeal;
      case 'Responded':
        return websiteBlue;
      case 'Closed':
        return websiteTextGrey;
      default:
        return websiteTextGrey;
    }
  }

  // RFQ ACTION

  void _rfqAction(
    BuildContext context,
    Map<String, String> rfq,
  ) {
    if (rfq['status'] == 'Responded') {
      _showResponses(context, rfq);
    } else {
      _showRfqDetails(context, rfq);
    }
  }

  // VIEW RESPONSES

  void _showResponses(
    BuildContext context,
    Map<String, String> rfq,
  ) {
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
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'RFQ Responses',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    rfq['number'] ?? '',
                    style: const TextStyle(
                      fontSize: 11,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 15),
                  _responseItem(
                    'MedTech Equipment Pvt. Ltd.',
                    '₹ 1,18,00,000',
                  ),
                  const SizedBox(height: 8),
                  _responseItem(
                    'Healthcare Systems India',
                    '₹ 1,22,50,000',
                  ),
                  const SizedBox(height: 8),
                  _responseItem(
                    'Medical Equipments Hub',
                    '₹ 1,25,00,000',
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 38,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: websiteTeal,
                        side: const BorderSide(color: websiteTeal),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      child: const Text(
                        'Close',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _responseItem(String seller, String price) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: websiteBorder),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: websiteLightTeal,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.storefront_outlined,
              size: 18,
              color: websiteTeal,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  seller,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Seller response',
                  style: TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              price,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // RFQ DETAILS

  void _showRfqDetails(
    BuildContext context,
    Map<String, String> rfq,
  ) {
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
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'RFQ Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  _detailRow('RFQ Number', rfq['number'] ?? ''),
                  _detailRow('Date', rfq['date'] ?? ''),
                  _detailRow('Product', rfq['product'] ?? ''),
                  _detailRow('Quantity', rfq['quantity'] ?? ''),
                  _detailRow('Status', rfq['statusText'] ?? ''),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 38,
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: websiteTeal,
                        side: const BorderSide(color: websiteTeal),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(7),
                        ),
                      ),
                      child: const Text(
                        'Close',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 85,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 9.5,
                color: websiteTextGrey,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 10,
                color: websiteNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NEW RFQ REQUEST

  Future<void> _newRfqRequest(BuildContext pageContext) async {
    final productController = TextEditingController();
    final quantityController = TextEditingController();

    await showModalBottomSheet(
      context: pageContext,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                18,
                18,
                18,
                12 + MediaQuery.of(sheetContext).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'New RFQ Request',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: productController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: 'Product name',
                      hintStyle: const TextStyle(fontSize: 11),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    ),
                    style: const TextStyle(fontSize: 11),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: quantityController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'Quantity',
                      hintStyle: const TextStyle(fontSize: 11),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                    ),
                    style: const TextStyle(fontSize: 11),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 38,
                    child: ElevatedButton(
                      onPressed: () {
                        final product = productController.text.trim();
                        final quantityText =
                            quantityController.text.trim();
                        final quantity = int.tryParse(quantityText);

                        if (product.isEmpty) {
                          ScaffoldMessenger.of(pageContext)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please enter product name',
                                ),
                              ),
                            );
                          return;
                        }

                        if (quantity == null || quantity <= 0) {
                          ScaffoldMessenger.of(pageContext)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Please enter a valid quantity greater than zero',
                                ),
                              ),
                            );
                          return;
                        }

                        final now = DateTime.now();
                        const months = [
                          'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
                          'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
                        ];
                        final formattedDate =
                            '${now.day} ${months[now.month - 1]}, ${now.year}';

                        setState(() {
                          _rfqRequests.insert(0, {
                            'number':
                                'RFQ #RFQ${6789 + _rfqRequests.length}',
                            'date': formattedDate,
                            'product': product,
                            'quantity':
                                'Quantity: $quantity ${quantity == 1 ? 'Unit' : 'Units'}',
                            'status': 'Pending',
                            'statusText': 'Status: Pending',
                            'action': 'View Details',
                          });

                          // Show the newly created request immediately.
                          _selectedTab = 0;
                        });

                        Navigator.pop(sheetContext);

                        ScaffoldMessenger.of(pageContext)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'New RFQ request created successfully',
                              ),
                            ),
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
                        'Submit RFQ',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    productController.dispose();
    quantityController.dispose();
  }

  // EMPTY RFQ

  Widget _emptyRfq() {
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
            Icons.description_outlined,
            size: 37,
            color: websiteTextGrey,
          ),
          SizedBox(height: 10),
          Text(
            'No RFQ requests found',
            style: TextStyle(
              fontSize: 13,
              color: websiteNavy,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'There are no RFQs in this category.',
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

  // NEW RFQ BUTTON

  Widget _button(
    String text, {
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 36,
        decoration: BoxDecoration(
          border: Border.all(color: websiteTeal),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Center(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 10.5,
              color: websiteTeal,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
