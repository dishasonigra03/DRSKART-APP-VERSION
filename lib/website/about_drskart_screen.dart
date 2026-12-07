import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import 'contact_us_screen.dart';
import 'side_menu_screen.dart';
import 'website_widgets.dart';

class AboutDrsKartScreen extends StatelessWidget {
  const AboutDrsKartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row
            Row(
              children: [
                SizedBox(
                  width: 28,
                  height: 32,
                  child: IconButton(
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      size: 16,
                      color: websiteNavy,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'About Dr\'s Kart',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Hero banner matching web
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: websiteNavy,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: websiteTeal.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: websiteTeal.withOpacity(0.4),
                      ),
                    ),
                    child: const Text(
                      'B2B HEALTHCARE MARKETPLACE',
                      style: TextStyle(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                        color: websiteTeal,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Transforming Healthcare\nEquipment Procurement',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Dr\'s Kart is a multi-tenant B2B healthcare marketplace connecting verified hospitals, diagnostic labs, clinics, and medical suppliers across India in one centralized digital ecosystem.',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFFB0BEC5),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Mission Statement
            const Text(
              'Our Core Purpose',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'By replacing fragmented communication, tedious supplier searches, and manual record-keeping with a unified online workflow, Dr\'s Kart streamlines product discovery, seller verification, real-time negotiation, and direct inquiries. We make healthcare commerce transparent, secure, and highly efficient.',
              style: TextStyle(
                fontSize: 11.5,
                color: websiteTextGrey,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 20),

            // Value Pillars matching web
            _buildPillarTile(
              icon: Icons.verified_user_outlined,
              title: 'Verified Sellers & KYC Compliance',
              description:
                  'Every seller undergoes strict business verification and document inspection before publishing listings.',
            ),
            _buildPillarTile(
              icon: Icons.chat_bubble_outline,
              title: 'Direct Inquiries & Real-time Negotiation',
              description:
                  'Connect directly with equipment owners, negotiate counter-offers, and lock deals securely.',
            ),
            _buildPillarTile(
              icon: Icons.build_circle_outlined,
              title: 'Equipment Maintenance & Services',
              description:
                  'Book routine AMC, corrective repairs, installation, and decommissioning directly on-demand.',
            ),
            _buildPillarTile(
              icon: Icons.support_agent_outlined,
              title: 'Dedicated Dispute & Ticket Support',
              description:
                  'Our operational support desk monitors tickets and fraud reports to protect every healthcare transaction.',
            ),

            const SizedBox(height: 20),

            // Company Info / Legal Headquarters
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: websiteLightGrey,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: websiteBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Company Headquarters',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: websiteNavy,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Azyntrex Tech Services Pvt. Ltd.\nOffice No. 30, Mahavir Varsha CHS, Plot no 8,9,10,\nSector 6, Ghansoli, Navi Mumbai, Maharashtra - 400701, India',
                    style: TextStyle(
                      fontSize: 11,
                      color: websiteNavy,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Support Hotline: +91 90282 33934\nEmail: infodrskart@gmail.com',
                    style: TextStyle(
                      fontSize: 11,
                      color: websiteTeal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: websiteNavy,
                        side: const BorderSide(color: websiteBorder),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ContactUsScreen(),
                          ),
                        );
                      },
                      child: const Text('Contact Our Team'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }

  Widget _buildPillarTile({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: websiteBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: websiteLightTeal,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: websiteTeal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: websiteTextGrey,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}