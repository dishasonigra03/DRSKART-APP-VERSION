import 'package:flutter/material.dart';
import '../models/equipment_model.dart';
import '../product_catalogue/product_details_screen.dart';
import '../website/search_results_screen.dart';

class BrandDetailMeta {
  final String name;
  final String colorAssetPath;
  final String specialty;
  final String origin;
  final List<String> matchKeywords;

  const BrandDetailMeta({
    required this.name,
    required this.colorAssetPath,
    required this.specialty,
    required this.origin,
    required this.matchKeywords,
  });
}

/// Detailed expandable brand directory for the 15 top medical equipment brands.
class DetailedBrandsSection extends StatefulWidget {
  final List<EquipmentModel> allEquipment;
  final String Function(String category) fallbackAssetResolver;

  const DetailedBrandsSection({
    super.key,
    required this.allEquipment,
    required this.fallbackAssetResolver,
  });

  @override
  State<DetailedBrandsSection> createState() => _DetailedBrandsSectionState();
}

class _DetailedBrandsSectionState extends State<DetailedBrandsSection> {
  String? _expandedBrand;
  bool _showAllBrands = false;

  static const List<BrandDetailMeta> _brands = [
    BrandDetailMeta(
      name: 'Mindray',
      colorAssetPath: 'assets/images/brands/mindray.png',
      specialty: 'Patient Monitoring, Ultrasound & Anesthesia Systems',
      origin: 'Global MedTech Leader',
      matchKeywords: ['mindray'],
    ),
    BrandDetailMeta(
      name: 'Siemens Healthineers',
      colorAssetPath: 'assets/images/brands/siemens.png',
      specialty: 'MRI, CT Scanners, Cathlab & Diagnostic Imaging',
      origin: 'Germany',
      matchKeywords: ['siemens'],
    ),
    BrandDetailMeta(
      name: 'GE HealthCare',
      colorAssetPath: 'assets/images/brands/ge_healthcare.png',
      specialty: 'MRI, Ultrasound, X-Ray & Maternal-Infant Care',
      origin: 'USA',
      matchKeywords: ['ge healthcare', 'ge ', 'general electric'],
    ),
    BrandDetailMeta(
      name: 'Philips',
      colorAssetPath: 'assets/images/brands/philips.png',
      specialty: 'Cathlab, MRI, Ultrasound & Critical Care Monitors',
      origin: 'Netherlands',
      matchKeywords: ['philips'],
    ),
    BrandDetailMeta(
      name: 'Medtronic',
      colorAssetPath: 'assets/images/brands/medtronic.png',
      specialty: 'Surgical Navigation, Ventilators & Cardiac Devices',
      origin: 'Ireland / USA',
      matchKeywords: ['medtronic'],
    ),
    BrandDetailMeta(
      name: 'Stryker',
      colorAssetPath: 'assets/images/brands/stryker.png',
      specialty: 'Orthopedic Power Tools, OT Tables & Endoscopy',
      origin: 'USA',
      matchKeywords: ['stryker'],
    ),
    BrandDetailMeta(
      name: 'Dräger',
      colorAssetPath: 'assets/images/brands/draeger.png',
      specialty: 'Anesthesia Workstations, ICU Ventilators & Incubators',
      origin: 'Germany',
      matchKeywords: ['drager', 'dräger'],
    ),
    BrandDetailMeta(
      name: 'Olympus',
      colorAssetPath: 'assets/images/brands/olympus.png',
      specialty: 'GI Endoscopy, Laparoscopy & Surgical Imaging',
      origin: 'Japan',
      matchKeywords: ['olympus'],
    ),
    BrandDetailMeta(
      name: 'Abbott',
      colorAssetPath: 'assets/images/brands/abbott.png',
      specialty: 'Point-of-Care Diagnostics & Cardiovascular Systems',
      origin: 'USA',
      matchKeywords: ['abbott'],
    ),
    BrandDetailMeta(
      name: 'Canon Medical',
      colorAssetPath: 'assets/images/brands/canon.png',
      specialty: 'Aquilion CT, Vantage MRI & Aplio Ultrasound',
      origin: 'Japan',
      matchKeywords: ['canon', 'toshiba'],
    ),
    BrandDetailMeta(
      name: 'Johnson & Johnson',
      colorAssetPath: 'assets/images/brands/jnj.png',
      specialty: 'Ethicon Surgical, Biosense & MedTech Solutions',
      origin: 'USA',
      matchKeywords: ['johnson', 'j&j', 'ethicon'],
    ),
    BrandDetailMeta(
      name: 'Boston Scientific',
      colorAssetPath: 'assets/images/brands/boston_scientific.png',
      specialty: 'Interventional Cardiology, Endoscopy & Urology',
      origin: 'USA',
      matchKeywords: ['boston scientific'],
    ),
    BrandDetailMeta(
      name: 'B. Braun',
      colorAssetPath: 'assets/images/brands/b_braun.png',
      specialty: 'Infusion Pumps, Dialysis & Aesculap Surgical Instruments',
      origin: 'Germany',
      matchKeywords: ['braun', 'b. braun', 'aesculap'],
    ),
    BrandDetailMeta(
      name: 'Shimadzu',
      colorAssetPath: 'assets/images/brands/shimadzu.png',
      specialty: 'Digital X-Ray, Fluoroscopy & Angiography Systems',
      origin: 'Japan',
      matchKeywords: ['shimadzu'],
    ),
    BrandDetailMeta(
      name: 'BD',
      colorAssetPath: 'assets/images/brands/bd.png',
      specialty: 'Flow Cytometry, Infusion & Clinical Lab Automation',
      origin: 'USA',
      matchKeywords: ['bd', 'becton'],
    ),
  ];

  List<EquipmentModel> _matchingEquipmentFor(BrandDetailMeta brand) {
    return widget.allEquipment.where((eq) {
      final haystack = '${eq.brand} ${eq.title} ${eq.model}'.toLowerCase();
      return brand.matchKeywords.any((kw) => haystack.contains(kw));
    }).toList();
  }

  void _openBrandSearch(String brandName) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchResultsScreen(searchQuery: brandName),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleBrands = _showAllBrands ? _brands : _brands.take(6).toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Explore Top Brands',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F2B48),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Tap any brand to view specialties & available listings',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => setState(() => _showAllBrands = !_showAllBrands),
                child: Text(
                  _showAllBrands ? 'Show Less' : 'All 15 Brands',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0D9488),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...visibleBrands.map((brand) {
            final matches = _matchingEquipmentFor(brand);
            final isExpanded = _expandedBrand == brand.name;

            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isExpanded
                      ? const Color(0xFF0D9488).withValues(alpha: 0.45)
                      : const Color(0xFFE2E8F0),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      setState(() {
                        _expandedBrand = isExpanded ? null : brand.name;
                      });
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Container(
                            width: 56,
                            height: 44,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF8FAFC),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: Image.asset(
                              brand.colorAssetPath,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => Center(
                                child: Text(
                                  brand.name.substring(0, 2).toUpperCase(),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF0F2B48),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Flexible(
                                      child: Text(
                                        brand.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF0F172A),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0FDFA),
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(
                                          color: const Color(0xFF99F6E4),
                                        ),
                                      ),
                                      child: Text(
                                        '${matches.length} listed',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF0D9488),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  brand.specialty,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Color(0xFF64748B),
                                    height: 1.25,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up_rounded
                                : Icons.keyboard_arrow_down_rounded,
                            color: const Color(0xFF64748B),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (isExpanded)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(height: 1, color: Color(0xFFE2E8F0)),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Origin: ${brand.origin}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF475569),
                                ),
                              ),
                              InkWell(
                                onTap: () => _openBrandSearch(brand.name),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      'View All',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0D9488),
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      size: 10,
                                      color: Color(0xFF0D9488),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          if (matches.isEmpty)
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0xFFE2E8F0),
                                ),
                              ),
                              child: Row(
                                children: [
                                  const Expanded(
                                    child: Text(
                                      'No active listings cached right now. Search full catalog for availability.',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF64748B),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  TextButton(
                                    onPressed: () => _openBrandSearch(brand.name),
                                    child: const Text(
                                      'Search',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF0D9488),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            SizedBox(
                              height: 112,
                              child: ListView.separated(
                                scrollDirection: Axis.horizontal,
                                itemCount: matches.take(5).length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(width: 10),
                                itemBuilder: (context, idx) {
                                  final eq = matches[idx];
                                  final img = eq.images.isNotEmpty
                                      ? eq.images.first.resolvedUrl
                                      : '';
                                  final fallback =
                                      widget.fallbackAssetResolver(eq.category);
                                  final loc = [eq.city, eq.state]
                                      .where((s) => s != null && s.isNotEmpty)
                                      .join(', ');

                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ProductDetailsScreen(
                                            equipmentId: eq.id,
                                            productName: eq.title,
                                            category: eq.category,
                                            location:
                                                loc.isNotEmpty ? loc : 'India',
                                            price: eq.formattedPrice,
                                            image: img.isNotEmpty ? img : fallback,
                                            shortName: eq.brand.isNotEmpty
                                                ? '${eq.brand} ${eq.model}'
                                                : eq.title,
                                          ),
                                        ),
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(10),
                                    child: Container(
                                      width: 215,
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF8FAFC),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                          color: const Color(0xFFE2E8F0),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: SizedBox(
                                              width: 66,
                                              height: 66,
                                              child: img.isNotEmpty
                                                  ? Image.network(
                                                      img,
                                                      fit: BoxFit.cover,
                                                      errorBuilder: (_, _, _) =>
                                                          Image.asset(
                                                        fallback,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    )
                                                  : Image.asset(
                                                      fallback,
                                                      fit: BoxFit.cover,
                                                    ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  eq.title,
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: Color(0xFF0F172A),
                                                  ),
                                                ),
                                                const SizedBox(height: 4),
                                                Text(
                                                  eq.formattedPrice,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                    fontWeight: FontWeight.w800,
                                                    color: Color(0xFF0D9488),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

/// Value-proposition section explaining why hospitals & dealers choose Dr's Kart.
class WhyChooseDrsKartSection extends StatelessWidget {
  const WhyChooseDrsKartSection({super.key});

  static const List<Map<String, dynamic>> _highlights = [
    {
      'icon': Icons.verified_user_rounded,
      'title': 'KYC-Verified Sellers',
      'subtitle': 'Every hospital, dealer & OEM partner undergoes strict KYC verification.',
      'color': Color(0xFF0D9488),
      'bg': Color(0xFFF0FDFA),
    },
    {
      'icon': Icons.biotech_rounded,
      'title': 'Biomedical Inspection',
      'subtitle': 'Detailed technical specs, manufacturing year & condition transparency.',
      'color': Color(0xFF2563EB),
      'bg': Color(0xFFEFF6FF),
    },
    {
      'icon': Icons.local_shipping_rounded,
      'title': 'Pan-India Logistics',
      'subtitle': 'End-to-end rigging, de-installation & clinical delivery support.',
      'color': Color(0xFF7C3AED),
      'bg': Color(0xFFF5F3FF),
    },
    {
      'icon': Icons.support_agent_rounded,
      'title': 'Dedicated Deal Desk',
      'subtitle': 'Direct buyer-seller negotiation with guided RFQ & support.',
      'color': Color(0xFFD97706),
      'bg': Color(0xFFFFFBEB),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Why Choose Dr's Kart",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F2B48),
            ),
          ),
          const SizedBox(height: 2),
          const Text(
            'Built for hospitals, diagnostic centers & medical equipment dealers',
            style: TextStyle(fontSize: 11.5, color: Color(0xFF64748B)),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _highlights.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final item = _highlights[index];
              final color = item['color'] as Color;
              final bg = item['bg'] as Color;

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.025),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        size: 18,
                        color: color,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title'] as String,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Expanded(
                      child: Text(
                        item['subtitle'] as String,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: Color(0xFF64748B),
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
