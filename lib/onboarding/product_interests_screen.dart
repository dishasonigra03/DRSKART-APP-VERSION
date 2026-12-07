import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import 'preferred_brands_screen.dart';

class ProductInterestsScreen extends StatefulWidget {
  const ProductInterestsScreen({super.key});

  @override
  State<ProductInterestsScreen> createState() =>
      _ProductInterestsScreenState();
}

class _ProductInterestsScreenState
    extends State<ProductInterestsScreen> {
  final List<String> products = [
    'Imaging (MRI, CT, X-Ray)',
    'Patient Monitoring & Diagnostics',
    'Surgical Equipment',
    'Hospital Furniture',
    'Lab Equipment & Analyzers',
    'Emergency & Critical Care',
    'IT & Software Solutions',
    'Other Equipment',
  ];

  final Set<int> selectedProducts = {};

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

              const SizedBox(height: 0),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 16),

              const Text(
                'Product Interests',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Select the equipment categories you are interested in',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 22),

              ...List.generate(
                products.length,
                (index) {
                  final selected =
                      selectedProducts.contains(index);

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selected) {
                          selectedProducts.remove(index);
                        } else {
                          selectedProducts.add(index);
                        }
                      });
                    },
                    child: Container(
                      height: 44,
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
                            BorderRadius.circular(6),
                        border: Border.all(
                          color: selected
                              ? const Color(0xFFD0EBE5)
                              : const Color(0xFFE9EDF0),
                        ),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              products[index],
                              style: TextStyle(
                                fontSize: 10,
                                color: selected
                                    ? drsTeal
                                    : drsNavy,
                                fontWeight:
                                    FontWeight.w500,
                              ),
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

              const SizedBox(height: 8),

              const Text(
                'You can update these later',
                style: TextStyle(
                  fontSize: 9,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 18),

              WebsiteBlueButton(
  text: 'Continue',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const PreferredBrandsScreen(),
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