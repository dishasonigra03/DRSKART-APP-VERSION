import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class SavedSearchesScreen extends StatefulWidget {
  const SavedSearchesScreen({super.key});

  @override
  State<SavedSearchesScreen> createState() =>
      _SavedSearchesScreenState();
}

class _SavedSearchesScreenState
    extends State<SavedSearchesScreen> {
  final List<Map<String, dynamic>> _savedSearches = [
    {
      'title': 'MRI Machines',
      'location': 'Location: Mumbai',
      'price': 'Price: ₹ 50L – ₹ 2 Cr',
      'image': 'assets/images/mri_machine.png',
      'alert': true,
      'expanded': false,
    },
    {
      'title': 'X-Ray Machines',
      'location': 'Location: Delhi',
      'price': 'Price: ₹ 5L – ₹ 50L',
      'image': 'assets/images/xray_machine.png',
      'alert': true,
      'expanded': false,
    },
    {
      'title': 'Ultrasound Machines',
      'location': 'Location: Bengaluru',
      'price': 'Price: ₹ 2L – ₹ 20L',
      'image': 'assets/images/ultrasound.png',
      'alert': true,
      'expanded': false,
    },
    {
      'title': 'Patient Monitors',
      'location': 'Location: All India',
      'price': 'Price: ₹ 10K – ₹ 5L',
      'image': 'assets/images/patient_monitor.png',
      'alert': true,
      'expanded': false,
    },
  ];

  bool _expandAll = false;

  // ==========================================================
  // SIDE MENU
  // ==========================================================

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  // ==========================================================
  // OPEN CART
  // ==========================================================

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  // ==========================================================
  // OPEN NOTIFICATIONS
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // SHOW MESSAGE
  // ==========================================================

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontSize: 12),
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // ==========================================================
  // TOGGLE ALERT
  // ==========================================================

  void _toggleAlert(int index) {
    setState(() {
      _savedSearches[index]['alert'] =
          !_savedSearches[index]['alert'];
    });

    _showMessage(
      '${_savedSearches[index]['title']} alerts '
      '${_savedSearches[index]['alert'] ? 'enabled' : 'disabled'}',
    );
  }

  // ==========================================================
  // EXPAND / COLLAPSE ALL
  // ==========================================================

  void _toggleExpandAll() {
    setState(() {
      _expandAll = !_expandAll;

      for (final search in _savedSearches) {
        search['expanded'] = _expandAll;
      }
    });
  }

  // ==========================================================
  // DELETE SAVED SEARCH
  // ==========================================================

  void _deleteSearch(int index) {
    final String title = _savedSearches[index]['title'];

    setState(() {
      _savedSearches.removeAt(index);
    });

    _showMessage('$title removed from saved searches');
  }

  // ==========================================================
  // NEW SEARCH ALERT DIALOG
  // ==========================================================

  void _showNewSearchDialog() {
    final TextEditingController controller =
        TextEditingController();

    String selectedLocation = 'All India';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              title: const Text(
                'New Search Alert',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Search name',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 7),
                    TextField(
                      controller: controller,
                      style: const TextStyle(fontSize: 12),
                      decoration: InputDecoration(
                        hintText: 'e.g. ECG Machines',
                        hintStyle: const TextStyle(
                          fontSize: 12,
                          color: websiteTextGrey,
                        ),
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 12,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide: const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide: const BorderSide(
                            color: websiteTeal,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Location',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 7),
                    DropdownButtonFormField<String>(
                      value: selectedLocation,
                      isExpanded: true,
                      style: const TextStyle(
                        fontSize: 12,
                        color: websiteNavy,
                      ),
                      decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(7),
                          borderSide: const BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'All India',
                          child: Text('All India'),
                        ),
                        DropdownMenuItem(
                          value: 'Mumbai',
                          child: Text('Mumbai'),
                        ),
                        DropdownMenuItem(
                          value: 'Delhi',
                          child: Text('Delhi'),
                        ),
                        DropdownMenuItem(
                          value: 'Bengaluru',
                          child: Text('Bengaluru'),
                        ),
                        DropdownMenuItem(
                          value: 'Pune',
                          child: Text('Pune'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedLocation = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'This creates a local saved-search entry in the current UI. '
                      'Notifications are not sent to a server.',
                      style: TextStyle(
                        fontSize: 10,
                        height: 1.4,
                        color: websiteTextGrey,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      fontSize: 12,
                      color: websiteTextGrey,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteNavy,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    final String title =
                        controller.text.trim();

                    if (title.isEmpty) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Please enter a search name',
                          ),
                        ),
                      );
                      return;
                    }

                    setState(() {
                      _savedSearches.add({
                        'title': title,
                        'location':
                            'Location: $selectedLocation',
                        'price': 'Price: Not specified',
                        'image':
                            'assets/images/mri_machine.png',
                        'alert': true,
                        'expanded': false,
                      });
                    });

                    Navigator.pop(dialogContext);
                    controller.dispose();
                    _showMessage('$title saved successfully');
                  },
                  child: const Text(
                    'Save Search',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      controller.dispose();
    });
  }

  // ==========================================================
  // BUILD
  // ==========================================================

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
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            12,
            13,
            12,
            12,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE

              Row(
                children: [
                  IconButton(
                    onPressed: () =>
                        Navigator.maybePop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 24,
                      minHeight: 32,
                    ),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 18,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Saved Searches',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Refresh saved searches',
                    onPressed: () {
                      setState(() {});
                      _showMessage(
                        'Saved searches refreshed',
                      );
                    },
                    icon: const Icon(
                      Icons.refresh,
                      size: 20,
                      color: websiteBlue,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 2),

              const Text(
                'Your saved search filters',
                style: TextStyle(
                  fontSize: 12,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 8),

              // SEARCH COUNT

              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: websiteLightTeal,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '${_savedSearches.length} saved searches',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const Spacer(),
                  TextButton(
                    onPressed: _savedSearches.isEmpty
                        ? null
                        : _toggleExpandAll,
                    child: Text(
                      _expandAll
                          ? 'Collapse All'
                          : 'Expand All',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: websiteBlue,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // SAVED SEARCH CARDS

              if (_savedSearches.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 30,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: websiteBorder),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.bookmark_border,
                        size: 36,
                        color: websiteTextGrey,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'No saved searches yet',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Create a search alert to keep track of equipment.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          height: 1.4,
                          color: websiteTextGrey,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...List.generate(
                  _savedSearches.length,
                  (index) => _searchCard(index),
                ),

              const SizedBox(height: 8),

              // NEW SEARCH ALERT BUTTON

              SizedBox(
                width: double.infinity,
                height: 40,
                child: OutlinedButton.icon(
                  onPressed: _showNewSearchDialog,
                  icon: const Icon(
                    Icons.add_alert_outlined,
                    size: 18,
                  ),
                  label: const Text(
                    'New Search Alert',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: websiteTeal,
                    side: const BorderSide(
                      color: websiteTeal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          const WebsiteBottomNavigation(),
    );
  }

  // ==========================================================
  // SEARCH CARD
  // ==========================================================

  Widget _searchCard(int index) {
    final Map<String, dynamic> search =
        _savedSearches[index];

    final bool alertEnabled = search['alert'] as bool;
    final bool expanded = search['expanded'] as bool;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: websiteBorder),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              setState(() {
                search['expanded'] = !expanded;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(9),
              child: Row(
                children: [
                  // PRODUCT IMAGE

                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: websiteLightTeal,
                      borderRadius: BorderRadius.circular(7),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      search['image'] as String,
                      width: 48,
                      height: 48,
                      fit: BoxFit.cover,
                      errorBuilder: (
                        context,
                        error,
                        stackTrace,
                      ) {
                        return const Center(
                          child: Icon(
                            Icons.medical_services_outlined,
                            size: 21,
                            color: websiteTextGrey,
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(width: 10),

                  // SEARCH DETAILS

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          search['title'] as String,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          search['location'] as String,
                          style: const TextStyle(
                            fontSize: 9,
                            color: websiteTextGrey,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          search['price'] as String,
                          style: const TextStyle(
                            fontSize: 9,
                            color: websiteTextGrey,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            Icon(
                              alertEnabled
                                  ? Icons.notifications_active
                                  : Icons.notifications_off_outlined,
                              size: 13,
                              color: alertEnabled
                                  ? websiteTeal
                                  : websiteTextGrey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              alertEnabled
                                  ? 'Alerts On'
                                  : 'Alerts Off',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: alertEnabled
                                    ? websiteTeal
                                    : websiteTextGrey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ALERT TOGGLE

                  IconButton(
                    tooltip: alertEnabled
                        ? 'Disable alerts'
                        : 'Enable alerts',
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 34,
                      minHeight: 34,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed: () => _toggleAlert(index),
                    icon: AnimatedSwitcher(
                      duration:
                          const Duration(milliseconds: 180),
                      child: Icon(
                        alertEnabled
                            ? Icons.notifications
                            : Icons.notifications_none,
                        key: ValueKey(alertEnabled),
                        size: 20,
                        color: alertEnabled
                            ? websiteTeal
                            : websiteTextGrey,
                      ),
                    ),
                  ),

                  // DELETE SEARCH

                  PopupMenuButton<String>(
                    tooltip: 'More options',
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.more_vert,
                      size: 19,
                      color: websiteTextGrey,
                    ),
                    onSelected: (value) {
                      if (value == 'delete') {
                        _deleteSearch(index);
                      } else if (value == 'details') {
                        setState(() {
                          search['expanded'] = true;
                        });
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(
                        value: 'details',
                        child: Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              size: 18,
                              color: websiteNavy,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'View details',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(
                              Icons.delete_outline,
                              size: 18,
                              color: Colors.red,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Remove search',
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // EXPANDABLE DETAILS

          AnimatedCrossFade(
            firstChild: const SizedBox(
              width: double.infinity,
            ),
            secondChild: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(
                12,
                0,
                12,
                12,
              ),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: websiteLightGrey,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Saved filter details',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                    const SizedBox(height: 7),
                    _detailRow(
                      Icons.location_on_outlined,
                      search['location'] as String,
                    ),
                    const SizedBox(height: 5),
                    _detailRow(
                      Icons.currency_rupee,
                      search['price'] as String,
                    ),
                    const SizedBox(height: 5),
                    _detailRow(
                      Icons.notifications_active_outlined,
                      alertEnabled
                          ? 'New listing alerts are enabled'
                          : 'New listing alerts are disabled',
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => _toggleAlert(index),
                        icon: Icon(
                          alertEnabled
                              ? Icons.notifications_off_outlined
                              : Icons.notifications_active_outlined,
                          size: 16,
                        ),
                        label: Text(
                          alertEnabled
                              ? 'Turn alerts off'
                              : 'Turn alerts on',
                          style: const TextStyle(
                            fontSize: 10,
                          ),
                        ),
                        style: TextButton.styleFrom(
                          foregroundColor: websiteBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            crossFadeState: expanded
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            duration: const Duration(milliseconds: 200),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _detailRow(IconData icon, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 15,
          color: websiteTeal,
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 10,
              height: 1.4,
              color: websiteTextGrey,
            ),
          ),
        ),
      ],
    );
  }
}
