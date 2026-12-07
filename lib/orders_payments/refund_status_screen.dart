import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'package:drskart/website/side_menu_screen.dart';
class RefundStatusScreen extends StatefulWidget {
  const RefundStatusScreen({super.key});

  @override
  State<RefundStatusScreen> createState() =>
      _RefundStatusScreenState();
}

class _RefundStatusScreenState
    extends State<RefundStatusScreen> {
  bool supportContacted = false;

  // ================================================================
  // CONTACT SUPPORT
  // ================================================================

  void _contactSupport() {
    setState(() {
      supportContacted = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Customer support contacted',
        ),
        backgroundColor: websiteTeal,
      ),
    );
  }

  // ================================================================
  // BUILD
  // ================================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Column(
          children: [
            PreferredSize(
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


            // --------------------------------------------------------
            // CONTENT
            // --------------------------------------------------------

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  10,
                  8,
                  10,
                  18,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Refund Status',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 8),

                    // ------------------------------------------------
                    // REFUND INFORMATION
                    // ------------------------------------------------

                    const _RefundInfoCard(),

                    const SizedBox(height: 14),

                    const Text(
                      'Refund Progress',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 7),

                    // ------------------------------------------------
                    // REFUND TIMELINE
                    // ------------------------------------------------

                    const _RefundTimeline(),

                    const SizedBox(height: 13),

                    // ------------------------------------------------
                    // REFUND DETAILS
                    // ------------------------------------------------

                    const _RefundDetails(),

                    const SizedBox(height: 12),

                    // ------------------------------------------------
                    // HELP
                    // ------------------------------------------------

                    _HelpCard(
                      supportContacted:
                          supportContacted,
                      onPressed: _contactSupport,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ------------------------------------------------------------
      // SHARED WEBSITE BOTTOM NAVIGATION
      // ------------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 3,
      ),
    );
  }
}

// ================================================================
// REFUND INFO CARD
// ================================================================

class _RefundInfoCard extends StatelessWidget {
  const _RefundInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: const Column(
        children: [
          _RefundInfoRow(
            label: 'Refund ID',
            value: 'REF12567890',
          ),

          _RefundInfoRow(
            label: 'Order ID',
            value: 'ORD12567890',
          ),

          _RefundInfoRow(
            label: 'Date Requested',
            value: '19 May 2024',
          ),

          Row(
            children: [
              Text(
                'Status',
                style: TextStyle(
                  fontSize: 8,
                  color: websiteTextGrey,
                ),
              ),

              Spacer(),

              _ProgressBadge(),
            ],
          ),
        ],
      ),
    );
  }
}

// ================================================================
// REFUND INFO ROW
// ================================================================

class _RefundInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _RefundInfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 7,
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8,
              color: websiteTextGrey,
            ),
          ),

          const Spacer(),

          Text(
            value,
            style: const TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// STATUS BADGE
// ================================================================

class _ProgressBadge extends StatelessWidget {
  const _ProgressBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0D9),
        borderRadius:
            BorderRadius.circular(7),
      ),
      child: const Text(
        'In Progress',
        style: TextStyle(
          fontSize: 7,
          fontWeight: FontWeight.w600,
          color: Color(0xFFE59A25),
        ),
      ),
    );
  }
}

// ================================================================
// REFUND TIMELINE DATA
// ================================================================

class _RefundTimelineStep {
  final String title;
  final String date;
  final String description;
  final bool active;

  const _RefundTimelineStep({
    required this.title,
    required this.date,
    required this.description,
    required this.active,
  });
}

// ================================================================
// REFUND TIMELINE
// ================================================================

class _RefundTimeline extends StatelessWidget {
  const _RefundTimeline();

  static const List<_RefundTimelineStep>
      steps = [
    _RefundTimelineStep(
      title: 'Return Request Accepted',
      date: '19 May 2024, 02:30 PM',
      description:
          'Your return request has been accepted.',
      active: true,
    ),

    _RefundTimelineStep(
      title: 'Item Received',
      date: '21 May 2024, 10:15 AM',
      description:
          'We have received your returned item and verifying it.',
      active: true,
    ),

    _RefundTimelineStep(
      title: 'Refund Initiated',
      date: '',
      description:
          'Your refund is being processed.',
      active: false,
    ),

    _RefundTimelineStep(
      title: 'Refund Completed',
      date: '',
      description:
          'Refund amount will be credited to your original payment method.',
      active: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0;
            i < steps.length;
            i++)
          _TimelineRow(
            step: steps[i],
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

// ================================================================
// TIMELINE ROW
// ================================================================

class _TimelineRow extends StatelessWidget {
  final _RefundTimelineStep step;
  final bool isLast;

  const _TimelineRow({
    required this.step,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    final Color inactiveColor =
        const Color(0xFFC8D0D5);

    final Color inactiveLineColor =
        const Color(0xFFDCE2E5);

    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 21,
          child: Column(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: step.active
                      ? websiteTeal
                      : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: step.active
                        ? websiteTeal
                        : inactiveColor,
                  ),
                ),
              ),

              if (!isLast)
                Container(
                  width: 1,
                  height: 37,
                  color: step.active
                      ? websiteTeal
                      : inactiveLineColor,
                ),
            ],
          ),
        ),

        Expanded(
          child: Padding(
            padding:
                const EdgeInsets.only(
              bottom: 10,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: const TextStyle(
                    fontSize: 8,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),

                if (step.date.isNotEmpty) ...[
                  const SizedBox(height: 2),

                  Text(
                    step.date,
                    style: const TextStyle(
                      fontSize: 7,
                      color:
                          websiteTextGrey,
                    ),
                  ),
                ],

                const SizedBox(height: 2),

                Text(
                  step.description,
                  style: const TextStyle(
                    fontSize: 7,
                    color:
                        websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ================================================================
// REFUND DETAILS
// ================================================================

class _RefundDetails extends StatelessWidget {
  const _RefundDetails();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Refund Details',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 7),

          _detailRow(
            'Refund Amount',
            '₹1,25,00,000',
          ),

          _detailRow(
            'Refund Method',
            'Original Payment Method (UPI)',
          ),

          _detailRow(
            'Estimated Refund Date',
            '25 May 2024',
          ),
        ],
      ),
    );
  }

  Widget _detailRow(
    String title,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 3,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 7,
              color: websiteTextGrey,
            ),
          ),

          const Spacer(),

          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 7,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ================================================================
// HELP CARD
// ================================================================

class _HelpCard extends StatelessWidget {
  final VoidCallback onPressed;
  final bool supportContacted;

  const _HelpCard({
    required this.onPressed,
    required this.supportContacted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: websiteLightGrey,
        borderRadius:
            BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'Need Help?',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 3),

          const Text(
            'Contact our support team for any assistance with your refund.',
            style: TextStyle(
              fontSize: 7,
              color: websiteTextGrey,
            ),
          ),

          const SizedBox(height: 7),

          SizedBox(
            width: double.infinity,
            height: 32,
            child: OutlinedButton(
              onPressed: onPressed,
              style: OutlinedButton.styleFrom(
                foregroundColor: websiteTeal,
                side: const BorderSide(
                  color: websiteTeal,
                ),
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(6),
                ),
              ),
              child: Text(
                supportContacted
                    ? 'Support Contacted'
                    : 'Contact Support',
                style: const TextStyle(
                  fontSize: 8,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}