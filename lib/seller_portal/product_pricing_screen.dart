import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/api_client.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../services/equipment_service.dart';
import '../services/session_manager.dart';
import '../website/home_screen.dart';
import '../website/side_menu_screen.dart';
import '../website/website_widgets.dart';
import 'add_new_product_screen.dart';
import 'my_product_listings_screen.dart';

class ProductPricingScreen extends StatefulWidget {
  final ProductDraft product;
  final String image;

  const ProductPricingScreen({
    super.key,
    required this.product,
    this.image = '',
  });

  @override
  State<ProductPricingScreen> createState() => _ProductPricingScreenState();
}

class _ProductPricingScreenState extends State<ProductPricingScreen> {
  final TextEditingController _priceController = TextEditingController(text: '12500000');
  final TextEditingController _cityController = TextEditingController();
  String _selectedState = 'Maharashtra';

  bool _isSubmitting = false;

  // Comprehensive Indian States matching Web Application
  static const List<String> _states = [
    'Maharashtra',
    'Delhi',
    'Karnataka',
    'Tamil Nadu',
    'Gujarat',
    'Uttar Pradesh',
    'West Bengal',
    'Telangana',
    'Kerala',
    'Rajasthan',
    'Punjab',
    'Madhya Pradesh',
    'Haryana',
    'Bihar',
    'Andhra Pradesh',
    'Odisha',
    'Assam',
    'Jharkhand',
    'Chhattisgarh',
    'Uttarakhand',
    'Goa',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    if (widget.product.price > 0) {
      _priceController.text = widget.product.price.toInt().toString();
    }

    final user = SessionManager.currentUser;
    if (widget.product.city.isNotEmpty) {
      _cityController.text = widget.product.city;
    } else if (user?.location != null && user!.location!.isNotEmpty) {
      _cityController.text = user.location!;
    } else {
      _cityController.text = 'Mumbai';
    }

    if (widget.product.state.isNotEmpty && _states.contains(widget.product.state)) {
      _selectedState = widget.product.state;
    }
  }

  @override
  void dispose() {
    _priceController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // INDIAN CURRENCY FORMATTER
  // ---------------------------------------------------------------------------
  String _formatIndianCurrency(double val) {
    final intValue = val.toInt();
    final s = intValue.toString();
    if (s.length <= 3) return s;

    final lastThree = s.substring(s.length - 3);
    var remaining = s.substring(0, s.length - 3);
    final groups = <String>[];

    while (remaining.length > 2) {
      groups.insert(0, remaining.substring(remaining.length - 2));
      remaining = remaining.substring(0, remaining.length - 2);
    }
    if (remaining.isNotEmpty) {
      groups.insert(0, remaining);
    }
    return '${groups.join(',')},$lastThree';
  }

  double get _currentPrice {
    return double.tryParse(_priceController.text.replaceAll(',', '').trim()) ?? 0;
  }

  // ---------------------------------------------------------------------------
  // SUBMIT / PUBLISH LISTING TO DATABASE
  // ---------------------------------------------------------------------------
  Future<void> _submitListing() async {
    FocusScope.of(context).unfocus();

    final price = _currentPrice;
    if (price <= 0) {
      _showWarning('Please enter a valid equipment price in INR');
      return;
    }

    final city = _cityController.text.trim();
    if (city.isEmpty) {
      _showWarning('City is required by the marketplace');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      widget.product.price = price;
      widget.product.city = city;
      widget.product.state = _selectedState;

      // Call API to create equipment directly in PostgreSQL database
      final createdPost = await EquipmentService.createEquipment(
        title: widget.product.title.isNotEmpty
            ? widget.product.title
            : '${widget.product.brand} ${widget.product.model}',
        category: widget.product.category,
        brand: widget.product.brand,
        model: widget.product.model,
        condition: widget.product.condition,
        price: price,
        city: city,
        state: _selectedState,
        description: widget.product.description.isNotEmpty
            ? widget.product.description
            : '${widget.product.brand} ${widget.product.model} (${widget.product.category}) in ${widget.product.condition} condition.',
        manufacturingYear: widget.product.manufacturingYear,
        images: widget.product.pickedImages,
      );

      if (!mounted) return;

      setState(() => _isSubmitting = false);

      // Show success dialog
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: const EdgeInsets.all(24),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: const BoxDecoration(
                  color: Color(0xFFECFDF5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_circle, color: Color(0xFF059669), size: 36),
              ),
              const SizedBox(height: 16),
              const Text(
                'Equipment Listed Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${createdPost.title} is now active on Dr\'s Kart marketplace.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          ctx,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                          (route) => false,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFFCBD5E1)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Home', style: TextStyle(color: Color(0xFF334155))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          ctx,
                          MaterialPageRoute(builder: (_) => const MyProductListingsScreen()),
                          (route) => route.isFirst,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0D9488),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('My Listings', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        final msg = e is ApiException ? e.message : 'Error creating listing: $e';
        _showWarning(msg);
      }
    }
  }

  void _showWarning(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: const Color(0xFFE11D48),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: SafeArea(
          child: WebsiteHeader(
            onMenu: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SideMenuScreen()),
              );
            },
            onCart: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ShoppingCartScreen()),
              );
            },
            onNotification: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(selectedIndex: 2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar with Back Button, Title and "Save" Button
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF0F2B48)),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Price & Location',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F2B48),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: _isSubmitting ? null : _submitListing,
                    child: _isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Color(0xFF0D9488)),
                          )
                        : const Text(
                            'Save',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF0D9488),
                            ),
                          ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Step Indicator: Step 3 of 3
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D9488).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Step 3 of 3',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Pricing & Location',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F2B48),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // ─── 1. PRICING DETAILS ──────────────────────────────────────────
              const Text(
                'Pricing Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F2B48),
                ),
              ),

              const SizedBox(height: 12),

              _buildFieldLabel('Selling Price (₹) *'),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF0F172A)),
                  decoration: const InputDecoration(
                    prefixText: '₹ ',
                    prefixStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                    hintText: 'e.g. 12500000',
                    hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),

              const SizedBox(height: 12),

              // Price Preview Box
              _buildFieldLabel('Price Preview'),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDFA),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFCCFBF1)),
                ),
                child: Text(
                  '₹ ${_formatIndianCurrency(_currentPrice)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF0F766E),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ─── 2. LOCATION DETAILS ─────────────────────────────────────────
              const Text(
                'Location Details',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F2B48),
                ),
              ),

              const SizedBox(height: 12),

              // State Dropdown
              _buildFieldLabel('State *'),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedState,
                    icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF64748B)),
                    items: _states.map((s) {
                      return DropdownMenuItem<String>(
                        value: s,
                        child: Text(
                          s,
                          style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _selectedState = val);
                      }
                    },
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // City Input
              _buildFieldLabel('City *'),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  controller: _cityController,
                  style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                  decoration: const InputDecoration(
                    hintText: 'e.g. Mumbai, Pune, Bengaluru, Delhi',
                    hintStyle: TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ─── 3. LISTING SUMMARY PREVIEW ──────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.check_circle_outline, size: 16, color: Color(0xFF0D9488)),
                        const SizedBox(width: 6),
                        const Text(
                          'Listing Summary',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF0F2B48)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.product.title.isNotEmpty ? widget.product.title : 'Medical Equipment',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.product.category} • ${widget.product.brand} ${widget.product.model} • ${widget.product.condition}',
                      style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${widget.product.images.length} photos uploaded',
                      style: const TextStyle(fontSize: 11, color: Color(0xFF0D9488), fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Full-width Submit Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _isSubmitting ? null : _submitListing,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F2B48),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isSubmitting
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Text(
                          'Publish Equipment Listing',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFF334155),
        ),
      ),
    );
  }
}
