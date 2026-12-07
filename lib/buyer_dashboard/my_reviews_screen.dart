import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../buyer_dashboard/notifications_screen.dart';

class MyReviewsScreen extends StatefulWidget {
  const MyReviewsScreen({super.key});

  @override
  State<MyReviewsScreen> createState() => _MyReviewsScreenState();
}

class _MyReviewsScreenState extends State<MyReviewsScreen> {
  final List<Map<String, dynamic>> reviews = [
    {
      'product': 'Siemens SOMATOM go. CT Scanner',
      'seller': 'MedEquip Solutions',
      'rating': 5,
      'review': 'Great product and excellent support from the seller.',
      'date': 'Reviewed on 08 May, 2024',
      'image': 'assets/images/somatom_ct_scanner.png',
      'expanded': false,
    },
    {
      'product': 'Philips Affiniti 70 Ultrasound System',
      'seller': 'HealthCare Hub',
      'rating': 4,
      'review': 'Good machine condition and fast delivery.',
      'date': 'Reviewed on 05 May, 2024',
      'image': 'assets/images/ultrasound.png',
      'expanded': false,
    },
    {
      'product': 'Mindray BeneVision N1 Patient Monitor',
      'seller': 'SurgiCare India',
      'rating': 5,
      'review': 'Reliable monitor with great features.',
      'date': 'Reviewed on 02 May, 2024',
      'image': 'assets/images/patient_monitor.png',
      'expanded': false,
    },
  ];

  void _openSideMenu(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
  }

  double get _averageRating {
    if (reviews.isEmpty) return 0;

    final total = reviews.fold<int>(
      0,
      (sum, review) => sum + (review['rating'] as int),
    );

    return total / reviews.length;
  }

  void _showReviewDialog({int? index}) {
    final bool isEditing = index != null;
    final review = isEditing ? reviews[index] : null;

    final productController = TextEditingController(
      text: review?['product'] ?? '',
    );
    final sellerController = TextEditingController(
      text: review?['seller'] ?? '',
    );
    final reviewController = TextEditingController(
      text: review?['review'] ?? '',
    );

    int selectedRating = review?['rating'] ?? 5;
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text(
                isEditing ? 'Edit Review' : 'Write a Review',
                style: const TextStyle(
                  color: websiteNavy,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: productController,
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: 'Product Name',
                          labelStyle: TextStyle(fontSize: 12),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter product name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: sellerController,
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: 'Seller Name',
                          labelStyle: TextStyle(fontSize: 12),
                          border: OutlineInputBorder(),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter seller name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Your Rating',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: websiteNavy,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: List.generate(5, (starIndex) {
                          final rating = starIndex + 1;

                          return IconButton(
                            visualDensity: VisualDensity.compact,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 34,
                              minHeight: 38,
                            ),
                            onPressed: () {
                              setDialogState(() {
                                selectedRating = rating;
                              });
                            },
                            icon: Icon(
                              rating <= selectedRating
                                  ? Icons.star
                                  : Icons.star_border,
                              color: Colors.amber,
                              size: 28,
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: reviewController,
                        maxLines: 4,
                        style: const TextStyle(fontSize: 13),
                        decoration: const InputDecoration(
                          labelText: 'Your Review',
                          labelStyle: TextStyle(fontSize: 12),
                          hintText: 'Share your experience...',
                          hintStyle: TextStyle(fontSize: 12),
                          border: OutlineInputBorder(),
                          alignLabelWithHint: true,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Please enter your review';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text(
                    'Cancel',
                    style: TextStyle(
                      color: websiteTextGrey,
                      fontSize: 13,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteNavy,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    setState(() {
                      if (isEditing) {
                        reviews[index] = {
                          ...reviews[index],
                          'product': productController.text.trim(),
                          'seller': sellerController.text.trim(),
                          'rating': selectedRating,
                          'review': reviewController.text.trim(),
                        };
                      } else {
                        reviews.insert(0, {
                          'product': productController.text.trim(),
                          'seller': sellerController.text.trim(),
                          'rating': selectedRating,
                          'review': reviewController.text.trim(),
                          'date': 'Reviewed today',
                          'image': 'assets/images/mri_machine.png',
                          'expanded': false,
                        });
                      }
                    });

                    Navigator.pop(dialogContext);

                    ScaffoldMessenger.of(this.context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isEditing
                              ? 'Review updated successfully'
                              : 'Review added successfully',
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    isEditing ? 'Update Review' : 'Submit Review',
                    style: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      productController.dispose();
      sellerController.dispose();
      reviewController.dispose();
    });
  }

  void _deleteReview(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Delete Review',
            style: TextStyle(
              color: websiteNavy,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Are you sure you want to delete this review?',
            style: TextStyle(fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(
                  color: websiteTextGrey,
                  fontSize: 12,
                ),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteNavy,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  reviews.removeAt(index);
                });

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Review deleted successfully',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStars(int rating, {double size = 16}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: size,
        );
      }),
    );
  }

  Widget _buildReviewCard(int index) {
    final review = reviews[index];
    final bool expanded = review['expanded'] as bool;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: websiteBorder),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          setState(() {
            review['expanded'] = !expanded;
          });
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      review['image'] as String,
                      width: 58,
                      height: 58,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 58,
                          height: 58,
                          color: websiteLightGrey,
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.medical_services_outlined,
                            color: websiteNavy,
                            size: 28,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          review['product'] as String,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Seller: ${review['seller']}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: websiteTextGrey,
                          ),
                        ),
                        const SizedBox(height: 6),
                        _buildStars(review['rating'] as int),
                      ],
                    ),
                  ),
                  Icon(
                    expanded ? Icons.expand_less : Icons.expand_more,
                    color: websiteNavy,
                    size: 22,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                review['review'] as String,
                style: const TextStyle(
                  fontSize: 12,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                review['date'] as String,
                style: const TextStyle(
                  fontSize: 10,
                  color: websiteTextGrey,
                ),
              ),
              if (expanded) ...[
                const Divider(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _showReviewDialog(index: index),
                        icon: const Icon(
                          Icons.edit_outlined,
                          size: 16,
                        ),
                        label: const Text(
                          'Edit Review',
                          style: TextStyle(fontSize: 12),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: websiteNavy,
                          side: const BorderSide(color: websiteNavy),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _deleteReview(index),
                        icon: const Icon(
                          Icons.delete_outline,
                          size: 16,
                        ),
                        label: const Text(
                          'Delete Review',
                          style: TextStyle(fontSize: 12),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              onMenu: () => _openSideMenu(context),
              onCart: () => _openCart(context),
              onNotification: () => _openNotifications(context),
            ),
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back,
                      color: websiteNavy,
                      size: 22,
                    ),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 36,
                      minHeight: 36,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Expanded(
                    child: Text(
                      'My Reviews',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: websiteNavy,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Reviews you have submitted',
                style: TextStyle(
                  fontSize: 12,
                  color: websiteTextGrey,
                ),
              ),
              const SizedBox(height: 20),

              // Review summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: websiteBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Total Reviews',
                            style: TextStyle(
                              fontSize: 13,
                              color: websiteTextGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '${reviews.length}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: websiteNavy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 52,
                      color: websiteBorder,
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Average Rating',
                            style: TextStyle(
                              fontSize: 13,
                              color: websiteTextGrey,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Text(
                                _averageRating.toStringAsFixed(1),
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: websiteNavy,
                                ),
                              ),
                              const SizedBox(width: 5),
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 21,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Write a Review button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showReviewDialog(),
                  icon: const Icon(
                    Icons.rate_review,
                    color: Colors.white,
                    size: 18,
                  ),
                  label: const Text(
                    'Write a Review',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteNavy,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              if (reviews.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 35,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: websiteBorder),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.rate_review_outlined,
                        size: 42,
                        color: websiteTextGrey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'No reviews yet',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: websiteNavy,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Write your first review to share your experience.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: websiteTextGrey,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ...List.generate(
                  reviews.length,
                  (index) => _buildReviewCard(index),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: WebsiteBottomNavigation(),
    );
  }
}
