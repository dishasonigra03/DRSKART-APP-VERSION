
import 'package:flutter/material.dart';

import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedFilter = 0;

  final List<String> _filters = [
    'All',
    'Unread',
    'Orders',
    'Alerts',
  ];

  final List<Map<String, dynamic>> _notifications = [
    {
      'icon': Icons.check_circle,
      'title': 'Order Confirmed',
      'description': 'Your order #ORD12345 has been confirmed.',
      'time': '10 May, 2024 · 10:30 AM',
      'category': 'Orders',
      'read': false,
    },
    {
      'icon': Icons.chat_bubble_outline,
      'title': 'New Message',
      'description':
          'You have a new message from MedEquip Solutions.',
      'time': '10 May, 2024 · 09:15 AM',
      'category': 'Alerts',
      'read': false,
    },
    {
      'icon': Icons.remove_circle_outline,
      'title': 'Price Alert',
      'description': 'Siemens SOMATOM Skyra price dropped.',
      'time': '09 May, 2024 · 03:00 PM',
      'category': 'Alerts',
      'read': true,
    },
    {
      'icon': Icons.description_outlined,
      'title': 'RFQ Update',
      'description': 'Your RFQ #RFQ6789 has a new response.',
      'time': '09 May, 2024 · 02:00 PM',
      'category': 'Alerts',
      'read': false,
    },
    {
      'icon': Icons.waving_hand_outlined,
      'title': 'Welcome to DrsKart!',
      'description':
          'Thank you for joining DrsKart marketplace.',
      'time': '08 May, 2024 · 11:00 AM',
      'category': 'Alerts',
      'read': true,
    },
  ];

  List<Map<String, dynamic>> get _filteredNotifications {
    switch (_selectedFilter) {
      case 0:
        return _notifications;
      case 1:
        return _notifications
            .where((notification) => notification['read'] == false)
            .toList();
      case 2:
        return _notifications
            .where((notification) =>
                notification['category'] == 'Orders')
            .toList();
      case 3:
        return _notifications
            .where((notification) =>
                notification['category'] == 'Alerts')
            .toList();
      default:
        return _notifications;
    }
  }

  int get _unreadCount => _notifications
      .where((notification) => notification['read'] == false)
      .length;

  void _selectFilter(int index) {
    setState(() => _selectedFilter = index);
  }

  void _markAsRead(int index) {
    setState(() => _notifications[index]['read'] = true);
  }

  void _markAllAsRead() {
    setState(() {
      for (final notification in _notifications) {
        notification['read'] = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications() {
    // Already on the Notifications screen.
  }

  void _openNotification(
    Map<String, dynamic> notification,
    int originalIndex,
  ) {
    _markAsRead(originalIndex);

    if (notification['title'] == 'New Message') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ChatScreen(),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => NotificationDetailScreen(
          title: notification['title'] as String,
          description: notification['description'] as String,
          time: notification['time'] as String,
          icon: notification['icon'] as IconData,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredNotifications = _filteredNotifications;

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
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(12, 13, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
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
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notifications',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'All your notifications',
                          style: TextStyle(
                            fontSize: 12,
                            color: websiteTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_unreadCount > 0)
                    GestureDetector(
                      onTap: _markAllAsRead,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: websiteLightTeal,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '$_unreadCount unread',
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
              const SizedBox(height: 10),
              _filterTabs(),
              const SizedBox(height: 10),
              if (_unreadCount > 0)
                GestureDetector(
                  onTap: _markAllAsRead,
                  child: Container(
                    width: double.infinity,
                    height: 30,
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: websiteBorder),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Center(
                      child: Text(
                        'Mark all as read',
                        style: TextStyle(
                          fontSize: 10,
                          color: websiteTeal,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              if (filteredNotifications.isEmpty)
                _emptyNotifications()
              else
                ...filteredNotifications.map((notification) {
                  final originalIndex =
                      _notifications.indexOf(notification);
                  return _notificationCard(
                    notification,
                    originalIndex,
                  );
                }),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 0,
      ),
    );
  }

  Widget _filterTabs() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: List.generate(_filters.length, (index) {
          final bool active = _selectedFilter == index;
          int count = 0;

          if (index == 1) {
            count = _unreadCount;
          } else if (index == 2) {
            count = _notifications
                .where((n) => n['category'] == 'Orders')
                .length;
          } else if (index == 3) {
            count = _notifications
                .where((n) => n['category'] == 'Alerts')
                .length;
          }

          return GestureDetector(
            onTap: () => _selectFilter(index),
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
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _filters[index],
                    style: TextStyle(
                      fontSize: 10,
                      color: active
                          ? Colors.white
                          : websiteTextGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (count > 0) ...[
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: active ? Colors.white : websiteTeal,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 8,
                          color:
                              active ? websiteTeal : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _notificationCard(
    Map<String, dynamic> notification,
    int originalIndex,
  ) {
    final bool isRead = notification['read'] == true;
    final IconData icon = notification['icon'] as IconData;

    return GestureDetector(
      onTap: () => _openNotification(notification, originalIndex),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: isRead ? Colors.white : const Color(0xFFF8FCFF),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isRead
                ? websiteBorder
                : const Color(0xFFD8EAF7),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 13,
                color: websiteTeal,
              ),
            ),
            const SizedBox(width: 9),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    notification['title'] as String,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    notification['description'] as String,
                    style: const TextStyle(
                      fontSize: 9.5,
                      color: websiteTextGrey,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    notification['time'] as String,
                    style: const TextStyle(
                      fontSize: 8.8,
                      color: websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 5),
            if (!isRead)
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(top: 4, right: 2),
                decoration: const BoxDecoration(
                  color: websiteBlue,
                  shape: BoxShape.circle,
                ),
              )
            else
              const SizedBox(width: 9),
          ],
        ),
      ),
    );
  }

  Widget _emptyNotifications() {
    String message;

    switch (_selectedFilter) {
      case 1:
        message = 'You have no unread notifications.';
        break;
      case 2:
        message = 'You have no order notifications.';
        break;
      case 3:
        message = 'You have no alert notifications.';
        break;
      default:
        message = 'You have no notifications.';
    }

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
      child: Column(
        children: [
          const Icon(
            Icons.notifications_off_outlined,
            size: 35,
            color: websiteTextGrey,
          ),
          const SizedBox(height: 10),
          const Text(
            'No notifications',
            style: TextStyle(
              fontSize: 13,
              color: websiteNavy,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              color: websiteTextGrey,
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================================
// NOTIFICATION DETAIL SCREEN
// ==========================================================

class NotificationDetailScreen extends StatelessWidget {
  final String title;
  final String description;
  final String time;
  final IconData icon;

  const NotificationDetailScreen({
    super.key,
    required this.title,
    required this.description,
    required this.time,
    required this.icon,
  });

  String get _detailMessage {
    switch (title) {
      case 'Order Confirmed':
        return 'Order ID: ORD12345\n\n'
            'Your order has been confirmed successfully. '
            'Keep this order ID for your reference.\n\n'
            'Order status: Confirmed';
      case 'Price Alert':
        return 'Product: Siemens SOMATOM Skyra\n\n'
            'The price of this medical imaging equipment has dropped. '
            'Contact the seller to confirm the current price and availability.';
      case 'RFQ Update':
        return 'RFQ ID: RFQ6789\n\n'
            'A seller has responded to your request for quotation. '
            'Review the response and contact the seller for further details.\n\n'
            'Status: Response received';
      case 'Welcome to DrsKart!':
        return 'Welcome to the DrsKart medical equipment marketplace!\n\n'
            'Explore medical equipment, connect with sellers, '
            'compare prices and send requests for quotations.';
      default:
        return description;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: websiteNavy,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            color: websiteNavy,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: websiteBorder),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: websiteLightTeal,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: websiteTeal, size: 25),
              ),
              const SizedBox(height: 18),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  color: websiteNavy,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                time,
                style: const TextStyle(
                  fontSize: 12,
                  color: websiteTextGrey,
                ),
              ),
              const Divider(height: 28),
              Text(
                _detailMessage,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: websiteTextGrey,
                ),
              ),
              if (title == 'Order Confirmed' ||
                  title == 'Price Alert' ||
                  title == 'RFQ Update') ...[
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: websiteNavy,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 13,
                      ),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Live order and seller services are currently unavailable.',
                          ),
                        ),
                      );
                    },
                    child: Text(
                      title == 'Order Confirmed'
                          ? 'View Order'
                          : title == 'Price Alert'
                              ? 'View Product'
                              : 'View RFQ Response',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================================
// INTERACTIVE CHAT SCREEN
// ==========================================================

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController =
      TextEditingController();

  final ScrollController _scrollController =
      ScrollController();

  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hello! Welcome to MedEquip Solutions.',
      'sent': false,
      'time': '09:10 AM',
    },
    {
      'text': 'Hi, I am interested in your medical equipment.',
      'sent': true,
      'time': '09:12 AM',
    },
    {
      'text': 'Sure! How can we help you?',
      'sent': false,
      'time': '09:15 AM',
    },
    {
      'text': 'Is the Siemens SOMATOM Skyra available?',
      'sent': true,
      'time': '09:18 AM',
    },
    {
      'text': 'Yes, it is available. Would you like the details?',
      'sent': false,
      'time': '09:20 AM',
    },
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToLatest() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add({
        'text': text,
        'sent': true,
        'time': TimeOfDay.now().format(context),
      });
      _messageController.clear();
    });

    _scrollToLatest();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 18,
            color: websiteNavy,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        titleSpacing: 0,
        title: const Row(
          children: [
            CircleAvatar(
              radius: 19,
              backgroundColor: websiteLightTeal,
              child: Icon(
                Icons.medical_services_outlined,
                color: websiteTeal,
                size: 21,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'MedEquip Solutions',
                    style: TextStyle(
                      color: websiteNavy,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Seller · DrsKart',
                    style: TextStyle(
                      color: websiteTextGrey,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 10,
              horizontal: 12,
            ),
            color: websiteLightTeal,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 17,
                  color: websiteTeal,
                ),
                SizedBox(width: 6),
                Text(
                  'Chat safely through DrsKart',
                  style: TextStyle(
                    color: websiteNavy,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(14),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final bool sent = message['sent'] as bool;

                return Align(
                  alignment: sent
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth:
                          MediaQuery.of(context).size.width * 0.78,
                    ),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: sent ? websiteNavy : Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft: Radius.circular(sent ? 12 : 3),
                        bottomRight: Radius.circular(sent ? 3 : 12),
                      ),
                      border: sent
                          ? null
                          : Border.all(color: websiteBorder),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          message['text'] as String,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.4,
                            color:
                                sent ? Colors.white : websiteNavy,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          message['time'] as String,
                          style: TextStyle(
                            fontSize: 10,
                            color: sent
                                ? Colors.white70
                                : websiteTextGrey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: websiteBorder),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      minLines: 1,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      onSubmitted: (_) => _sendMessage(),
                      decoration: InputDecoration(
                        hintText: 'Type your message...',
                        hintStyle: const TextStyle(
                          fontSize: 13,
                          color: websiteTextGrey,
                        ),
                        filled: true,
                        fillColor: websiteLightGrey,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: BorderSide(
                            color: websiteBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(
                            color: websiteTeal,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: websiteNavy,
                    shape: const CircleBorder(),
                    child: IconButton(
                      tooltip: 'Send message',
                      onPressed: _sendMessage,
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
