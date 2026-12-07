import 'package:flutter/material.dart';
import '../website/search_results_screen.dart';

/// Top 15 Medical Equipment Brands with exact official brand logo assets
class BrandItem {
  final String name;
  final String whiteAssetPath;
  final String colorAssetPath;

  const BrandItem({
    required this.name,
    required this.whiteAssetPath,
    required this.colorAssetPath,
  });
}

class BrandMarqueeTicker extends StatefulWidget {
  final double height;
  final Color backgroundColor;

  const BrandMarqueeTicker({
    super.key,
    this.height = 50,
    this.backgroundColor = const Color(0xFF14B8A6), // Vibrant medical teal
  });

  @override
  State<BrandMarqueeTicker> createState() => _BrandMarqueeTickerState();
}

class _BrandMarqueeTickerState extends State<BrandMarqueeTicker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // ─── 15 TOP MEDICAL EQUIPMENT BRANDS (Exact Official Logos, Mindray Compulsory) ──
  static const List<BrandItem> _brands = [
    BrandItem(
      name: 'Mindray',
      whiteAssetPath: 'assets/images/brands/mindray_white.png',
      colorAssetPath: 'assets/images/brands/mindray.png',
    ),
    BrandItem(
      name: 'Siemens Healthineers',
      whiteAssetPath: 'assets/images/brands/siemens_white.png',
      colorAssetPath: 'assets/images/brands/siemens.png',
    ),
    BrandItem(
      name: 'GE HealthCare',
      whiteAssetPath: 'assets/images/brands/ge_healthcare_white.png',
      colorAssetPath: 'assets/images/brands/ge_healthcare.png',
    ),
    BrandItem(
      name: 'Philips',
      whiteAssetPath: 'assets/images/brands/philips_white.png',
      colorAssetPath: 'assets/images/brands/philips.png',
    ),
    BrandItem(
      name: 'Medtronic',
      whiteAssetPath: 'assets/images/brands/medtronic_white.png',
      colorAssetPath: 'assets/images/brands/medtronic.png',
    ),
    BrandItem(
      name: 'Stryker',
      whiteAssetPath: 'assets/images/brands/stryker_white.png',
      colorAssetPath: 'assets/images/brands/stryker.png',
    ),
    BrandItem(
      name: 'Dräger',
      whiteAssetPath: 'assets/images/brands/draeger_white.png',
      colorAssetPath: 'assets/images/brands/draeger.png',
    ),
    BrandItem(
      name: 'Olympus',
      whiteAssetPath: 'assets/images/brands/olympus_white.png',
      colorAssetPath: 'assets/images/brands/olympus.png',
    ),
    BrandItem(
      name: 'Abbott',
      whiteAssetPath: 'assets/images/brands/abbott_white.png',
      colorAssetPath: 'assets/images/brands/abbott.png',
    ),
    BrandItem(
      name: 'Canon Medical',
      whiteAssetPath: 'assets/images/brands/canon_white.png',
      colorAssetPath: 'assets/images/brands/canon.png',
    ),
    BrandItem(
      name: 'Johnson & Johnson',
      whiteAssetPath: 'assets/images/brands/jnj_white.png',
      colorAssetPath: 'assets/images/brands/jnj.png',
    ),
    BrandItem(
      name: 'Boston Scientific',
      whiteAssetPath: 'assets/images/brands/boston_scientific_white.png',
      colorAssetPath: 'assets/images/brands/boston_scientific.png',
    ),
    BrandItem(
      name: 'B. Braun',
      whiteAssetPath: 'assets/images/brands/b_braun_white.png',
      colorAssetPath: 'assets/images/brands/b_braun.png',
    ),
    BrandItem(
      name: 'Shimadzu',
      whiteAssetPath: 'assets/images/brands/shimadzu_white.png',
      colorAssetPath: 'assets/images/brands/shimadzu.png',
    ),
    BrandItem(
      name: 'BD',
      whiteAssetPath: 'assets/images/brands/bd_white.png',
      colorAssetPath: 'assets/images/brands/bd.png',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 36),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onBrandTap(BrandItem brand) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SearchResultsScreen(
          searchQuery: brand.name,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _controller.stop(),
      onExit: (_) => _controller.repeat(),
      child: Container(
        width: double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          gradient: LinearGradient(
            colors: [
              widget.backgroundColor,
              const Color(0xFF0D9488),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Continuous smooth marquee animation
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return _MarqueeConveyor(
                    progress: _controller.value,
                    brands: _brands,
                    height: widget.height,
                    onBrandTap: _onBrandTap,
                  );
                },
              ),

              // Left edge gradient fade
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 28,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          widget.backgroundColor.withValues(alpha: 0.85),
                          widget.backgroundColor.withValues(alpha: 0.0),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
              ),

              // Right edge gradient fade
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: 28,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          const Color(0xFF0D9488).withValues(alpha: 0.0),
                          const Color(0xFF0D9488).withValues(alpha: 0.85),
                        ],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================================================
// CONTINUOUS MARQUEE CONVEYOR (OVERFLOW-PROOF WITH OVERFLOWBOX)
// =============================================================================

class _MarqueeConveyor extends StatelessWidget {
  final double progress;
  final List<BrandItem> brands;
  final double height;
  final void Function(BrandItem) onBrandTap;

  const _MarqueeConveyor({
    required this.progress,
    required this.brands,
    required this.height,
    required this.onBrandTap,
  });

  @override
  Widget build(BuildContext context) {
    const double itemWidth = 190.0;
    final double totalLoopWidth = brands.length * itemWidth;
    final double currentOffset = progress * totalLoopWidth;

    return OverflowBox(
      minWidth: 0.0,
      maxWidth: double.infinity,
      minHeight: 0.0,
      maxHeight: height,
      alignment: Alignment.centerLeft,
      child: Transform.translate(
        offset: Offset(-currentOffset, 0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 3 full sets guarantee seamless continuous motion on any screen
            ...brands.map((b) => _buildItem(context, b, itemWidth)),
            ...brands.map((b) => _buildItem(context, b, itemWidth)),
            ...brands.map((b) => _buildItem(context, b, itemWidth)),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, BrandItem brand, double width) {
    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onBrandTap(brand),
          splashColor: Colors.white.withValues(alpha: 0.2),
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Center(
            child: Container(
              height: 28,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Image.asset(
                brand.whiteAssetPath,
                fit: BoxFit.contain,
                filterQuality: FilterQuality.high,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    brand.colorAssetPath,
                    fit: BoxFit.contain,
                    color: Colors.white,
                    errorBuilder: (ctx, err, st) {
                      return Text(
                        brand.name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
