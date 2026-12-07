import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'upi_payment_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
class NetBankingScreen extends StatefulWidget {
  final String amount;

  const NetBankingScreen({
    super.key,
    this.amount = '₹ 1,73,46,000',
  });

  @override
  State<NetBankingScreen> createState() =>
      _NetBankingScreenState();
}

class _NetBankingScreenState extends State<NetBankingScreen> {
  String? selectedBank;

  final List<_Bank> banks = const [
    _Bank(
      name: 'State Bank of India',
      shortName: 'SBI',
      color: Color(0xFF202B88),
    ),
    _Bank(
      name: 'HDFC Bank',
      shortName: 'HDFC',
      color: Color(0xFF1264A3),
    ),
    _Bank(
      name: 'ICICI Bank',
      shortName: 'ICICI',
      color: Color(0xFFFF6B00),
    ),
    _Bank(
      name: 'Axis Bank',
      shortName: 'AXIS',
      color: Color(0xFFB92767),
    ),
    _Bank(
      name: 'Kotak Mahindra Bank',
      shortName: 'KOT',
      color: Color(0xFFE92C31),
    ),
    _Bank(
      name: 'Other Banks',
      shortName: '••',
      color: Color(0xFF9E9E9E),
    ),
  ];

  void _selectBank(_Bank bank) {
    setState(() {
      selectedBank = bank.name;
    });

    if (bank.name == 'Other Banks') {
      _showOtherBanks();
    } else {
      _showBankConfirmation(bank);
    }
  }

  void _showOtherBanks() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (context) {
        final otherBanks = [
          'Bank of Baroda',
          'Punjab National Bank',
          'Canara Bank',
          'Union Bank of India',
          'Indian Bank',
        ];

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              20,
              18,
              20,
              20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select Your Bank',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 10),
                ...otherBanks.map(
                  (bank) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      bank,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.chevron_right,
                    ),
                    onTap: () {
                      Navigator.pop(context);

                      _showBankConfirmation(
                        _Bank(
                          name: bank,
                          shortName:
                              bank.substring(0, 2).toUpperCase(),
                          color: websiteTeal,
                        ),
                      );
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

  void _showBankConfirmation(_Bank bank) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Continue to Bank',
            style: TextStyle(
              color: websiteNavy,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'You will be redirected to ${bank.name} to complete your payment.',
            style: const TextStyle(
              fontSize: 12,
              color: websiteTextGrey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderSuccessScreen(
                      paymentMethod: 'Net Banking',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              child: const Text('Continue'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------------------------------------------
      // SHARED WEBSITE HEADER
      // ------------------------------------------------------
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

      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  14,
                  10,
                  14,
                  20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Net Banking',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 10),

                    _AmountCard(
                      amount: widget.amount,
                    ),

                    const SizedBox(height: 17),

                    const Text(
                      'Select Your Bank',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 8),

                    ...banks.map(
                      (bank) => _BankOption(
                        bank: bank,
                        selected: selectedBank == bank.name,
                        onTap: () => _selectBank(bank),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Center(
                      child: Text(
                        '🔒 100% Secure Banking',
                        style: TextStyle(
                          fontSize: 9,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

class _AmountCard extends StatelessWidget {
  final String amount;

  const _AmountCard({
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: 8,
                  color: websiteTextGrey,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const Spacer(),
          const Text(
            'View Details ›',
            style: TextStyle(
              fontSize: 9,
              color: websiteTeal,
            ),
          ),
        ],
      ),
    );
  }
}

class _Bank {
  final String name;
  final String shortName;
  final Color color;

  const _Bank({
    required this.name,
    required this.shortName,
    required this.color,
  });
}

class _BankOption extends StatelessWidget {
  final _Bank bank;
  final bool selected;
  final VoidCallback onTap;

  const _BankOption({
    required this.bank,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 43,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: selected
              ? websiteLightTeal
              : Colors.white,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: selected
                ? websiteTeal
                : websiteBorder,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: bank.color,
                borderRadius: BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: Text(
                bank.shortName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 7,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                bank.name,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const Icon(
              Icons.chevron_right,
              size: 17,
              color: Colors.black54,
            ),
          ],
        ),
      ),
    );
  }
}
