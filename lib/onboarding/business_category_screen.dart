import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import 'why_are_you_here_screen.dart';


class BusinessCategoryScreen extends StatefulWidget {
  const BusinessCategoryScreen({super.key});

  @override
  State<BusinessCategoryScreen> createState() =>
      _BusinessCategoryScreenState();
}

class _BusinessCategoryScreenState
    extends State<BusinessCategoryScreen> {
  int? selectedIndex;

  final List<Map<String, String>> categories = [
    {
      'title': 'Hospital',
      'subtitle': 'Multi-specialty or general hospital',
    },
    {
      'title': 'Clinic',
      'subtitle': 'Small or private clinic',
    },
    {
      'title': 'Diagnostic Center',
      'subtitle': 'Imaging or pathology center',
    },
    {
      'title': 'Reseller / Distributor',
      'subtitle': 'Medical equipment reseller',
    },
    {
      'title': 'Dealer',
      'subtitle': 'Authorized equipment dealer',
    },
    {
      'title': 'Manufacturer',
      'subtitle': 'Medical equipment manufacturer',
    },
    {
      'title': 'Other',
      'subtitle': 'Other business type',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: 18),

              const DrsKartBackButton(),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 16),

              const Text(
                'Business Category',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Select the category that best describes your business',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 22),

              ...List.generate(
                categories.length,
                (index) {
                  final selected =
                      selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      height: 48,
                      margin: const EdgeInsets.only(
                        bottom: 7,
                      ),
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFE5F5F1)
                            : const Color(0xFFF8FAFC),
                        borderRadius:
                            BorderRadius.circular(7),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFFD1EBE5)
                              : const Color(0xFFE9EDF0),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment.center,
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  categories[index]
                                      ['title']!,
                                  style:
                                      const TextStyle(
                                    fontSize: 10,
                                    fontWeight:
                                        FontWeight.w600,
                                    color: drsNavy,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  categories[index]
                                      ['subtitle']!,
                                  style:
                                      const TextStyle(
                                    fontSize: 8,
                                    color: drsLightText,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: selected
                                  ? drsNavy
                                  : Colors.transparent,
                              border: Border.all(
                                color: selected
                                    ? drsNavy
                                    : const Color(
                                        0xFFAEB9C3,
                                      ),
                              ),
                              borderRadius:
                                  BorderRadius.circular(2),
                            ),
                            child: selected
                                ? const Icon(
                                    Icons.check,
                                    size: 11,
                                    color: Colors.white,
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              WebsiteBlueButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const WhyAreYouHereScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}