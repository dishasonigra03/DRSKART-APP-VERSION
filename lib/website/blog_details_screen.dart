
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class BlogDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> blog;

  const BlogDetailsScreen({
    super.key,
    required this.blog,
  });

  @override
  Widget build(BuildContext context) {
    final String category = blog['category'] as String? ?? '';
    final String title = blog['title'] as String? ?? '';
    final String date = blog['date'] as String? ?? '';
    final String readTime =
        blog['readTime'] as String? ?? '5 min read';
    final String image = blog['image'] as String? ?? '';
    final String introduction =
        blog['introduction'] as String? ?? '';
    final String heading = blog['heading'] as String? ?? '';
    final List<String> points =
        List<String>.from(blog['points'] ?? []);

    return Scaffold(
      backgroundColor: websiteLightGrey,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(84),
        child: SafeArea(
          child: SizedBox(
            height: 60,
            child: WebsiteHeader(
              onMenu: () {
                Navigator.pushNamed(context, '/side-menu');
              },
              onCart: () {
                Navigator.pushNamed(context, '/cart');
              },
              onNotification: () {
                Navigator.pushNamed(
                  context,
                  '/notifications',
                );
              },
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back to blogs
            InkWell(
              onTap: () => Navigator.pop(context),
              borderRadius: BorderRadius.circular(8),
              child: const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 8,
                  horizontal: 4,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: websiteNavy,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Back to Blogs',
                      style: TextStyle(
                        color: websiteNavy,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Blog details card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: websiteBorder,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: websiteLightTeal,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      category,
                      style: const TextStyle(
                        color: websiteNavy,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Blog title
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: websiteNavy,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Date and reading time
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    crossAxisAlignment:
                        WrapCrossAlignment.center,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 16,
                            color: websiteTextGrey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            date,
                            style: const TextStyle(
                              fontSize: 13,
                              color: websiteTextGrey,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 16,
                            color: websiteTextGrey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            readTime,
                            style: const TextStyle(
                              fontSize: 13,
                              color: websiteTextGrey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Complete image visible without cropping
                  if (image.isNotEmpty)
                    Container(
                      width: double.infinity,
                      height: 240,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: websiteBorder,
                        ),
                      ),
                      child: Image.asset(
                        image,
                        fit: BoxFit.contain,
                        alignment: Alignment.center,
                        errorBuilder: (
                          context,
                          error,
                          stackTrace,
                        ) {
                          return const Center(
                            child: Icon(
                              Icons.image_not_supported_outlined,
                              size: 48,
                              color: websiteTextGrey,
                            ),
                          );
                        },
                      ),
                    ),

                  const SizedBox(height: 22),

                  // Introduction
                  Text(
                    introduction,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Color(0xFF455468),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Section heading
                  if (heading.isNotEmpty)
                    Text(
                      heading,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: websiteNavy,
                        height: 1.4,
                      ),
                    ),

                  const SizedBox(height: 14),

                  // Blog information points
                  ...points.map(
                    (point) => Padding(
                      padding: const EdgeInsets.only(
                        bottom: 14,
                      ),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 4),
                            child: Icon(
                              Icons.check_circle,
                              size: 19,
                              color: websiteTeal,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              point,
                              style: const TextStyle(
                                fontSize: 15,
                                height: 1.6,
                                color: Color(0xFF455468),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Back button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 18,
                      ),
                      label: const Text(
                        'Back to Blogs',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: websiteNavy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(),
    );
  }
}
