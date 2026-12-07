import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../website/website_widgets.dart';

class BusinessVerificationScreen extends StatelessWidget {
  const BusinessVerificationScreen({super.key});

  // ==========================================================
  // OPEN NOTIFICATIONS
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ==========================================================
  // OPEN DOCUMENT
  // ==========================================================

  void _openDocument(
    BuildContext context,
    String document,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          title: Text(
            document,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: websiteNavy,
            ),
          ),
          content: const Text(
            'This document has been verified successfully.',
            style: TextStyle(
              fontSize: 9,
              color: websiteTextGrey,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Close',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: websiteNavy,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================================
  // OPEN ADDITIONAL DOCUMENT
  // ==========================================================

  void _openAdditionalDocument(
    BuildContext context,
    String document,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(14),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 35,
                  height: 4,
                  decoration: BoxDecoration(
                    color: websiteBorder,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  document,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Your bank account details have been verified.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),
                const SizedBox(height: 15),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: websiteNavy,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(7),
                      ),
                    ),
                    child: const Text(
                      'Done',
                      style: TextStyle(
                        fontSize: 9,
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        titleSpacing: 8,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back_ios_new,
            size: 16,
          ),
        ),
        title: const Text(
          'Business Verification',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              _openNotifications(context);
            },
            icon: const Icon(
              Icons.notifications_none,
              size: 21,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 4),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(
            height: 1,
            color: websiteBorder,
          ),
        ),
      ),

      // ========================================================
      // BODY
      // ========================================================

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================================================
            // VERIFICATION STATUS
            // ==================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF7EA),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFCBE7CC),
                ),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Verification Status',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: websiteNavy,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Your business was verified\n'
                          'on 10 May 2024',
                          style: TextStyle(
                            fontSize: 8,
                            color: websiteTextGrey,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text(
                    'Verified ✓',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ==================================================
            // VERIFIED DOCUMENTS
            // ==================================================

            const Text(
              'Verified Documents',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 6),

            _documentsCard(
              context,
              [
                'GST Certificate',
                'Business Registration',
                'PAN Card',
                'Address Proof',
              ],
            ),

            const SizedBox(height: 14),

            // ==================================================
            // ADDITIONAL DOCUMENTS
            // ==================================================

            const Text(
              'Additional Documents',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 6),

            _documentsCard(
              context,
              [
                'Bank Account Details',
              ],
              isAdditional: true,
            ),
          ],
        ),
      ),

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 4,
      ),
    );
  }

  // ==========================================================
  // DOCUMENTS CARD
  // ==========================================================

  Widget _documentsCard(
    BuildContext context,
    List<String> documents, {
    bool isAdditional = false,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        children: [
          for (int i = 0; i < documents.length; i++)
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () {
                  if (isAdditional) {
                    _openAdditionalDocument(
                      context,
                      documents[i],
                    );
                  } else {
                    _openDocument(
                      context,
                      documents[i],
                    );
                  }
                },
                borderRadius: BorderRadius.vertical(
                  top: i == 0
                      ? const Radius.circular(8)
                      : Radius.zero,
                  bottom: i == documents.length - 1
                      ? const Radius.circular(8)
                      : Radius.zero,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    border: i != documents.length - 1
                        ? const Border(
                            bottom: BorderSide(
                              color: websiteBorder,
                              width: .7,
                            ),
                          )
                        : null,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.insert_drive_file_outlined,
                        size: 13,
                        color: websiteTextGrey,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          documents[i],
                          style: const TextStyle(
                            fontSize: 9,
                            color: websiteTextGrey,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE7F5E8),
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'Verified',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(
                        Icons.chevron_right,
                        size: 15,
                        color: websiteTextGrey,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
