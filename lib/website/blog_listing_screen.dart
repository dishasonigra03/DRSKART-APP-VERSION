import 'package:flutter/material.dart';

import 'website_widgets.dart';
import 'side_menu_screen.dart';
import '../buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';

class BlogListingScreen extends StatelessWidget {
  const BlogListingScreen({super.key});

  static const List<Map<String, dynamic>> blogs = [
    {
      'category': 'Equipment Guide',
      'title': 'How to Choose the Right MRI Machine for Your Hospital',
      'date': '10 May 2024',
      'readTime': '5 min read',
      'image': 'assets/images/mri_machine.png',
      'introduction':
          'Selecting the right MRI machine is a crucial decision that '
              'affects your hospital’s diagnostic capabilities and patient '
              'experience. Consider your clinical needs, budget, available '
              'space, and long-term service requirements before making a choice.',
      'heading': 'Key Factors to Consider',
      'points': [
        'Magnet Strength (1.5T vs 3T)',
        'Image Quality & Resolution',
        'Advanced Features & Software',
        'After-Sales Service & Support',
        'Total Cost of Ownership',
      ],
    },
    {
      'category': 'Marketplace Tips',
      'title': 'Tips to Buy Refurbished Equipment Safely',
      'date': '08 May 2024',
      'readTime': '4 min read',
      'image': 'assets/images/patient_monitor.png',
      'introduction':
          'Refurbished medical equipment can help healthcare providers '
              'manage costs while meeting clinical requirements. Before '
              'purchasing, carefully review the equipment condition, service '
              'history, seller credentials, and available warranty.',
      'heading': 'What to Check Before Buying',
      'points': [
        'Review equipment age and service history',
        'Check refurbishment and inspection records',
        'Verify seller credentials and reputation',
        'Confirm warranty and return conditions',
        'Check spare parts and technical support',
      ],
    },
    {
      'category': 'Industry Trends',
      'title': 'Top 5 Trends in Medical Equipment 2024',
      'date': '05 May 2024',
      'readTime': '6 min read',
      'image': 'assets/images/ultrasound.png',
      'introduction':
          'Medical equipment continues to evolve through advances in '
              'imaging, connected devices, automation, and digital workflows. '
              'Understanding these developments can help healthcare providers '
              'evaluate equipment needs and plan future investments.',
      'heading': 'Important Industry Trends',
      'points': [
        'Advances in medical imaging technology',
        'Connected patient monitoring systems',
        'Artificial intelligence-assisted workflows',
        'More efficient and user-friendly equipment',
        'Greater focus on maintenance and lifecycle costs',
      ],
    },
    {
      'category': 'Business',
      'title': 'How to Start a Medical Equipment Business',
      'date': '02 May 2024',
      'readTime': '7 min read',
      'image': 'assets/images/ECG_Cardiograph.png',
      'introduction':
          'Starting a medical equipment business requires an understanding '
              'of healthcare customer needs, reliable suppliers, product '
              'quality, applicable regulations, and after-sales service. '
              'A clear business plan can help you prepare for the challenges '
              'of entering this market.',
      'heading': 'Steps to Get Started',
      'points': [
        'Research your target market and customer needs',
        'Identify reliable manufacturers and suppliers',
        'Understand applicable licensing and regulations',
        'Plan inventory, logistics, and working capital',
        'Arrange installation, maintenance, and after-sales support',
      ],
    },
  ];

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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 8, 12, 0),
            child: SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Latest from Our Blog',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: blogs.length,
              itemBuilder: (context, index) {
                final blog = blogs[index];

                return Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BlogDetailsScreen(
                            blog: blog,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        border: Border.all(color: websiteBorder),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          ProductImage(
                            image: blog['image'] as String,
                            width: 75,
                            height: 60,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  blog['category'] as String,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: websiteTeal,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  blog['title'] as String,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: websiteNavy,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  blog['date'] as String,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: websiteTextGrey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 12,
                            color: websiteNavy,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}

// ==========================================================
// REUSABLE BLOG DETAILS SCREEN
// ==========================================================

class BlogDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> blog;

  const BlogDetailsScreen({
    super.key,
    required this.blog,
  });

  @override
  Widget build(BuildContext context) {
    final points = blog['points'] as List<String>;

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
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        size: 16,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Blog Details',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: websiteTeal,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                blog['category'] as String,
                style: const TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              blog['title'] as String,
              style: const TextStyle(
                fontSize: 17,
                height: 1.15,
                fontWeight: FontWeight.w800,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 12),
            ProductImage(
              image: blog['image'] as String,
              width: double.infinity,
              height: 180,
            ),
            const SizedBox(height: 8),
            Text(
              blog['readTime'] as String,
              style: const TextStyle(
                fontSize: 10,
                color: websiteTextGrey,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              blog['introduction'] as String,
              style: const TextStyle(
                fontSize: 12,
                height: 1.5,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              blog['heading'] as String,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 8),
            ...points.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 15,
                      color: websiteTeal,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        point,
                        style: const TextStyle(
                          fontSize: 12,
                          height: 1.5,
                          color: websiteNavy,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}
