import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../website/website_widgets.dart';
import '../seller_portal/business_verification_screen.dart';

class SellerProfileScreen extends StatelessWidget {
  const SellerProfileScreen({super.key});

  // ==========================================================
  // NOTIFICATIONS
  // ==========================================================

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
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
          'Seller Profile',
          style: TextStyle(
            fontSize: 11,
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
          children: [
            const SizedBox(height: 5),

            // ==================================================
            // AVATAR
            // ==================================================

            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
                border: Border.all(
                  color: websiteTeal,
                  width: 1.5,
                ),
              ),
              child: const Center(
                child: Text(
                  'ME',
                  style: TextStyle(
                    color: websiteTeal,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'MedEquip Solutions',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 3),

            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified,
                  color: websiteTeal,
                  size: 11,
                ),
                SizedBox(width: 3),
                Text(
                  'Verified Seller',
                  style: TextStyle(
                    fontSize: 8,
                    color: websiteTeal,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 2),

            const Text(
              'Member since Jan 2021',
              style: TextStyle(
                fontSize: 7,
                color: websiteTextGrey,
              ),
            ),

            const SizedBox(height: 18),

            // ==================================================
            // SELLER DETAILS
            // ==================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: websiteBorder,
                ),
              ),
              child: Column(
                children: [
                  _row(
                    Icons.business_outlined,
                    'Business Name',
                    'MedEquip Solutions',
                  ),
                  _row(
                    Icons.person_outline,
                    'Contact Person',
                    'User',
                  ),
                  _row(
                    Icons.phone_outlined,
                    'Phone Number',
                    '+91 98765 43210',
                  ),
                  _row(
                    Icons.email_outlined,
                    'Email',
                    'user.example@gmail.com',
                  ),
                  _row(
                    Icons.business_center_outlined,
                    'Business Type',
                    'Authorized Dealer',
                  ),
                  _row(
                    Icons.location_on_outlined,
                    'Location',
                    'Mumbai, Maharashtra',
                  ),
                  _row(
                    Icons.receipt_long_outlined,
                    'GST Number',
                    '27ABCDE1234F1Z5',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // ==================================================
            // EDIT PROFILE
            // ==================================================

            SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: websiteNavy,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                child: const Text(
                  'Edit Profile',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ==================================================
            // BUSINESS VERIFICATION
            // ==================================================

            SizedBox(
              width: double.infinity,
              height: 36,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const BusinessVerificationScreen(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: websiteNavy,
                  side: const BorderSide(
                    color: websiteNavy,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
                child: const Text(
                  'Business Verification',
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

      // ========================================================
      // BOTTOM NAVIGATION
      // ========================================================

      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 4,
      ),
    );
  }

  // ==========================================================
  // DETAIL ROW
  // ==========================================================

  Widget _row(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 11,
            color: websiteTextGrey,
          ),

          const SizedBox(width: 7),

          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 9,
                color: websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(width: 4),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
