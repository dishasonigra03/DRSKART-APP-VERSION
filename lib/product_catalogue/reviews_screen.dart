import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  // ============================================================
  // SELECTED FILTER
  // ============================================================

  String _selectedFilter = 'All';

  // ============================================================
  // REVIEWS
  // ============================================================

  final List<Map<String, String>> _reviews = [
    {
      'initials': 'RS',
      'name': 'Dr. Rajesh Sharma',
      'date': '10 May 2024',
      'rating': '5.0',
      'comment':
          'Excellent machine in great condition. Seller is very cooperative and responsive.',
    },
    {
      'initials': 'NV',
      'name': 'Nidhi Verma',
      'date': '02 May 2024',
      'rating': '4.0',
      'comment':
          'Good product and delivery was on time. Overall satisfied.',
    },
    {
      'initials': 'AK',
      'name': 'Arun Kumar',
      'date': '28 Apr 2024',
      'rating': '5.0',
      'comment':
          'Smooth transaction and genuine seller. Highly recommended!',
    },
    {
      'initials': 'PM',
      'name': 'Priya Mehta',
      'date': '24 Apr 2024',
      'rating': '5.0',
      'comment':
          'Very good quality equipment. Installation was smooth.',
    },
    {
      'initials': 'VS',
      'name': 'Vikram Singh',
      'date': '20 Apr 2024',
      'rating': '5.0',
      'comment':
          'Excellent service and very professional seller.',
    },
    {
      'initials': 'AM',
      'name': 'Anita Malhotra',
      'date': '18 Apr 2024',
      'rating': '5.0',
      'comment':
          'Product was exactly as described. Very happy with the purchase.',
    },
    {
      'initials': 'RK',
      'name': 'Rohit Kumar',
      'date': '15 Apr 2024',
      'rating': '4.0',
      'comment':
          'Good product and seller communication was helpful.',
    },
    {
      'initials': 'SK',
      'name': 'Sneha Kapoor',
      'date': '12 Apr 2024',
      'rating': '4.0',
      'comment':
          'Overall a good experience. Delivery was completed on time.',
    },
    {
      'initials': 'MS',
      'name': 'Manish Shah',
      'date': '08 Apr 2024',
      'rating': '3.0',
      'comment':
          'Product is good but delivery took slightly longer than expected.',
    },
    {
      'initials': 'DT',
      'name': 'Deepak Thakur',
      'date': '05 Apr 2024',
      'rating': '2.0',
      'comment':
          'Product was acceptable, but the overall experience could be improved.',
    },
  ];

  // ============================================================
  // RATING COUNTS
  // ============================================================

  int get _allCount => _reviews.length;

  int get _fiveStarCount {
    return _reviews
        .where(
          (review) => review['rating'] == '5.0',
        )
        .length;
  }

  int get _fourStarCount {
    return _reviews
        .where(
          (review) => review['rating'] == '4.0',
        )
        .length;
  }

  int get _threeStarCount {
    return _reviews
        .where(
          (review) => review['rating'] == '3.0',
        )
        .length;
  }

  int get _twoStarCount {
    return _reviews
        .where(
          (review) => review['rating'] == '2.0',
        )
        .length;
  }

  // ============================================================
  // FILTERED REVIEWS
  // ============================================================

  List<Map<String, String>> get _filteredReviews {
    if (_selectedFilter == 'All') {
      return _reviews;
    }

    return _reviews.where((review) {
      return review['rating'] ==
          '$_selectedFilter.0';
    }).toList();
  }

  // ============================================================
  // SELECT FILTER
  // ============================================================

  void _selectFilter(String filter) {
    setState(() {
      _selectedFilter = filter;
    });
  }

  // ============================================================
  // WRITE REVIEW
  // ============================================================

  void _showWriteReviewDialog() {
    double selectedRating = 5.0;

    final TextEditingController nameController =
        TextEditingController();

    final TextEditingController reviewController =
        TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (
            context,
            setDialogState,
          ) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(10),
              ),
              title: const Text(
                'Write a Review',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
              content:
                  SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Name',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 6),

                    TextField(
                      controller:
                          nameController,
                      style: const TextStyle(
                        fontSize: 13,
                        color: websiteNavy,
                      ),
                      decoration:
                          InputDecoration(
                        hintText:
                            'Enter your name',
                        hintStyle:
                            const TextStyle(
                          fontSize: 12,
                          color:
                              websiteTextGrey,
                        ),
                        contentPadding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 10,
                          vertical: 9,
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(7),
                          borderSide:
                              const BorderSide(
                            color:
                                websiteBorder,
                          ),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(7),
                          borderSide:
                              const BorderSide(
                            color:
                                websiteBorder,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your Rating',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Row(
                      children:
                          List.generate(
                        5,
                        (index) {
                          final int
                              starNumber =
                              index + 1;

                          return GestureDetector(
                            onTap: () {
                              setDialogState(
                                () {
                                  selectedRating =
                                      starNumber
                                          .toDouble();
                                },
                              );
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets
                                      .only(
                                right: 4,
                              ),
                              child: Icon(
                                starNumber <=
                                        selectedRating
                                    ? Icons.star
                                    : Icons
                                        .star_border,
                                size: 23,
                                color:
                                    const Color(
                                  0xFFFFB000,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Your Review',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            FontWeight.w600,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 5),

                    TextField(
                      controller:
                          reviewController,
                      maxLines: 4,
                      style: const TextStyle(
                        fontSize: 13,
                        color: websiteNavy,
                      ),
                      decoration:
                          InputDecoration(
                        hintText:
                            'Write your experience...',
                        hintStyle:
                            const TextStyle(
                          fontSize: 12,
                          color:
                              websiteTextGrey,
                        ),
                        contentPadding:
                            const EdgeInsets.all(
                          10,
                        ),
                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(7),
                          borderSide:
                              const BorderSide(
                            color:
                                websiteBorder,
                          ),
                        ),
                        enabledBorder:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius
                                  .circular(7),
                          borderSide:
                              const BorderSide(
                            color:
                                websiteBorder,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              actionsPadding:
                  const EdgeInsets.fromLTRB(
                10,
                0,
                10,
                10,
              ),
              actions: [
                SizedBox(
                  height: 34,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(
                        dialogContext,
                      );
                    },
                    style:
                        OutlinedButton.styleFrom(
                      side:
                          const BorderSide(
                        color: websiteTeal,
                      ),
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        fontSize: 11,
                        color: websiteTeal,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                SizedBox(
                  height: 34,
                  child: ElevatedButton(
                    onPressed: () {
                      final String name =
                          nameController.text
                              .trim();

                      final String review =
                          reviewController.text
                              .trim();

                      if (name.isEmpty ||
                          review.isEmpty) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Please enter your name and review',
                            ),
                          ),
                        );
                        return;
                      }

                      setState(() {
                        _reviews.insert(
                          0,
                          {
                            'initials':
                                _getInitials(
                              name,
                            ),
                            'name': name,
                            'date': 'Today',
                            'rating':
                                selectedRating
                                    .toStringAsFixed(
                              1,
                            ),
                            'comment': review,
                          },
                        );

                        _selectedFilter =
                            'All';
                      });

                      Navigator.pop(
                        dialogContext,
                      );

                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Review submitted successfully',
                          ),
                          duration:
                              Duration(
                            milliseconds: 1500,
                          ),
                        ),
                      );
                    },
                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          websiteTeal,
                      foregroundColor:
                          Colors.white,
                      elevation: 0,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          7,
                        ),
                      ),
                    ),
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ============================================================
  // GET INITIALS
  // ============================================================

  String _getInitials(String name) {
    final List<String> parts =
        name.trim().split(
              RegExp(r'\s+'),
            );

    if (parts.isEmpty) {
      return 'U';
    }

    if (parts.length == 1) {
      return parts.first
          .substring(
            0,
            parts.first.length >= 2
                ? 2
                : 1,
          )
          .toUpperCase();
    }

    return '${parts.first[0]}${parts.last[0]}'
        .toUpperCase();
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ============================================================
            // COMMON WEBSITE HEADER
            // ============================================================

            WebsiteHeader(
              onMenu: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const SideMenuScreen(),
                  ),
                );
              },
              onCart: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const ShoppingCartScreen(),
                  ),
                );
              },
              onNotification: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const NotificationsScreen(),
                  ),
                );
              },
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(10, 4, 10, 0),
              child: Row(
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
                  const Text(
                    'Reviews',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            // ============================================================
            // CONTENT
            // ============================================================

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    // --------------------------------------------------
                    // OVERALL RATING
                    // --------------------------------------------------

                    const Text(
                      '4.8',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: List.generate(
                        5,
                        (index) =>
                            const Icon(
                          Icons.star,
                          size: 15,
                          color:
                              Color(0xFFFFB000),
                        ),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      'Based on $_allCount reviews',
                      style: const TextStyle(
                        fontSize: 11,
                        color:
                            websiteTextGrey,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // --------------------------------------------------
                    // REVIEW FILTERS
                    // --------------------------------------------------

                    SizedBox(
                      height: 26,
                      child: ListView(
                        scrollDirection:
                            Axis.horizontal,
                        padding:
                            const EdgeInsets
                                .symmetric(
                          horizontal: 10,
                        ),
                        children: [
                          _RatingFilter(
                            text:
                                'All ($_allCount)',
                            selected:
                                _selectedFilter ==
                                    'All',
                            onTap: () {
                              _selectFilter(
                                'All',
                              );
                            },
                          ),

                          _RatingFilter(
                            text:
                                '5 ★ ($_fiveStarCount)',
                            selected:
                                _selectedFilter ==
                                    '5',
                            onTap: () {
                              _selectFilter(
                                '5',
                              );
                            },
                          ),

                          _RatingFilter(
                            text:
                                '4 ★ ($_fourStarCount)',
                            selected:
                                _selectedFilter ==
                                    '4',
                            onTap: () {
                              _selectFilter(
                                '4',
                              );
                            },
                          ),

                          _RatingFilter(
                            text:
                                '3 ★ ($_threeStarCount)',
                            selected:
                                _selectedFilter ==
                                    '3',
                            onTap: () {
                              _selectFilter(
                                '3',
                              );
                            },
                          ),

                          _RatingFilter(
                            text:
                                '2 ★ ($_twoStarCount)',
                            selected:
                                _selectedFilter ==
                                    '2',
                            onTap: () {
                              _selectFilter(
                                '2',
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 6),

                    // --------------------------------------------------
                    // REVIEWS
                    // --------------------------------------------------

                    if (_filteredReviews.isEmpty)
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(
                          vertical: 30,
                        ),
                        child: Text(
                          'No reviews found',
                          style: TextStyle(
                            fontSize: 12,
                            color:
                                websiteTextGrey,
                          ),
                        ),
                      )
                    else
                      ..._filteredReviews.map(
                        (review) {
                          return _ReviewItem(
                            initials:
                                review['initials']!,
                            name:
                                review['name']!,
                            date:
                                review['date']!,
                            rating:
                                review['rating']!,
                            comment:
                                review['comment']!,
                          );
                        },
                      ),

                    const SizedBox(height: 10),

                    // --------------------------------------------------
                    // WRITE REVIEW
                    // --------------------------------------------------

                    Padding(
                      padding:
                          const EdgeInsets
                              .symmetric(
                        horizontal: 10,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        height: 38,
                        child: OutlinedButton(
                          onPressed:
                              _showWriteReviewDialog,
                          style:
                              OutlinedButton
                                  .styleFrom(
                            side:
                                const BorderSide(
                              color:
                                  websiteTeal,
                            ),
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                7,
                              ),
                            ),
                          ),
                          child: const Text(
                            'Write a Review',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight:
                                  FontWeight.w600,
                              color:
                                  websiteTeal,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            // ============================================================
            // COMMON WEBSITE BOTTOM NAVIGATION
            // ============================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// RATING FILTER
// ============================================================

class _RatingFilter extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback? onTap;

  const _RatingFilter({
    required this.text,
    this.selected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 24,
        margin: const EdgeInsets.only(
          right: 5,
        ),
        padding:
            const EdgeInsets.symmetric(
          horizontal: 8,
        ),
        decoration: BoxDecoration(
          color: selected
              ? websiteTeal
              : Colors.white,
          borderRadius:
              BorderRadius.circular(10),
          border: Border.all(
            color: selected
                ? websiteTeal
                : websiteTextGrey
                    .withValues(alpha: 0.25),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          softWrap: false,
          style: TextStyle(
            fontSize: 8,
            height: 1,
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : websiteNavy,
          ),
        ),
      ),
    );
  }
}

// ============================================================
// REVIEW ITEM
// ============================================================

class _ReviewItem extends StatelessWidget {
  final String initials;
  final String name;
  final String date;
  final String rating;
  final String comment;

  const _ReviewItem({
    required this.initials,
    required this.name,
    required this.date,
    required this.rating,
    required this.comment,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      padding:
          const EdgeInsets.symmetric(
        vertical: 11,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: websiteTextGrey
                .withValues(alpha: 0.18),
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          // PROFILE INITIALS
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: websiteTextGrey
                  .withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: const TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteTextGrey,
              ),
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                // NAME + VERIFIED + RATING
                Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: name,
                              style:
                                  const TextStyle(
                                fontSize: 11,
                                fontWeight:
                                    FontWeight
                                        .w700,
                                color:
                                    websiteNavy,
                              ),
                            ),
                            const TextSpan(
                              text:
                                  ' • Verified Buyer',
                              style:
                                  TextStyle(
                                fontSize: 9,
                                fontWeight:
                                    FontWeight
                                        .w500,
                                color:
                                    websiteTeal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(width: 5),

                    Row(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [
                        ...List.generate(
                          5,
                          (index) =>
                              const Icon(
                            Icons.star,
                            size: 10,
                            color:
                                Color(0xFFFFB000),
                          ),
                        ),

                        const SizedBox(
                          width: 3,
                        ),

                        Text(
                          rating,
                          style:
                              const TextStyle(
                            fontSize: 9,
                            color:
                                websiteNavy,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 3),

                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 9,
                    color:
                        websiteTextGrey,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  comment,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.35,
                    color:
                        websiteTextGrey,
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
