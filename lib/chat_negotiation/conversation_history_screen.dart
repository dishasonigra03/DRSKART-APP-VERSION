import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class ConversationHistoryScreen extends StatefulWidget {
  const ConversationHistoryScreen({
    super.key,
  });

  @override
  State<ConversationHistoryScreen> createState() =>
      _ConversationHistoryScreenState();
}

class _ConversationHistoryScreenState
    extends State<ConversationHistoryScreen> {
  final TextEditingController searchController =
      TextEditingController();

  bool searchVisible = false;

  // ------------------------------------------------------------
  // CONVERSATION DATA
  // ------------------------------------------------------------

  final List<Map<String, dynamic>> conversationMessages = [
    {
      'time': '10 May 10:15 AM',
      'text': 'Hi, is the machine available?',
      'mine': true,
    },
    {
      'time': '10 May 10:16 AM',
      'text': 'Yes, it is available.',
      'mine': false,
    },
    {
      'time': '10 May 10:17 AM',
      'text': 'Please share more details.',
      'mine': true,
    },
    {
      'time': '10 May 10:18 AM',
      'text': 'Sure, I will share the details.',
      'mine': false,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // OPEN SIDE MENU
  // ------------------------------------------------------------

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ------------------------------------------------------------
  // TOGGLE SEARCH
  // ------------------------------------------------------------

  void _toggleSearch() {
    setState(() {
      searchVisible = !searchVisible;

      if (!searchVisible) {
        searchController.clear();
      }
    });
  }

  // ------------------------------------------------------------
  // SEARCH CONVERSATION
  // ------------------------------------------------------------

  List<Map<String, dynamic>> get filteredMessages {
    final String query =
        searchController.text.trim().toLowerCase();

    if (query.isEmpty) {
      return conversationMessages;
    }

    return conversationMessages.where((message) {
      final String text =
          message['text']?.toString().toLowerCase() ?? '';

      final String time =
          message['time']?.toString().toLowerCase() ?? '';

      return text.contains(query) ||
          time.contains(query);
    }).toList();
  }

  // ------------------------------------------------------------
  // OPEN PDF
  // ------------------------------------------------------------

  void _openPdf() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Opening Specifications.pdf...',
        ),
        backgroundColor: websiteTeal,
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ----------------------------------------------------------
      // WEBSITE HEADER
      // ----------------------------------------------------------
appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: _openSideMenu,

        onCart: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const ShoppingCartScreen(),
            ),
          );
        },

        onNotification: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  const NotificationsScreen(),
            ),
          );
        },
      ),
    ),
  ),
),

      // ----------------------------------------------------------
      // BODY
      // ----------------------------------------------------------

      body: Column(
        children: [
          // ------------------------------------------------------
          // CHAT HISTORY HEADER
          // ------------------------------------------------------

          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(
                  color: websiteBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                // BACK BUTTON
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: const Icon(
                    Icons.chevron_left,
                    size: 24,
                    color: Colors.black87,
                  ),
                ),

                const SizedBox(width: 8),

                // TITLE
                const Expanded(
                  child: Text(
                    'Chat History',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),

                // SEARCH
                IconButton(
                  onPressed: _toggleSearch,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 32,
                    minHeight: 32,
                  ),
                  icon: Icon(
                    searchVisible
                        ? Icons.close
                        : Icons.search,
                    size: 20,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),

          // ------------------------------------------------------
          // SEARCH FIELD
          // ------------------------------------------------------

          if (searchVisible)
            Container(
              margin: const EdgeInsets.fromLTRB(
                10,
                7,
                10,
                5,
              ),
              height: 36,
              decoration: BoxDecoration(
                color: websiteLightGrey,
                borderRadius:
                    BorderRadius.circular(18),
                border: Border.all(
                  color: websiteBorder,
                ),
              ),
              child: TextField(
                controller: searchController,
                autofocus: true,
                onChanged: (_) {
                  setState(() {});
                },
                style: const TextStyle(
                  fontSize: 10,
                ),
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: 'Search conversation...',
                  hintStyle: TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 17,
                    color: websiteTextGrey,
                  ),
                  contentPadding:
                      EdgeInsets.symmetric(
                    vertical: 9,
                  ),
                ),
              ),
            ),

          // ------------------------------------------------------
          // SELLER INFORMATION
          // ------------------------------------------------------

          _buildSellerHeader(),

          // ------------------------------------------------------
          // CONVERSATION
          // ------------------------------------------------------

          Expanded(
            child: _buildConversation(),
          ),
        ],
      ),

      // ----------------------------------------------------------
      // BOTTOM NAVIGATION
      // ----------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }

  // ------------------------------------------------------------
  // SELLER HEADER
  // ------------------------------------------------------------

  Widget _buildSellerHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        16,
        10,
        10,
        9,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // AVATAR
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: websiteTeal,
              borderRadius:
                  BorderRadius.circular(20),
            ),
            child: const Text(
              'M',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          const SizedBox(width: 11),

          // SELLER DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const Text(
                  'MedEquip Solutions',
                  maxLines: 1,
                  overflow:
                      TextOverflow.ellipsis,
                  style: TextStyle(
                    color: websiteNavy,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 2),

                const Text(
                  'About: Siemens MRI Machine',
                  style: TextStyle(
                    color: websiteTextGrey,
                    fontSize: 9,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  '10 May 2024',
                  style: TextStyle(
                    color: websiteTextGrey,
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // CONVERSATION BODY
  // ------------------------------------------------------------

  Widget _buildConversation() {
    final messages = filteredMessages;

    if (messages.isEmpty) {
      return const Center(
        child: Text(
          'No messages found',
          style: TextStyle(
            fontSize: 10,
            color: websiteTextGrey,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        16,
        2,
        16,
        15,
      ),
      children: [
        // --------------------------------------------------------
        // MESSAGES
        // --------------------------------------------------------

        ...messages.map(
          (message) {
            return _buildMessage(
              time: message['time'].toString(),
              text: message['text'].toString(),
              mine: message['mine'] == true,
            );
          },
        ),

        const SizedBox(height: 8),

        // --------------------------------------------------------
        // CLICKABLE FILE
        // --------------------------------------------------------

        _buildFileCard(),

        const SizedBox(height: 10),
      ],
    );
  }

  // ------------------------------------------------------------
  // MESSAGE
  // ------------------------------------------------------------

  Widget _buildMessage({
    required String time,
    required String text,
    required bool mine,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 5,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // TIME + MESSAGE
          Padding(
            padding: EdgeInsets.only(
              left: mine ? 0 : 0,
            ),
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$time ',
                    style: const TextStyle(
                      color: websiteTextGrey,
                      fontSize: 8,
                    ),
                  ),
                  TextSpan(
                    text: text,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 4),

          // MESSAGE BUBBLE
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              constraints:
                  const BoxConstraints(
                maxWidth: 260,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: mine
                    ? websiteLightTeal
                    : websiteLightGrey,
                borderRadius:
                    BorderRadius.circular(8),
              ),
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 9,
                  height: 1.2,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // CLICKABLE FILE CARD
  // ------------------------------------------------------------

  Widget _buildFileCard() {
    return InkWell(
      onTap: _openPdf,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: websiteLightGrey,
          borderRadius:
              BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            // PDF ICON
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFFFEEEE),
                borderRadius:
                    BorderRadius.circular(6),
              ),
              alignment: Alignment.center,
              child: const Icon(
                Icons.picture_as_pdf,
                color: Colors.redAccent,
                size: 17,
              ),
            ),

            const SizedBox(width: 9),

            // FILE NAME
            const Expanded(
              child: Text(
                'Specifications.pdf • 1.2 MB',
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 9,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            // OPEN ICON
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: websiteTextGrey,
            ),
          ],
        ),
      ),
    );
  }
}
