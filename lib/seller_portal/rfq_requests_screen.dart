import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class RfqRequestsScreen extends StatelessWidget {
  const RfqRequestsScreen({super.key});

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
          const SizedBox(height: 12),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 14,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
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
                    'RFQ Requests',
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

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Row(
              children: [
                _tab(
                  'All (7)',
                  true,
                ),
                _tab(
                  'Pending (3)',
                  false,
                ),
              ],
            ),
          ),

          const SizedBox(height: 7),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(
                bottom: 20,
              ),
              children: [
                _rfq(
                  id: '#RFQ679',
                  product: 'MRI Machine - 1.5 Tesla',
                  requestedBy:
                      'City Care Hospital',
                  quantity: '1 Unit',
                  deadline: '20 May 2024',
                  status: 'Pending',
                  statusColor: Colors.orange,
                ),

                _rfq(
                  id: '#RFQ6790',
                  product:
                      'Ultrasound System',
                  requestedBy:
                      'Apollo Hospital',
                  quantity: '2 Units',
                  deadline: '18 May 2024',
                  status: 'Responded',
                  statusColor: Colors.green,
                ),

                _rfq(
                  id: '#RFQ6791',
                  product:
                      'X-Ray Machine',
                  requestedBy:
                      'Medlife Hospital',
                  quantity: '1 Unit',
                  deadline: '22 May 2024',
                  status: 'Responded',
                  statusColor: Colors.green,
                ),

                _rfq(
                  id: '#RFQ6792',
                  product:
                      'Patient Monitor',
                  requestedBy:
                      'Care Diagnostics',
                  quantity: '5 Units',
                  deadline: '25 May 2024',
                  status: 'Pending',
                  statusColor: Colors.orange,
                ),

                const SizedBox(height: 10),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                  ),
                  child: WebsiteBlueButton(
                    text: '+ Create New Quote',
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  Widget _tab(
    String text,
    bool selected,
  ) {
    return Container(
      margin: const EdgeInsets.only(right: 7),
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: selected
            ? websiteTeal
            : websiteLightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: selected
              ? Colors.white
              : websiteTextGrey,
        ),
      ),
    );
  }

  Widget _rfq({
    required String id,
    required String product,
    required String requestedBy,
    required String quantity,
    required String deadline,
    required String status,
    required Color statusColor,
  }) {
    return InkWell(
      onTap: () {},
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 1,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 4,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: websiteBorder,
            ),
          ),
        ),
        child: Row(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'RFQ $id',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    product,
                    style: const TextStyle(
                      fontSize: 9,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    'Requested by: $requestedBy',
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    'Qty: $quantity  |  Deadline: $deadline',
                    style: const TextStyle(
                      fontSize: 8,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 7,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: statusColor.withValues(
                  alpha: 0.10,
                ),
                borderRadius:
                    BorderRadius.circular(8),
              ),
              child: Text(
                status,
                style: TextStyle(
                  fontSize: 7,
                  fontWeight: FontWeight.w600,
                  color: statusColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
