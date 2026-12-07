import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  static const Color _lightGrey = Color(0xFFF7F8F8);
  static const Color _textGrey = Color(0xFF777777);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 8,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 17,
            color: Colors.black87,
          ),
        ),
        title: const Text(
          'Earnings Overview',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.keyboard_arrow_down,
              size: 17,
              color: Colors.grey,
            ),
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$value selected'),
                  duration: const Duration(milliseconds: 900),
                ),
              );
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'This Month',
                child: Text('This Month'),
              ),
              PopupMenuItem(
                value: 'Last Month',
                child: Text('Last Month'),
              ),
              PopupMenuItem(
                value: 'This Year',
                child: Text('This Year'),
              ),
            ],
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  10,
                  8,
                  10,
                  15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTotalEarningsCard(),
                    const SizedBox(height: 8),
                    _buildSummaryCards(),
                    const SizedBox(height: 9),
                    _buildEarningsTrend(),
                    const SizedBox(height: 11),
                    _buildRecentTransactions(context),
                    const SizedBox(height: 14),
                    _buildDetailedReportButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 4,
      ),
    );
  }

  Widget _buildTotalEarningsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        13,
        14,
        13,
        13,
      ),
      decoration: BoxDecoration(
        color: websiteTeal,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Earnings',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 3),
          const Text(
            '₹ 12,45,000',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 2),
          Row(
            children: const [
              Icon(
                Icons.add,
                color: Colors.white,
                size: 8,
              ),
              Text(
                ' 18% vs Last Month',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 7,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Row(
      children: [
        Expanded(
          child: _summaryCard(
            amount: '₹ 8,75,000',
            label: 'Order Sales',
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: _summaryCard(
            amount: '₹ 2,10,000',
            label: 'Other Income',
          ),
        ),
        const SizedBox(width: 5),
        Expanded(
          child: _summaryCard(
            amount: '₹ 1,60,000',
            label: 'Pending Payout',
          ),
        ),
      ],
    );
  }

  Widget _summaryCard({
    required String amount,
    required String label,
  }) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(
        horizontal: 5,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: _lightGrey,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            amount,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 6.5,
              color: _textGrey,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEarningsTrend() {
    const heights = [
      22.0,
      37.0,
      28.0,
      45.0,
      32.0,
      40.0,
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        10,
        10,
        9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE7EAEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Earnings Trend',
            style: TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 55,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(
                heights.length,
                (index) {
                  return Container(
                    width: 12,
                    height: heights[index],
                    decoration: BoxDecoration(
                      color: websiteTeal,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(3),
                        topRight: Radius.circular(3),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentTransactions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Recent Transactions',
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 5),
        _transactionItem(
          order: 'Order #ORD12345',
          date: '12 May 2024',
          amount: '+ ₹ 1,25,00,000',
          onTap: () {
            _showTransactionDetails(
              context,
              'Order #ORD12345',
              '₹ 1,25,00,000',
            );
          },
        ),
        _transactionItem(
          order: 'Order #ORD12344',
          date: '10 May 2024',
          amount: '+ ₹ 22,00,000',
          onTap: () {
            _showTransactionDetails(
              context,
              'Order #ORD12344',
              '₹ 22,00,000',
            );
          },
        ),
      ],
    );
  }

  Widget _transactionItem({
    required String order,
    required String date,
    required String amount,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          vertical: 8,
          horizontal: 1,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Color(0xFFECECEC),
              width: 0.8,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    order,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 6.5,
                      color: _textGrey,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              amount,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: websiteTeal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedReportButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 31,
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Detailed earnings report opened',
              ),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: websiteNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(7),
          ),
        ),
        child: const Text(
          'View Detailed Report',
          style: TextStyle(
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  void _showTransactionDetails(
    BuildContext context,
    String order,
    String amount,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                order,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Transaction Amount',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: websiteTeal,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}
