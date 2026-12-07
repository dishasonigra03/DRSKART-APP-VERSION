import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import 'business_category_screen.dart';

class PreferredBrandsScreen extends StatefulWidget {
  const PreferredBrandsScreen({super.key});

  @override
  State<PreferredBrandsScreen> createState() =>
      _PreferredBrandsScreenState();
}

class _PreferredBrandsScreenState
    extends State<PreferredBrandsScreen> {
  final TextEditingController searchController =
      TextEditingController();

  final List<Map<String, dynamic>> brands = [
    {
      'name': 'GE Healthcare',
      'subName': 'Siemens Healthineers',
      'selected': false,
    },
    {
      'name': 'Philips',
      'subName': 'Canon Medical',
      'selected': false,
    },
    {
      'name': 'mindray',
      'subName': 'Dräger',
      'selected': false,
    },
    {
      'name': 'BPL',
      'subName': 'HITACHI',
      'selected': false,
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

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

              // Back button
              const DrsKartBackButton(),

              const SizedBox(height: 0),

              // Logo
              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 16),

              // Title
              const Text(
                'Preferred Brands',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              // Subtitle
              const Text(
                'Choose the brands you prefer to work with',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 22),

              // Search field
              Container(
                height: 45,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: drsBorder,
                  ),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: TextField(
                  controller: searchController,

                  // Search functionality
                  onChanged: (value) {
                    setState(() {});
                  },

                  style: const TextStyle(
                    fontSize: 11,
                    color: drsNavy,
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Search brand name',
                    hintStyle: TextStyle(
                      fontSize: 11,
                      color: drsLightText,
                    ),
                    border: InputBorder.none,
                    contentPadding:
                        EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 14,
                    ),
                    suffixIcon: Icon(
                      Icons.search,
                      size: 18,
                      color: drsNavy,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Popular Brands',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // Brands
              ...brands
                  .where(
                    (brand) =>
                        brand['name']
                            .toString()
                            .toLowerCase()
                            .contains(
                              searchController.text
                                  .toLowerCase(),
                            ) ||
                        brand['subName']
                            .toString()
                            .toLowerCase()
                            .contains(
                              searchController.text
                                  .toLowerCase(),
                            ),
                  )
                  .map(
                    (brand) => _brandItem(
                      name: brand['name'],
                      subName: brand['subName'],
                      selected: brand['selected'],
                    ),
                  ),

              const SizedBox(height: 14),

              // View More
              const Text(
                'View More ▼',
                style: TextStyle(
                  fontSize: 10,
                  color: drsTeal,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 25),

              // Continue
             WebsiteBlueButton(
  text: 'Continue',
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const BusinessCategoryScreen(),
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

  Widget _brandItem({
    required String name,
    required String subName,
    required bool selected,
  }) {
    return GestureDetector(
      // Select / Unselect functionality
      onTap: () {
        setState(() {
          final brand = brands.firstWhere(
            (brand) => brand['name'] == name,
          );

          brand['selected'] =
              !(brand['selected'] as bool);
        });
      },

      child: Container(
        height: 48,
        margin: const EdgeInsets.only(bottom: 7),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFE5F5F1)
              : const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: selected
                ? const Color(0xFFD3ECE5)
                : const Color(0xFFF0F2F4),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: TextStyle(
                  fontSize: 11,
                  color: selected
                      ? drsTeal
                      : drsNavy,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            Expanded(
              child: Text(
                subName,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 9,
                  color: drsLightText,
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Selection checkbox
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
                      : const Color(0xFFAEB9C3),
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
  }
}