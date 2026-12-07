import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import '../screens/gst_verification_screen.dart';
import '../website/home_screen.dart';

class WhyAreYouHereScreen extends StatefulWidget {
  const WhyAreYouHereScreen({super.key});

  @override
  State<WhyAreYouHereScreen> createState() =>
      _WhyAreYouHereScreenState();
}

class _WhyAreYouHereScreenState
    extends State<WhyAreYouHereScreen> {
  int? selectedIndex;

  final List<Map<String, dynamic>> options = [
    {
      'title': 'Buy Equipment',
      'subtitle':
          'I want to buy medical equipment',
      'icon': Icons.shopping_cart_outlined,
    },
    {
      'title': 'Sell Equipment',
      'subtitle':
          'I want to sell medical equipment',
      'icon': Icons.sell_outlined,
    },
    {
      'title': 'Both Buy & Sell',
      'subtitle':
          'I want to buy and sell equipment',
      'icon': Icons.handshake_outlined,
    },
    {
      'title': 'Explore Marketplace',
      'subtitle':
          'I\'m here to explore and research',
      'icon': Icons.search,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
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
                'Why are you here?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Let us know your primary purpose for joining DrsKart',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 24),

              ...List.generate(
                options.length,
                (index) {
                  final selected =
                      selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex =
                            index;
                      });
                    },
                    child: Container(
                      height: 55,
                      margin:
                          const EdgeInsets.only(
                        bottom: 7,
                      ),
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      decoration:
                          BoxDecoration(
                        color:
                            const Color(
                                0xFFF8FAFC),
                        borderRadius:
                            BorderRadius
                                .circular(7),
                        border: Border.all(
                          color: selected
                              ? const Color(
                                  0xFFD4EBE5)
                              : const Color(
                                  0xFFE9EDF0),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            options[index]
                                ['icon'],
                            size: 18,
                            color: drsNavy,
                          ),

                          const SizedBox(
                            width: 9,
                          ),

                          Expanded(
                            child: Column(
                              mainAxisAlignment:
                                  MainAxisAlignment
                                      .center,
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  options[index]
                                      ['title'],
                                  style:
                                      const TextStyle(
                                    fontSize: 10,
                                    fontWeight:
                                        FontWeight
                                            .w600,
                                    color:
                                        drsNavy,
                                  ),
                                ),
                                const SizedBox(
                                    height: 2),
                                Text(
                                  options[index]
                                      ['subtitle'],
                                  style:
                                      const TextStyle(
                                    fontSize: 8,
                                    color:
                                        drsLightText,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Container(
                            width: 14,
                            height: 14,
                            decoration:
                                BoxDecoration(
                              shape:
                                  BoxShape.circle,
                              border:
                                  Border.all(
                                color: selected
                                    ? drsNavy
                                    : const Color(
                                        0xFFAEB9C3),
                                width: 1.5,
                              ),
                            ),
                            child: selected
                                ? Center(
                                    child:
                                        Container(
                                      width: 7,
                                      height: 7,
                                      decoration:
                                          const BoxDecoration(
                                        color:
                                            drsNavy,
                                        shape:
                                            BoxShape
                                                .circle,
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 22),

              // WHY ARE YOU HERE
              // -> GST VERIFICATION
              WebsiteBlueButton(
  text: 'Continue',
  onPressed: selectedIndex == null
      ? null
      : () {
          if (selectedIndex == 3) {
            // Explore Marketplace -> Home
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              ),
            );
          } else {
            // Buy / Sell / Both Buy & Sell -> GST Verification
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const GstVerificationScreen(),
              ),
            );
          }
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