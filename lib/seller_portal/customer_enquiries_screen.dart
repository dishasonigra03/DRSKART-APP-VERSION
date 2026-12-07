import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../services/inquiry_service.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class CustomerEnquiriesScreen extends StatefulWidget {
  const CustomerEnquiriesScreen({super.key});

  @override
  State<CustomerEnquiriesScreen> createState() =>
      _CustomerEnquiriesScreenState();
}

class _CustomerEnquiriesScreenState
    extends State<CustomerEnquiriesScreen> {
  int _selectedTab = 0;
  bool _isLoading = true;

  List<Map<String, dynamic>> _enquiries = [];

  @override
  void initState() {
    super.initState();
    _loadSellerInquiries();
  }

  Future<void> _loadSellerInquiries() async {
    try {
      final list = await InquiryService.getSellerInquiries();
      if (mounted) {
        setState(() {
          if (list.isNotEmpty) {
            _enquiries = list.map((item) {
              final firstName = (item['buyer_first_name'] ?? '').toString();
              final lastName = (item['buyer_last_name'] ?? '').toString();
              final fullName = '$firstName $lastName'.trim();
              final buyerName = fullName.isNotEmpty
                  ? fullName
                  : (item['buyer_email'] ?? 'Prospective Buyer').toString();
              final initial = buyerName.isNotEmpty ? buyerName[0].toUpperCase() : 'B';
              final status = (item['status'] ?? 'New').toString();

              return {
                'initial': initial,
                'name': buyerName,
                'message': 'Enquiry for ${(item['equipment_name'] ?? 'Medical Equipment')}',
                'time': _formatTime(item['created_at']),
                'status': status.toLowerCase() == 'replied' ? 'Replied' : 'New',
              };
            }).toList();
          } else {
            _enquiries = [
              {
                'initial': 'C',
                'name': 'City Care Hospital',
                'message': 'Enquiry about MRI Machine',
                'time': '10:30 AM',
                'status': 'New',
              },
              {
                'initial': 'A',
                'name': 'Apollo Hospital',
                'message': 'Interested in Anesthesia Machine',
                'time': 'Yesterday',
                'status': 'Replied',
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

  String _formatTime(dynamic dateStr) {
    if (dateStr == null) return 'Recent';
    try {
      final dt = DateTime.parse(dateStr.toString());
      final now = DateTime.now();
      final diff = now.difference(dt);
      if (diff.inHours < 24) {
        return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
      } else if (diff.inDays == 1) {
        return 'Yesterday';
      } else {
        return '${diff.inDays} days ago';
      }
    } catch (_) {
      return 'Recent';
    }
  }



  // ==========================================================
  // FILTERED ENQUIRIES
  // ==========================================================

  List<Map<String, dynamic>> get _filteredEnquiries {
    switch (_selectedTab) {
      case 1:
        return _enquiries
            .where(
              (enquiry) => enquiry['status'] == 'New',
            )
            .toList();

      case 2:
        return _enquiries
            .where(
              (enquiry) => enquiry['status'] == 'Replied',
            )
            .toList();

      default:
        return _enquiries;
    }
  }

  // ==========================================================
  // COUNTS
  // ==========================================================

  int get _allCount => _enquiries.length;

  int get _unreadCount {
    return _enquiries
        .where(
          (enquiry) => enquiry['status'] == 'New',
        )
        .length;
  }

  int get _repliedCount {
    return _enquiries
        .where(
          (enquiry) => enquiry['status'] == 'Replied',
        )
        .length;
  }

  // ==========================================================
  // SELECT TAB
  // ==========================================================

  void _selectTab(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  // ==========================================================
  // BUILD
  // ==========================================================

  @override
  Widget build(BuildContext context) {
    final enquiries = _filteredEnquiries;

    return Scaffold(
      backgroundColor: Colors.white,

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

      body: Column(
        children: [
          const SizedBox(height: 12),

          // ====================================================
          // PAGE TITLE
          // ====================================================

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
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
                    'Customer Enquiries',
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

          // ====================================================
          // LEFT-ALIGNED TABS
          // ====================================================

          Align(
            alignment: Alignment.centerLeft,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(
                left: 12,
                right: 12,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _tab(
                    'All ($_allCount)',
                    0,
                  ),
                  _tab(
                    'Unread ($_unreadCount)',
                    1,
                  ),
                  _tab(
                    'Replied ($_repliedCount)',
                    2,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // ====================================================
          // ENQUIRIES
          // ====================================================

          Expanded(
            child: _isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(websiteTeal),
                    ),
                  )
                : enquiries.isEmpty
                    ? _emptyState()
                    : ListView.builder(
                    padding: const EdgeInsets.only(
                      bottom: 15,
                    ),
                    itemCount: enquiries.length + 1,
                    itemBuilder: (context, index) {
                      // ----------------------------------------
                      // VIEW ALL BUTTON
                      // ----------------------------------------

                      if (index == enquiries.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 34,
                            child: ElevatedButton(
                              onPressed: () {
                                _selectTab(0);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: websiteNavy,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(6),
                                ),
                              ),
                              child: const Text(
                                'View All Enquiries',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      final enquiry = enquiries[index];

                      return _enquiry(
                        enquiry: enquiry,
                      );
                    },
                  ),
          ),
        ],
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ==========================================================
  // TAB
  // ==========================================================

  Widget _tab(
    String text,
    int index,
  ) {
    final bool selected =
        _selectedTab == index;

    return GestureDetector(
      onTap: () {
        _selectTab(index);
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
      ),
    );
  }

  // ==========================================================
  // ENQUIRY CARD
  // ==========================================================

  Widget _enquiry({
    required Map<String, dynamic> enquiry,
  }) {
    final bool isNew =
        enquiry['status'] == 'New';

    final Color statusColor =
        isNew ? Colors.blue : Colors.green;

    return InkWell(
      onTap: () {
        _openEnquiry(enquiry);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 1,
        ),
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 3,
        ),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: websiteBorder,
            ),
          ),
        ),
        child: Row(
          children: [
            // ==================================================
            // CUSTOMER ICON
            // ==================================================

            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: isNew
                    ? Colors.blue.shade50
                    : Colors.green.shade50,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  enquiry['initial'],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: websiteTeal,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 10),

            // ==================================================
            // CUSTOMER DETAILS
            // ==================================================

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    enquiry['name'],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isNew
                          ? FontWeight.w700
                          : FontWeight.w600,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    enquiry['message'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 9,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            // ==================================================
            // TIME + STATUS
            // ==================================================

            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.end,
              children: [
                Text(
                  enquiry['time'],
                  style: const TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 5),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(
                      alpha: 0.10,
                    ),
                    borderRadius:
                        BorderRadius.circular(8),
                  ),
                  child: Text(
                    enquiry['status'],
                    style: TextStyle(
                      fontSize: 7,
                      fontWeight: FontWeight.w600,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(width: 4),

            const Icon(
              Icons.chevron_right,
              size: 16,
              color: websiteTextGrey,
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // OPEN ENQUIRY
  // ==========================================================

  void _openEnquiry(
    Map<String, dynamic> enquiry,
  ) {
    if (enquiry['status'] == 'New') {
      setState(() {
        enquiry['status'] = 'Replied';
      });
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(
            16,
            18,
            16,
            25,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22,
                    backgroundColor:
                        Colors.blue.shade50,
                    child: Text(
                      enquiry['initial'],
                      style: const TextStyle(
                        color: websiteTeal,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: Text(
                      enquiry['name'],
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ),

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.close,
                      size: 19,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              const Text(
                'Enquiry',
                style: TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                enquiry['message'],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 14,
                    color: websiteTextGrey,
                  ),
                  const SizedBox(width: 5),
                  Text(
                    enquiry['time'],
                    style: const TextStyle(
                      fontSize: 9,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);

                    _showReplyDialog(enquiry);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteTeal,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(7),
                    ),
                  ),
                  child: const Text(
                    'Reply to Customer',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ==========================================================
  // REPLY DIALOG
  // ==========================================================

  void _showReplyDialog(
    Map<String, dynamic> enquiry,
  ) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Reply to ${enquiry['name']}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: TextField(
            controller: controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Type your reply...',
              hintStyle: const TextStyle(
                fontSize: 10,
                color: websiteTextGrey,
              ),
              border: OutlineInputBorder(
                borderRadius:
                    BorderRadius.circular(7),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Cancel',
                style: TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  enquiry['status'] = 'Replied';
                });

                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Reply sent successfully',
                    ),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Send',
                style: TextStyle(
                  fontSize: 10,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // EMPTY STATE
  // ==========================================================

  Widget _emptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.chat_bubble_outline,
              size: 40,
              color: websiteTextGrey,
            ),

            const SizedBox(height: 10),

            const Text(
              'No enquiries found',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              _selectedTab == 1
                  ? 'You have no unread enquiries.'
                  : 'You have no replied enquiries.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 9,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 12),

            OutlinedButton(
              onPressed: () {
                _selectTab(0);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: websiteTeal,
                side: const BorderSide(
                  color: websiteTeal,
                ),
              ),
              child: const Text(
                'View All',
                style: TextStyle(
                  fontSize: 9,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
