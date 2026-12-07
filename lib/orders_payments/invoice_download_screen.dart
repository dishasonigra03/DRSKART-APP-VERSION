import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class InvoiceDownloadScreen extends StatelessWidget {
  const InvoiceDownloadScreen({super.key});

  void _downloadInvoice(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Invoice downloaded successfully'),
        backgroundColor: websiteTeal,
      ),
    );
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


            // --------------------------------------------------------
            // CONTENT
            // --------------------------------------------------------

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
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
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Invoice',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 8),

                    // ------------------------------------------------
                    // INVOICE CARD
                    // ------------------------------------------------

                    const _InvoiceCard(),

                    const SizedBox(height: 12),

                    // ------------------------------------------------
                    // PAYMENT CARD
                    // ------------------------------------------------

                    const _PaymentCard(),

                    const SizedBox(height: 15),

                    // ------------------------------------------------
                    // DOWNLOAD INVOICE BUTTON
                    // ------------------------------------------------

                    WebsiteBlueButton(
                      text: 'Download Invoice',
                      onPressed: () {
                        _downloadInvoice(context);
                      },
                    ),

                    const SizedBox(height: 14),

                    const Center(
                      child: Text(
                        'Thank you for shopping with DrsKart!',
                        style: TextStyle(
                          fontSize: 8,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 2),

                    const Center(
                      child: Text(
                        'This is a computer generated invoice.',
                        style: TextStyle(
                          fontSize: 7,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------------

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ================================================================
// INVOICE CARD
// ================================================================

class _InvoiceCard extends StatelessWidget {
  const _InvoiceCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: [
          // ----------------------------------------------------------
          // INVOICE HEADER INSIDE CARD
          // ----------------------------------------------------------

          Row(
            children: [
              // Keep invoice branding inside the invoice itself.
              // Main page header uses the shared WebsiteHeader/logo.
              Image.asset(
                'assets/images/drskart_logo.jpg',
                width: 72,
                height: 25,
                fit: BoxFit.contain,
                errorBuilder: (
                  context,
                  error,
                  stackTrace,
                ) {
                  return const Text(
                    'DrsKart',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: websiteNavy,
                    ),
                  );
                },
              ),

              const Spacer(),

              const Text(
                'INVOICE',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),

          const Divider(height: 18),

          // ----------------------------------------------------------
          // CUSTOMER INFORMATION
          // ----------------------------------------------------------

          const _InvoiceInfo(
            label: 'Invoice To',
            value: 'Aditya Gupta',
          ),

          const SizedBox(height: 3),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'C-108, Sector 15, Vashi, Navi Mumbai - 400703\n'
              'Phone: +91 98765 43210',
              style: TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(height: 9),

          const _InvoiceInfo(
            label: 'Invoice No.',
            value: 'INV12567890',
          ),

          const _InvoiceInfo(
            label: 'Invoice Date',
            value: '18 May 2024',
          ),

          const Divider(height: 18),

          // ----------------------------------------------------------
          // TABLE HEADER
          // ----------------------------------------------------------

          Row(
            children: const [
              Expanded(
                flex: 5,
                child: Text(
                  'Item',
                  style: _tableHeaderStyle,
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  'Qty',
                  style: _tableHeaderStyle,
                  textAlign: TextAlign.center,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Unit Price',
                  style: _tableHeaderStyle,
                  textAlign: TextAlign.right,
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Amount',
                  style: _tableHeaderStyle,
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ----------------------------------------------------------
          // ITEMS
          // ----------------------------------------------------------

          const _InvoiceItem(
            name: 'Siemens MAGNETOM Skyra 3T MRI',
            qty: '1',
            unitPrice: '₹1,25,00,000',
            amount: '₹1,25,00,000',
          ),

          const _InvoiceItem(
            name: 'Philips Affiniti 70',
            qty: '1',
            unitPrice: '₹22,00,000',
            amount: '₹22,00,000',
          ),

          const Divider(height: 16),

          // ----------------------------------------------------------
          // TOTALS
          // ----------------------------------------------------------

          _totalRow(
            'Subtotal (2 items)',
            '₹1,47,00,000',
          ),

          _totalRow(
            'Shipping Charges',
            'FREE',
          ),

          _totalRow(
            'GST (18%)',
            '₹26,46,000',
          ),

          const Divider(height: 14),

          _totalRow(
            'Total Amount',
            '₹1,73,46,000',
            bold: true,
          ),
        ],
      ),
    );
  }

  static const TextStyle _tableHeaderStyle = TextStyle(
    fontSize: 7,
    fontWeight: FontWeight.w700,
    color: websiteTextGrey,
  );

  Widget _totalRow(
    String label,
    String value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 3,
      ),
      child: Row(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 7,
              fontWeight: bold
                  ? FontWeight.w700
                  : FontWeight.normal,
              color: websiteTextGrey,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 9 : 7,
              fontWeight: bold
                  ? FontWeight.w800
                  : FontWeight.w600,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// INVOICE INFO
// ================================================================

class _InvoiceInfo extends StatelessWidget {
  final String label;
  final String value;

  const _InvoiceInfo({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 7,
            color: websiteTextGrey,
          ),
        ),

        const Spacer(),

        Text(
          value,
          style: const TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

// ================================================================
// INVOICE ITEM
// ================================================================

class _InvoiceItem extends StatelessWidget {
  final String name;
  final String qty;
  final String unitPrice;
  final String amount;

  const _InvoiceItem({
    required this.name,
    required this.qty,
    required this.unitPrice,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 4,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 7,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Expanded(
            flex: 1,
            child: Text(
              qty,
              style: const TextStyle(
                fontSize: 7,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              unitPrice,
              style: const TextStyle(
                fontSize: 7,
              ),
              textAlign: TextAlign.right,
            ),
          ),

          Expanded(
            flex: 2,
            child: Text(
              amount,
              style: const TextStyle(
                fontSize: 7,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// PAYMENT CARD
// ================================================================

class _PaymentCard extends StatelessWidget {
  const _PaymentCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        border: Border.all(
          color: websiteBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Column(
        children: [
          _InvoiceInfo(
            label: 'Payment Method',
            value: 'UPI',
          ),

          SizedBox(height: 4),

          _InvoiceInfo(
            label: 'Transaction ID',
            value: 'UPI/416512345678',
          ),
        ],
      ),
    );
  }
}