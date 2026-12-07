
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import '../product_catalogue/product_details_screen.dart';

class RecentlyViewedScreen extends StatefulWidget {
  const RecentlyViewedScreen({super.key});

  @override
  State<RecentlyViewedScreen> createState() =>
      _RecentlyViewedScreenState();
}

class _RecentlyViewedScreenState extends State<RecentlyViewedScreen> {
  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Siemens Skyra MRI Scanner',
      'shortName': 'Siemens Skyra MRI',
      'category': 'Imaging Equipment',
      'location': 'Mumbai, Maharashtra',
      'price': '₹ 1,25,00,000',
      'image': 'assets/images/mri_machine.png',
      'galleryImages': <String>[
        'assets/images/mri_machine.png',
      ],
      'type': 'Refurbished',
      'viewed': 'Viewed recently',
    },
    {
      'name': 'Siemens SOMATOM go. CT Scanner',
      'shortName': 'Siemens SOMATOM go.',
      'category': 'Imaging Equipment',
      'location': 'Mumbai, Maharashtra',
      'price': '₹ 85,00,000',
      'image': 'assets/images/somatom_ct_scanner.png',
      'galleryImages': <String>[
        'assets/images/somatom_ct_scanner.png',
      ],
      'type': 'Used',
      'viewed': 'Viewed 1 day ago',
    },
    {
      'name': 'GE Optima XR220amx X-Ray Machine',
      'shortName': 'GE Optima XR220amx',
      'category': 'X-Ray Equipment',
      'location': 'Delhi, India',
      'price': '₹ 18,50,000',
      'image': 'assets/images/xray_machine.png',
      'galleryImages': <String>[
        'assets/images/xray_machine.png',
      ],
      'type': 'Refurbished',
      'viewed': 'Viewed 2 days ago',
    },
    {
      'name': 'Philips Affiniti 70 Ultrasound',
      'shortName': 'Philips Affiniti 70',
      'category': 'Ultrasound Equipment',
      'location': 'Bengaluru, India',
      'price': '₹ 22,00,000',
      'image': 'assets/images/ultrasound.png',
      'galleryImages': <String>[
        'assets/images/ultrasound.png',
      ],
      'type': 'Refurbished',
      'viewed': 'Viewed 3 days ago',
    },
    {
      'name': 'Mindray BeneVision N1 Patient Monitor',
      'shortName': 'Mindray BeneVision N1',
      'category': 'Patient Monitoring',
      'location': 'Hyderabad, India',
      'price': '₹ 1,25,000',
      'image': 'assets/images/patient_monitor.png',
      'galleryImages': <String>[
        'assets/images/patient_monitor.png',
      ],
      'type': 'New',
      'viewed': 'Viewed 4 days ago',
    },
  ];

  final Set<String> _favoriteProducts = {};

  // NAVIGATE TO THE EXISTING PRODUCT DETAILS SCREEN
  void _openProductDetails(Map<String, dynamic> product) {
    final String name = product['name'] as String;
    final String normalizedName = name.toLowerCase();

    // MRI: open existing ProductDetailsScreen with MRI data.
    if (normalizedName.contains('mri')) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProductDetailsScreen(
            productName: 'Siemens Skyra MRI Scanner',
            category: 'Imaging Equipment',
            location: 'Mumbai, Maharashtra',
            price: '₹ 1,25,00,000',
            image: 'assets/images/mri_machine.png',
            shortName: 'Siemens Skyra MRI',
            galleryImages: [
              'assets/images/mri_machine.png',
            ],
            product: {
              'productName': 'Siemens Skyra MRI Scanner',
              'category': 'Imaging Equipment',
              'location': 'Mumbai, Maharashtra',
              'price': '₹ 1,25,00,000',
              'image': 'assets/images/mri_machine.png',
              'shortName': 'Siemens Skyra MRI',
              'type': 'Refurbished',
            },
          ),
        ),
      );
      return;
    }

    // SOMATOM CT: open existing ProductDetailsScreen with CT data.
    if (normalizedName.contains('somatom') ||
        normalizedName.contains('ct scanner')) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const ProductDetailsScreen(
            productName: 'Siemens SOMATOM go. CT Scanner',
            category: 'Imaging Equipment',
            location: 'Mumbai, Maharashtra',
            price: '₹ 85,00,000',
            image: 'assets/images/somatom_ct_scanner.png',
            shortName: 'Siemens SOMATOM go.',
            galleryImages: [
              'assets/images/somatom_ct_scanner.png',
            ],
            product: {
              'productName': 'Siemens SOMATOM go. CT Scanner',
              'category': 'Imaging Equipment',
              'location': 'Mumbai, Maharashtra',
              'price': '₹ 85,00,000',
              'image': 'assets/images/somatom_ct_scanner.png',
              'shortName': 'Siemens SOMATOM go.',
              'type': 'Used',
            },
          ),
        ),
      );
      return;
    }

    // Other products use the same existing details screen.
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(
          productName: name,
          category: product['category'] as String,
          location: product['location'] as String,
          price: product['price'] as String,
          image: product['image'] as String,
          shortName: product['shortName'] as String,
          galleryImages: List<String>.from(
            product['galleryImages'] ?? <String>[],
          ),
          product: <String, String>{
            'productName': name,
            'category': product['category'] as String,
            'location': product['location'] as String,
            'price': product['price'] as String,
            'image': product['image'] as String,
            'shortName': product['shortName'] as String,
            'type': product['type'] as String,
          },
        ),
      ),
    );
  }

  void _toggleFavorite(Map<String, dynamic> product) {
    final String name = product['name'] as String;
    final bool isFavorite = _favoriteProducts.contains(name);

    setState(() {
      if (isFavorite) {
        _favoriteProducts.remove(name);
      } else {
        _favoriteProducts.add(name);
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavorite
              ? 'Removed from favorites.'
              : 'Added to favorites.',
          style: const TextStyle(fontSize: 11),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _confirmClearHistory() {
    if (_products.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Recently viewed history is already empty.'),
          backgroundColor: websiteNavy,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        title: const Text(
          'Clear History?',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: websiteNavy,
          ),
        ),
        content: const Text(
          'Are you sure you want to clear all recently viewed products?',
          style: TextStyle(
            fontSize: 12,
            color: websiteTextGrey,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontSize: 12,
                color: websiteTextGrey,
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _products.clear();
                _favoriteProducts.clear();
              });

              Navigator.pop(dialogContext);

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Recently viewed history cleared.'),
                  backgroundColor: websiteNavy,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: websiteNavy,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text(
              'Clear History',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationsScreen(),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.only(bottom: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 28,
                              minHeight: 32,
                            ),
                            icon: const Icon(
                              Icons.chevron_left,
                              size: 24,
                              color: websiteNavy,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Expanded(
                            child: Text(
                              'Recently Viewed',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: websiteNavy,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: _confirmClearHistory,
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 4,
                              ),
                              minimumSize: Size.zero,
                              tapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Clear History',
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                                color: websiteBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Products you recently viewed',
                        style: TextStyle(
                          fontSize: 12,
                          color: websiteTextGrey,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (_products.isEmpty)
                      _buildEmptyState()
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          itemCount: _products.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 12,
                            childAspectRatio: 2.1,
                          ),
                          itemBuilder: (context, index) =>
                              _buildProductCard(_products[index]),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const WebsiteBottomNavigation(selectedIndex: 0),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(Map<String, dynamic> product) {
    final String name = product['name'] as String;
    final String imagePath = product['image'] as String;
    final bool isFavorite = _favoriteProducts.contains(name);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: () => _openProductDetails(product),
        borderRadius: BorderRadius.circular(9),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: websiteBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(9),
                        ),
                        child: Container(
                          color: websiteLightGrey,
                          padding: const EdgeInsets.all(8),
                          child: Image.asset(
                            imagePath,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(
                                  Icons.medical_services_outlined,
                                  color: websiteTeal,
                                  size: 34,
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Material(
                        color: Colors.white,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => _toggleFavorite(product),
                          child: Padding(
                            padding: const EdgeInsets.all(5),
                            child: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 19,
                              color: isFavorite
                                  ? websiteTeal
                                  : websiteNavy,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 6,
                      bottom: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: websiteTeal,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product['type'] as String,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 7, 8, 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: websiteNavy,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        product['category'] as String,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9.5,
                          color: websiteTextGrey,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        product['price'] as String,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 12,
                            color: websiteTextGrey,
                          ),
                          const SizedBox(width: 3),
                          Expanded(
                            child: Text(
                              product['location'] as String,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 9,
                                color: websiteTextGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        product['viewed'] as String,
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
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 45,
      ),
      child: Center(
        child: Column(
          children: [
            Container(
              width: 76,
              height: 76,
              decoration: const BoxDecoration(
                color: websiteLightTeal,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.history,
                size: 38,
                color: websiteTeal,
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'No Recently Viewed Products',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
            const SizedBox(height: 7),
            const Text(
              'Products you view will appear here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                color: websiteTextGrey,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteNavy,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'Go Back',
                style: TextStyle(fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
