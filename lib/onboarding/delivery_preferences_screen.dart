import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../screens/terms_privacy_screen.dart';

class DeliveryPreferencesScreen extends StatefulWidget {
  const DeliveryPreferencesScreen({super.key});

  @override
  State<DeliveryPreferencesScreen> createState() =>
      _DeliveryPreferencesScreenState();
}

class _DeliveryPreferencesScreenState
    extends State<DeliveryPreferencesScreen> {
  // No option selected initially.
  int? selectedIndex;

  String? selectionError;

  final List<Map<String, dynamic>> deliveryOptions = [
    {
      'title': 'Pan India Delivery',
      'subtitle': 'Deliver to all locations in India',
      'icon': Icons.public_rounded,
    },
    {
      'title': 'Within State',
      'subtitle': 'Deliver within my state',
      'icon': Icons.map_outlined,
    },
    {
      'title': 'Local Delivery Only',
      'subtitle': 'Deliver within my city/local area',
      'icon': Icons.location_on_outlined,
    },
    {
      'title': 'Self Pickup',
      'subtitle': 'Buyer arranges pickup',
      'icon': Icons.storefront_outlined,
    },
  ];

  // ==================================================
  // CONTINUE
  // ==================================================

  void _continue() {
    FocusScope.of(context).unfocus();

    if (selectedIndex == null) {
      setState(() {
        selectionError =
            'Please select a delivery preference to continue.';
      });
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TermsPrivacyScreen(),
      ),
    );
  }

  // ==================================================
  // SCREEN UI
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),

              // Back button.
              const DrsKartBackButton(),

              // Logo.
              const DrsKartLogo(
                width: 125,
              ),

              const SizedBox(height: 16),

              const Text(
                'Delivery Preferences',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'How would you prefer to manage deliveries?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                height: 1,
                color: const Color(0xFFE5E9ED),
              ),

              const SizedBox(height: 16),

              // Delivery options and bottom actions.
              Expanded(
                child: Column(
                  children: [
                    ...List.generate(
                      deliveryOptions.length,
                      (index) => _deliveryOption(
                        index: index,
                        title: deliveryOptions[index]['title']
                            as String,
                        subtitle:
                            deliveryOptions[index]['subtitle']
                                as String,
                        icon: deliveryOptions[index]['icon']
                            as IconData,
                      ),
                    ),

                    // Validation message.
                    if (selectionError != null) ...[
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            size: 13,
                            color: Colors.red,
                          ),
                          const SizedBox(width: 5),
                          Flexible(
                            child: Text(
                              selectionError!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 10,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],

                    // Selected preference confirmation.
                    if (selectedIndex != null) ...[
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0F8F6),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.check_circle_outline_rounded,
                              size: 16,
                              color: websiteTeal,
                            ),
                            const SizedBox(width: 7),
                            Expanded(
                              child: Text(
                                'Selected: ${deliveryOptions[selectedIndex!]['title']}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: websiteTeal,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 18),

                    const Text(
                      'We ensure safe and timely delivery through our trusted logistics partners.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 9,
                        color: drsLightText,
                        height: 1.5,
                      ),
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: WebsiteBlueButton(
                        text: 'Continue',
                        onPressed: _continue,
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==================================================
  // DELIVERY OPTION CARD
  // ==================================================

  Widget _deliveryOption({
    required int index,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool selected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
          selectionError = null;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 11,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFE6F6F1)
              : const Color(0xFFF7F9FA),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected
                ? websiteTeal
                : const Color(0xFFE5E9ED),
            width: selected ? 1.2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Option icon.
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFFD2EEE5)
                    : Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                icon,
                size: 21,
                color: selected ? websiteTeal : drsNavy,
              ),
            ),

            const SizedBox(width: 11),

            // Option title and subtitle.
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? websiteTeal : drsNavy,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 9,
                      color: drsLightText,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Selection indicator.
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                color: selected
                    ? websiteTeal
                    : Colors.transparent,
                border: Border.all(
                  color: selected
                      ? websiteTeal
                      : const Color(0xFF8B9BAB),
                ),
                borderRadius: BorderRadius.circular(5),
              ),
              child: selected
                  ? const Icon(
                      Icons.check_rounded,
                      size: 14,
                      color: Colors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}