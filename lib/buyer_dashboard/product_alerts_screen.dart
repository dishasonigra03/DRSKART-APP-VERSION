
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import 'package:drskart/buyer_dashboard/notifications_screen.dart';

class ProductAlertsScreen extends StatefulWidget {
  const ProductAlertsScreen({super.key});

  @override
  State<ProductAlertsScreen> createState() =>
      _ProductAlertsScreenState();
}

class _ProductAlertsScreenState extends State<ProductAlertsScreen> {
  final List<Map<String, dynamic>> _alerts = [
    {
      'name': 'Siemens MAGNETOM Skyra',
      'type': '3T MRI Machine',
      'price': 'Now: ₹ 1,25,00,000',
      'status': 'Price drop alert',
      'description': 'Price has dropped for this product.',
      'image': 'assets/images/mri_machine.png',
      'enabled': true,
    },
    {
      'name': 'Philips Affiniti 70',
      'type': 'Ultrasound System',
      'price': 'Now: ₹ 22,00,000',
      'status': 'Price drop alert',
      'description': 'Price has dropped for this product.',
      'image': 'assets/images/ultrasound.png',
      'enabled': true,
    },
    {
      'name': 'Mindray BeneVision N1',
      'type': 'Patient Monitor',
      'price': 'Back in stock',
      'status': 'This item is available now.',
      'description': 'This product is currently back in stock.',
      'image': 'assets/images/patient_monitor.png',
      'enabled': true,
    },
    {
      'name': 'GE Optima XR220amx',
      'type': 'X-Ray Machine',
      'price': 'Now: ₹ 18,50,000',
      'status': 'Price drop alert',
      'description': 'Price has dropped for this product.',
      'image': 'assets/images/xray_machine.png',
      'enabled': true,
    },
  ];

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontSize: 14),
          ),
          backgroundColor: websiteNavy,
          duration: const Duration(seconds: 1),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _toggleAlert(int index, {bool? value}) {
    setState(() {
      _alerts[index]['enabled'] =
          value ?? !(_alerts[index]['enabled'] as bool);
    });

    _showMessage(
      _alerts[index]['enabled'] as bool
          ? 'Alert enabled'
          : 'Alert disabled',
    );
  }

  void _showAlertDetails(BuildContext context, int index) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final alert = _alerts[index];
            final bool enabled = alert['enabled'] as bool;

            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              titlePadding: const EdgeInsets.fromLTRB(
                18,
                18,
                18,
                8,
              ),
              contentPadding: const EdgeInsets.fromLTRB(
                18,
                8,
                18,
                12,
              ),
              actionsPadding: const EdgeInsets.fromLTRB(
                12,
                0,
                12,
                12,
              ),
              title: Text(
                alert['name'] as String,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: websiteNavy,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        height: 130,
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: websiteLightGrey,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: websiteBorder,
                          ),
                        ),
                        child: Image.asset(
                          alert['image'] as String,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) {
                            return const Icon(
                              Icons.medical_services_outlined,
                              size: 48,
                              color: websiteBlue,
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      alert['type'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteTextGrey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      alert['price'] as String,
                      style: const TextStyle(
                        fontSize: 14,
                        color: websiteNavy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      alert['status'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      alert['description'] as String,
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteTextGrey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(color: websiteBorder),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Alert Status',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        Switch(
                          value: enabled,
                          activeThumbColor: websiteTeal,
                          onChanged: (value) {
                            _toggleAlert(index, value: value);
                            setDialogState(() {});
                          },
                        ),
                      ],
                    ),
                    Text(
                      enabled
                          ? 'You will receive alerts for this product.'
                          : 'Alerts are currently turned off.',
                      style: const TextStyle(
                        fontSize: 11,
                        color: websiteTextGrey,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(dialogContext),
                  child: const Text(
                    'Close',
                    style: TextStyle(
                      fontSize: 12,
                      color: websiteNavy,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _manageAlerts(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(18),
        ),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  12,
                  16,
                  16,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 42,
                      height: 4,
                      decoration: BoxDecoration(
                        color: websiteBorder,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Manage Alerts',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: websiteNavy,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              Navigator.pop(sheetContext),
                          icon: const Icon(
                            Icons.close,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Choose which product alerts you want to receive.',
                        style: TextStyle(
                          fontSize: 12,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: _alerts.length,
                        separatorBuilder: (_, __) =>
                            const Divider(
                          color: websiteBorder,
                          height: 1,
                        ),
                        itemBuilder: (context, index) {
                          final alert = _alerts[index];

                          return ListTile(
                            contentPadding:
                                const EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 4,
                            ),
                            leading: Container(
                              width: 44,
                              height: 44,
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: websiteLightGrey,
                                borderRadius:
                                    BorderRadius.circular(8),
                              ),
                              child: Image.asset(
                                alert['image'] as String,
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) {
                                  return const Icon(
                                    Icons.medical_services_outlined,
                                    color: websiteBlue,
                                    size: 25,
                                  );
                                },
                              ),
                            ),
                            title: Text(
                              alert['name'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: websiteNavy,
                              ),
                            ),
                            subtitle: Text(
                              alert['type'] as String,
                              style: const TextStyle(
                                fontSize: 11,
                                color: websiteTextGrey,
                              ),
                            ),
                            trailing: Switch(
                              value: alert['enabled'] as bool,
                              activeThumbColor: websiteTeal,
                              onChanged: (value) {
                                setState(() {
                                  _alerts[index]['enabled'] = value;
                                });
                                setSheetState(() {});
                                _showMessage(
                                  value
                                      ? 'Alert enabled'
                                      : 'Alert disabled',
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: ElevatedButton(
                        onPressed: () =>
                            Navigator.pop(sheetContext),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteNavy,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          'Done',
                          style: TextStyle(
                            fontSize: 13,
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
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
              onMenu: () => _openSideMenu(context),
              onCart: () => _openCart(context),
              onNotification: () =>
                  _openNotifications(context),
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
                InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.maybePop(context),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(
                      Icons.arrow_back,
                      size: 18,
                      color: websiteNavy,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text(
                    'Product Alerts',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: websiteNavy,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            const Padding(
              padding: EdgeInsets.only(left: 28),
              child: Text(
                'Stay updated on price drops and product availability.',
                style: TextStyle(
                  fontSize: 12,
                  color: websiteTextGrey,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ...List.generate(
              _alerts.length,
              (index) => _alert(index),
            ),
            const SizedBox(height: 8),
            _button(
              'Manage Alerts',
              onTap: () => _manageAlerts(context),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }

  Widget _alert(int index) {
    final alert = _alerts[index];
    final bool enabled = alert['enabled'] as bool;

    return GestureDetector(
      onTap: () => _showAlertDetails(context, index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: websiteBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: websiteLightGrey,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Image.asset(
                alert['image'] as String,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) {
                  return const Icon(
                    Icons.medical_services_outlined,
                    size: 30,
                    color: websiteBlue,
                  );
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    alert['name'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: enabled
                          ? websiteNavy
                          : websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    alert['type'] as String,
                    style: const TextStyle(
                      fontSize: 9.5,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    alert['status'] as String,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9.5,
                      color: enabled
                          ? websiteBlue
                          : websiteTextGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    alert['price'] as String,
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            IconButton(
              tooltip: enabled
                  ? 'Disable alert'
                  : 'Enable alert',
              onPressed: () => _toggleAlert(index),
              constraints: const BoxConstraints(
                minWidth: 36,
                minHeight: 36,
              ),
              padding: EdgeInsets.zero,
              icon: Icon(
                enabled
                    ? Icons.notifications_active
                    : Icons.notifications_off_outlined,
                size: 21,
                color: enabled
                    ? websiteTeal
                    : websiteTextGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(
    String text, {
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: websiteTeal),
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w600,
            color: websiteNavy,
          ),
        ),
      ),
    );
  }
}
