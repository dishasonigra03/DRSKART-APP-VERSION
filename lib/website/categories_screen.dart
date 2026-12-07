import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../product_catalogue/category_listing_screen.dart';
import 'home_screen.dart';
import 'side_menu_screen.dart';
import 'website_widgets.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const List<_CategoryItem> _canonicalCategories = [
    _CategoryItem('MRI', Icons.adjust_outlined, 'Imaging & Resonance'),
    _CategoryItem('X-Ray', Icons.sensor_window_outlined, 'Radiography Systems'),
    _CategoryItem('Cathlab', Icons.favorite_border_outlined, 'Vascular & Cardiac'),
    _CategoryItem('ECG', Icons.monitor_heart_outlined, 'Cardiograph Monitoring'),
    _CategoryItem('Ultrasound', Icons.waves_outlined, 'Diagnostic Sonography'),
    _CategoryItem('Ventilator', Icons.air_outlined, 'ICU & Respiratory Care'),
    _CategoryItem('CT Scan', Icons.album_outlined, 'Computed Tomography'),
    _CategoryItem('Patient Monitor', Icons.desktop_windows_outlined, 'Vital Signs Tracking'),
    _CategoryItem('Defibrillator', Icons.bolt_outlined, 'Emergency Resuscitation'),
    _CategoryItem('Laboratory Equipment', Icons.biotech_outlined, 'Clinical Diagnostics'),
    _CategoryItem('Surgical Equipment', Icons.medical_services_outlined, 'OT & Precision Tools'),
    _CategoryItem('Other', Icons.category_outlined, 'General Medical Supplies'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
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
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 28,
                  height: 32,
                  child: IconButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                        (route) => false,
                      );
                    },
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
                  'All Categories',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: websiteNavy,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            const Text(
              'Browse verified medical equipment by clinical category',
              style: TextStyle(
                fontSize: 11.5,
                color: websiteTextGrey,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.55,
                ),
                itemCount: _canonicalCategories.length,
                itemBuilder: (context, index) {
                  final cat = _canonicalCategories[index];
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CategoryListingScreen(
                              categoryName: cat.name,
                            ),
                          ),
                        );
                      },
                      child: Ink(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: websiteLightGrey,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: websiteBorder),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: websiteBorder),
                              ),
                              child: Icon(cat.icon, size: 20, color: websiteTeal),
                            ),
                            const Spacer(),
                            Text(
                              cat.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: websiteNavy,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              cat.description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 9.5,
                                color: websiteTextGrey,
                              ),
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
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),
    );
  }
}

class _CategoryItem {
  final String name;
  final IconData icon;
  final String description;

  const _CategoryItem(this.name, this.icon, this.description);
}