import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../website/website_widgets.dart';

class SellerWalletScreen extends StatelessWidget {
  const SellerWalletScreen({super.key});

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
          'Seller Wallet',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_none,
              size: 19,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 3),
        ],
      ),

      // ========================================================
      // BODY
      // ========================================================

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
                    _buildWalletCard(context),
                    const SizedBox(height: 7),
                    _buildBalanceBreakdown(),
                    const SizedBox(height: 10),
                    _buildRecentTransactions(context),
                    const SizedBox(height: 13),
                    _buildTransactionHistoryButton(context),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ========================================================
      // WEBSITE BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 4,
      ),
    );
  }

  // ==========================================================
  // WALLET CARD
  // ==========================================================

  Widget _buildWalletCard(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        13,
        13,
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
            'Wallet Balance',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            '₹ 1,60,000',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Available Balance',
            style: TextStyle(
              color: Colors.white,
              fontSize: 7,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 22,
            child: ElevatedButton(
              onPressed: () {
                _showWithdrawDialog(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: websiteTeal,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              child: const Text(
                'Withdraw',
                style: TextStyle(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // BALANCE BREAKDOWN
  // ==========================================================

  Widget _buildBalanceBreakdown() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(
        10,
        11,
        10,
        9,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xFFE8EAEA),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Balance Breakdown',
            style: TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 7),
          _balanceRow(
            'Available Balance',
            '₹ 1,60,000',
          ),
          _balanceRow(
            'Pending Payout',
            '₹ 75,000',
          ),
          _balanceRow(
            'On Hold',
            '₹ 15,000',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Divider(
              height: 1,
              color: Color(0xFFEAEAEA),
            ),
          ),
          _balanceRow(
            'Total Balance',
            '₹ 2,50,000',
            bold: true,
          ),
        ],
      ),
    );
  }

  Widget _balanceRow(
    String label,
    String amount, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 7.5,
                color: bold
                    ? Colors.black87
                    : _textGrey,
                fontWeight: bold
                    ? FontWeight.w600
                    : FontWeight.w400,
              ),
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              fontSize: 7.5,
              color: Colors.black87,
              fontWeight: bold
                  ? FontWeight.w700
                  : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // RECENT TRANSACTIONS
  // ==========================================================

  Widget _buildRecentTransactions(
    BuildContext context,
  ) {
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

        _walletTransaction(
          title: 'Payout to Bank',
          date: '10 May 2024',
          amount: '- ₹ 1,00,000',
          isDebit: true,
          onTap: () {
            _showTransactionDetails(
              context,
              'Payout to Bank',
              '- ₹ 1,00,000',
            );
          },
        ),

        _walletTransaction(
          title: 'Order #ORD12345',
          date: '12 May 2024',
          amount: '+ ₹ 1,25,00,000',
          isDebit: false,
          onTap: () {
            _showTransactionDetails(
              context,
              'Order #ORD12345',
              '+ ₹ 1,25,00,000',
            );
          },
        ),
      ],
    );
  }

  Widget _walletTransaction({
    required String title,
    required String date,
    required String amount,
    required bool isDebit,
    VoidCallback? onTap,
  }) {
    final Color amountColor =
        isDebit ? Colors.red : websiteTeal;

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
                    title,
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
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: amountColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // TRANSACTION HISTORY BUTTON
  // ==========================================================

  Widget _buildTransactionHistoryButton(
    BuildContext context,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 30,
      child: ElevatedButton(
        onPressed: () {
          _showTransactionHistory(context);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: websiteNavy,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: const Text(
          'Transaction History',
          style: TextStyle(
            fontSize: 8.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // ==========================================================
  // WITHDRAW DIALOG
  // ==========================================================

  void _showWithdrawDialog(
    BuildContext context,
  ) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Withdraw Money',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Available Balance: ₹ 1,60,000',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  prefixText: '₹ ',
                  hintText: 'Enter amount',
                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(8),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  SnackBar(
                    content: Text(
                      controller.text.isEmpty
                          ? 'Please enter an amount'
                          : 'Withdrawal request submitted',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
              ),
              child: const Text('Withdraw'),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // TRANSACTION DETAILS
  // ==========================================================

  void _showTransactionDetails(
    BuildContext context,
    String title,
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
                title,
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
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: amount.startsWith('-')
                      ? Colors.red
                      : websiteTeal,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // TRANSACTION HISTORY
  // ==========================================================

  void _showTransactionHistory(
    BuildContext context,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        return SizedBox(
          height:
              MediaQuery.of(context).size.height * 0.65,
          child: Column(
            children: [
              const SizedBox(height: 12),

              Container(
                width: 35,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius:
                      BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Transaction History',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(15),
                  children: const [
                    _HistoryItem(
                      title: 'Order #ORD12345',
                      date: '12 May 2024',
                      amount: '+ ₹ 1,25,00,000',
                      color: websiteTeal,
                    ),
                    _HistoryItem(
                      title: 'Payout to Bank',
                      date: '10 May 2024',
                      amount: '- ₹ 1,00,000',
                      color: Colors.red,
                    ),
                    _HistoryItem(
                      title: 'Order #ORD12344',
                      date: '10 May 2024',
                      amount: '+ ₹ 22,00,000',
                      color: websiteTeal,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// HISTORY ITEM
// ============================================================

class _HistoryItem extends StatelessWidget {
  final String title;
  final String date;
  final String amount;
  final Color color;

  const _HistoryItem({
    required this.title,
    required this.date,
    required this.amount,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 13,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFECECEC),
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
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
