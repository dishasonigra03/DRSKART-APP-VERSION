import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class FileSharingScreen extends StatefulWidget {
  final Map<String, String>? conversation;

  const FileSharingScreen({
    super.key,
    this.conversation,
  });

  @override
  State<FileSharingScreen> createState() =>
      _FileSharingScreenState();
}

class _FileSharingScreenState extends State<FileSharingScreen> {
  final TextEditingController messageController =
      TextEditingController();

  final ScrollController scrollController =
      ScrollController();

  late String sellerName;

  final List<Map<String, dynamic>> messages = [
    {
      'text': 'Please find the machine specifications.',
      'time': '10:30 AM',
      'mine': true,
      'file': true,
      'fileName': 'Specifications.pdf',
      'fileSize': '1.2 MB',
    },
    {
      'text': 'Sharing some real images.',
      'time': '10:31 AM',
      'mine': true,
      'images': true,
      'imageCount': 5,
    },
  ];

  @override
  void initState() {
    super.initState();

    sellerName =
        widget.conversation?['name'] ??
        'MedEquip Solutions';
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  // ------------------------------------------------------------
  // OPEN SIDE MENU SCREEN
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
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // --------------------------------------------------------
      // WEBSITE HEADER
      // --------------------------------------------------------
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

      // --------------------------------------------------------
      // BODY
      // --------------------------------------------------------

      body: Column(
        children: [
          _buildConversationHeader(),

          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Text(
                      'No messages yet',
                      style: TextStyle(
                        fontSize: 10,
                        color: websiteTextGrey,
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 8,
                    ),
                    itemCount: messages.length,
                    itemBuilder: (
                      context,
                      index,
                    ) {
                      return _buildMessage(
                        messages[index],
                      );
                    },
                  ),
          ),

          _buildComposer(),
        ],
      ),

      // --------------------------------------------------------
      // BOTTOM NAVIGATION
      // --------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),

      // --------------------------------------------------------
      // FLOATING SELL BUTTON
      // --------------------------------------------------------

      floatingActionButton:
          FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(
            context,
            '/sell',
          );
        },
        backgroundColor: websiteTeal,
        elevation: 2,
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
    );
  }

  // ------------------------------------------------------------
  // CONVERSATION HEADER
  // ------------------------------------------------------------

  Widget _buildConversationHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        10,
        6,
        10,
        7,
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
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 30,
              minHeight: 30,
            ),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.chevron_left,
              color: Colors.black87,
              size: 24,
            ),
          ),

          const SizedBox(width: 8),

          // Seller image/avatar
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius: BorderRadius.circular(17),
            ),
            alignment: Alignment.center,
            child: const Text(
              'M',
              style: TextStyle(
                color: websiteTeal,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  sellerName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: websiteNavy,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 2),

                const Row(
                  children: [
                    Icon(
                      Icons.circle,
                      color: Colors.green,
                      size: 6,
                    ),
                    SizedBox(width: 3),
                    Text(
                      'Online',
                      style: TextStyle(
                        color: Colors.green,
                        fontSize: 8,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              _showConversationInfo();
            },
            icon: const Icon(
              Icons.info_outline,
              color: Colors.black87,
              size: 19,
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // MESSAGE
  // ------------------------------------------------------------

  Widget _buildMessage(
    Map<String, dynamic> message,
  ) {
    final bool mine =
        message['mine'] == true;

    return Align(
      alignment: mine
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: mine
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          if (message['text'] != null)
            Container(
              constraints:
                  const BoxConstraints(
                maxWidth: 245,
              ),
              margin:
                  const EdgeInsets.only(
                bottom: 3,
                top: 4,
              ),
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 11,
                vertical: 8,
              ),
              decoration:
                  BoxDecoration(
                color: mine
                    ? websiteTeal
                    : websiteLightGrey,
                borderRadius:
                    BorderRadius.circular(10),
              ),
              child: Text(
                message['text'].toString(),
                style: TextStyle(
                  color: mine
                      ? Colors.white
                      : Colors.black87,
                  fontSize: 9,
                  height: 1.3,
                ),
              ),
            ),

          if (message['file'] == true)
            _fileCard(message),

          if (message['images'] == true)
            _imagePreview(message),

          if (message['time'] != null)
            Padding(
              padding:
                  const EdgeInsets.only(
                right: 5,
                bottom: 5,
                top: 2,
              ),
              child: Text(
                mine
                    ? '${message['time']}  ✓✓'
                    : message['time'].toString(),
                style: const TextStyle(
                  fontSize: 6,
                  color: websiteTextGrey,
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // FILE CARD
  // ------------------------------------------------------------

  Widget _fileCard(
    Map<String, dynamic> message,
  ) {
    final String fileName =
        message['fileName'] ??
        'Document.pdf';

    final String fileSize =
        message['fileSize'] ??
        '1.2 MB';

    return GestureDetector(
      onTap: () {
        _showFilePreview(
          fileName,
          fileSize,
        );
      },
      child: Container(
        width: 210,
        margin:
            const EdgeInsets.only(
          top: 4,
          bottom: 2,
        ),
        padding:
            const EdgeInsets.all(8),
        decoration:
            BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.circular(7),
          border: Border.all(
            color: websiteBorder,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration:
                  BoxDecoration(
                color:
                    const Color(0xFFFFEEEE),
                borderRadius:
                    BorderRadius.circular(5),
              ),
              child: const Icon(
                Icons.picture_as_pdf,
                color: Colors.redAccent,
                size: 18,
              ),
            ),

            const SizedBox(width: 8),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    fileName,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style:
                        const TextStyle(
                      fontSize: 8,
                      fontWeight:
                          FontWeight.w600,
                      color: websiteNavy,
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    '$fileSize • PDF',
                    style:
                        const TextStyle(
                      fontSize: 7,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 5),

            const Icon(
              Icons.download_outlined,
              size: 15,
              color: websiteTeal,
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // IMAGE PREVIEW
  // ------------------------------------------------------------

  Widget _imagePreview(
    Map<String, dynamic> message,
  ) {
    final int count =
        message['imageCount'] ?? 5;

    return GestureDetector(
      onTap: _showImagePreview,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _imageBox('1'),
          const SizedBox(width: 5),
          _imageBox('2'),
          const SizedBox(width: 5),
          Container(
            width: 40,
            height: 34,
            decoration:
                BoxDecoration(
              color: websiteLightTeal,
              borderRadius:
                  BorderRadius.circular(5),
            ),
            alignment:
                Alignment.center,
            child: Text(
              '+${count - 2}',
              style:
                  const TextStyle(
                color: websiteTeal,
                fontSize: 9,
                fontWeight:
                    FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageBox(
    String number,
  ) {
    return Container(
      width: 40,
      height: 34,
      decoration:
          BoxDecoration(
        color: websiteLightTeal,
        borderRadius:
            BorderRadius.circular(5),
      ),
      alignment:
          Alignment.center,
      child: Text(
        number,
        style: const TextStyle(
          color: websiteTeal,
          fontSize: 11,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // MESSAGE COMPOSER
  // ------------------------------------------------------------

  Widget _buildComposer() {
    return SafeArea(
      top: false,
      child: Container(
        padding:
            const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 7,
        ),
        decoration:
            const BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(
              color: websiteBorder,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 35,
                decoration:
                    BoxDecoration(
                  color:
                      websiteLightGrey,
                  borderRadius:
                      BorderRadius.circular(
                    18,
                  ),
                ),
                child: TextField(
                  controller:
                      messageController,
                  style:
                      const TextStyle(
                    fontSize: 9,
                  ),
                  textInputAction:
                      TextInputAction.send,
                  decoration:
                      const InputDecoration(
                    border:
                        InputBorder.none,
                    hintText:
                        'Type a message...',
                    hintStyle:
                        TextStyle(
                      fontSize: 9,
                      color:
                          websiteTextGrey,
                    ),
                    contentPadding:
                        EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                  ),
                  onSubmitted:
                      (_) =>
                          _sendMessage(),
                ),
              ),
            ),

            IconButton(
              onPressed: _attachFile,
              padding: EdgeInsets.zero,
              constraints:
                  const BoxConstraints(
                minWidth: 34,
                minHeight: 34,
              ),
              icon: const Icon(
                Icons.attach_file,
                size: 18,
                color:
                    websiteTextGrey,
              ),
            ),

            IconButton(
              onPressed: _attachImage,
              padding: EdgeInsets.zero,
              constraints:
                  const BoxConstraints(
                minWidth: 34,
                minHeight: 34,
              ),
              icon: const Icon(
                Icons.image_outlined,
                size: 18,
                color:
                    websiteTextGrey,
              ),
            ),

            const SizedBox(width: 2),

            GestureDetector(
              onTap: _sendMessage,
              child: Container(
                width: 34,
                height: 34,
                decoration:
                    const BoxDecoration(
                  color: websiteTeal,
                  shape:
                      BoxShape.circle,
                ),
                child: const Icon(
                  Icons.send,
                  size: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // SEND MESSAGE
  // ------------------------------------------------------------

  void _sendMessage() {
    final text =
        messageController.text.trim();

    if (text.isEmpty) {
      return;
    }

    setState(() {
      messages.add({
        'text': text,
        'time': _currentTime(),
        'mine': true,
      });
    });

    messageController.clear();

    _scrollToBottom();
  }

  // ------------------------------------------------------------
  // ATTACH FILE
  // ------------------------------------------------------------

  void _attachFile() {
    setState(() {
      messages.add({
        'text': 'Sharing a document.',
        'time': _currentTime(),
        'mine': true,
        'file': true,
        'fileName':
            'Machine_Details.pdf',
        'fileSize': '1.2 MB',
      });
    });

    _scrollToBottom();
  }

  // ------------------------------------------------------------
  // ATTACH IMAGE
  // ------------------------------------------------------------

  void _attachImage() {
    setState(() {
      messages.add({
        'text': 'Sharing some images.',
        'time': _currentTime(),
        'mine': true,
        'images': true,
        'imageCount': 5,
      });
    });

    _scrollToBottom();
  }

  // ------------------------------------------------------------
  // CURRENT TIME
  // ------------------------------------------------------------

  String _currentTime() {
    final now = TimeOfDay.now();

    final hour =
        now.hourOfPeriod == 0
            ? 12
            : now.hourOfPeriod;

    final minute =
        now.minute.toString().padLeft(
              2,
              '0',
            );

    final period =
        now.period == DayPeriod.am
            ? 'AM'
            : 'PM';

    return '$hour:$minute $period';
  }

  // ------------------------------------------------------------
  // SCROLL
  // ------------------------------------------------------------

  void _scrollToBottom() {
    WidgetsBinding.instance
        .addPostFrameCallback((_) {
      if (!scrollController.hasClients) {
        return;
      }

      scrollController.animateTo(
        scrollController.position
            .maxScrollExtent,
        duration:
            const Duration(
          milliseconds: 250,
        ),
        curve: Curves.easeOut,
      );
    });
  }

  // ------------------------------------------------------------
  // FILE PREVIEW
  // ------------------------------------------------------------

  void _showFilePreview(
    String fileName,
    String fileSize,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(18),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              children: [
                Container(
                  width: 45,
                  height: 45,
                  decoration:
                      BoxDecoration(
                    color:
                        const Color(
                      0xFFFFEEEE,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      7,
                    ),
                  ),
                  child:
                      const Icon(
                    Icons.picture_as_pdf,
                    color:
                        Colors.redAccent,
                    size: 24,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  fileName,
                  style:
                      const TextStyle(
                    fontSize: 12,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  '$fileSize • PDF',
                  style:
                      const TextStyle(
                    fontSize: 8,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width:
                      double.infinity,
                  height: 40,
                  child:
                      ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                      );

                      ScaffoldMessenger
                          .of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'PDF opened',
                          ),
                          backgroundColor:
                              websiteTeal,
                        ),
                      );
                    },
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          websiteTeal,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          7,
                        ),
                      ),
                    ),
                    child:
                        const Text(
                      'Open PDF',
                      style:
                          TextStyle(
                        fontSize: 10,
                        color:
                            Colors.white,
                        fontWeight:
                            FontWeight.w600,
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
  }

  // ------------------------------------------------------------
  // IMAGE PREVIEW
  // ------------------------------------------------------------

  void _showImagePreview() {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(12),
          ),
          title: const Text(
            'Shared Images',
            style: TextStyle(
              fontSize: 13,
              fontWeight:
                  FontWeight.w700,
              color: websiteNavy,
            ),
          ),
          content: Row(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              _largeImageBox('1'),
              const SizedBox(width: 8),
              _largeImageBox('2'),
              const SizedBox(width: 8),
              _largeImageBox('3'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },
              child: const Text(
                'Close',
                style: TextStyle(
                  fontSize: 10,
                  color: websiteTeal,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _largeImageBox(
    String number,
  ) {
    return Container(
      width: 55,
      height: 55,
      decoration:
          BoxDecoration(
        color: websiteLightTeal,
        borderRadius:
            BorderRadius.circular(7),
      ),
      alignment:
          Alignment.center,
      child: Text(
        'Image $number',
        textAlign:
            TextAlign.center,
        style:
            const TextStyle(
          fontSize: 8,
          color: websiteTeal,
          fontWeight:
              FontWeight.w700,
        ),
      ),
    );
  }

  // ------------------------------------------------------------
  // CONVERSATION INFO
  // ------------------------------------------------------------

  void _showConversationInfo() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape:
          const RoundedRectangleBorder(
        borderRadius:
            BorderRadius.vertical(
          top: Radius.circular(16),
        ),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding:
                const EdgeInsets.all(18),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  sellerName,
                  style:
                      const TextStyle(
                    fontSize: 14,
                    fontWeight:
                        FontWeight.w700,
                    color:
                        websiteNavy,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  'Conversation',
                  style:
                      TextStyle(
                    fontSize: 9,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 15),

                SizedBox(
                  width:
                      double.infinity,
                  height: 40,
                  child:
                      ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },
                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          websiteTeal,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          7,
                        ),
                      ),
                    ),
                    child:
                        const Text(
                      'Close',
                      style:
                          TextStyle(
                        color:
                            Colors.white,
                        fontSize: 10,
                        fontWeight:
                            FontWeight.w600,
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
  }
}