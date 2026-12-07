import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/auth_guard.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../screens/kyc_verification_screen.dart';
import '../services/kyc_service.dart';
import '../services/session_manager.dart';
import '../website/side_menu_screen.dart';
import '../website/website_widgets.dart';
import 'product_images_screen.dart';

class AddNewProductScreen extends StatefulWidget {
  const AddNewProductScreen({super.key});

  @override
  State<AddNewProductScreen> createState() => _AddNewProductScreenState();
}

class _AddNewProductScreenState extends State<AddNewProductScreen> {
  final _formKey = GlobalKey<FormState>();

  String _selectedCategory = 'MRI';
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _brandController = TextEditingController();
  final TextEditingController _modelController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _selectedCondition = 'Used';

  // 12 Exact Categories supported by Web & PostgreSQL Backend
  static const List<String> _categories = [
    'MRI',
    'X-Ray',
    'Cathlab',
    'ECG',
    'Ultrasound',
    'Ventilator',
    'CT Scan',
    'Patient Monitor',
    'Defibrillator',
    'Laboratory Equipment',
    'Surgical Equipment',
    'Other',
  ];

  // 4 Conditions supported by Web & PostgreSQL Backend
  static const List<String> _conditions = [
    'New',
    'Used',
    'Refurbished',
    'Spare',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _validateSellerAccess());
  }

  Future<void> _validateSellerAccess() async {
    if (!SessionManager.isLoggedIn) {
      if (mounted) {
        Navigator.pop(context);
        AuthGuard.showPrompt(
          context,
          title: 'Sign In to Sell Equipment',
          message: 'Please sign in or register to list medical equipment.',
        );
      }
      return;
    }

    if (!SessionManager.isSeller) {
      try {
        final kyc = await KycService.getKycStatus();
        if (kyc.status == 'Approved') {
          final user = SessionManager.currentUser;
          if (user != null) {
            await SessionManager.updateUser(user.copyWith(role: 'seller'));
          }
          return;
        }
      } catch (_) {}

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const KycVerificationScreen()),
        );
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _onNext() {
    FocusScope.of(context).unfocus();

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {},
      title: 'Sign In to Sell',
      message: 'Please sign in or create an account to list medical equipment.',
    )) {
      return;
    }

    final title = _titleController.text.trim();
    if (title.length < 5) {
      _showWarning('Product title must be at least 5 characters');
      return;
    }

    if (_brandController.text.trim().isEmpty) {
      _showWarning('Please enter the equipment brand');
      return;
    }

    if (_modelController.text.trim().isEmpty) {
      _showWarning('Please enter the model number');
      return;
    }

    int? mfgYear;
    if (_yearController.text.trim().isNotEmpty) {
      final y = int.tryParse(_yearController.text.trim());
      if (y == null || y < 1980 || y > DateTime.now().year) {
        _showWarning('Please enter a valid manufacturing year');
        return;
      }
      mfgYear = y;
    }

    final user = SessionManager.currentUser;
    final draft = ProductDraft(
      category: _selectedCategory,
      title: title,
      brand: _brandController.text.trim(),
      model: _modelController.text.trim(),
      manufacturingYear: mfgYear,
      condition: _selectedCondition,
      description: _descriptionController.text.trim(),
      city: (user?.location != null && user!.location!.isNotEmpty)
          ? user.location!
          : 'Mumbai',
      state: 'Maharashtra',
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductImagesScreen(product: draft),
      ),
    );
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Sub-bar with Back Button & Title
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF0F2B48)),
                      onPressed: () => Navigator.pop(context),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Add New Product',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F2B48),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                // Step Indicator: Step 1 of 3
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0D9488).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Step 1 of 3',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0D9488),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Basic Information',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F2B48),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // 1. Category
                _buildFieldLabel('Category *'),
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
                      value: _selectedCategory,
                      icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF64748B)),
                      items: _categories.map((c) {
                        return DropdownMenuItem<String>(
                          value: c,
                          child: Text(
                            c,
                            style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _selectedCategory = val);
                        }
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 14),

                // 2. Product Name / Title
                _buildFieldLabel('Product Name / Title *'),
                _buildTextInput(
                  controller: _titleController,
                  hintText: 'e.g. Siemens MAGNETOM Skyra 3T MRI Machine',
                ),

                const SizedBox(height: 14),

                // 3. Brand
                _buildFieldLabel('Brand *'),
                _buildTextInput(
                  controller: _brandController,
                  hintText: 'e.g. Siemens, GE Healthcare, Philips, Mindray',
                ),

                const SizedBox(height: 14),

                // 4. Model
                _buildFieldLabel('Model *'),
                _buildTextInput(
                  controller: _modelController,
                  hintText: 'e.g. MAGNETOM Skyra, Optima MR360',
                ),

                const SizedBox(height: 14),

                // 5. Manufacturing Year (Optional)
                _buildFieldLabel('Manufacturing Year (Optional)'),
                _buildTextInput(
                  controller: _yearController,
                  hintText: 'e.g. 2019',
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 16),

                // 6. Condition (Radio Buttons)
                _buildFieldLabel('Condition *'),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  children: _conditions.map((cond) {
                    final isSelected = _selectedCondition == cond;
                    return InkWell(
                      onTap: () {
                        setState(() => _selectedCondition = cond);
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF0D9488)
                                    : const Color(0xFF94A3B8),
                                width: 2,
                              ),
                            ),
                            child: isSelected
                                ? Center(
                                    child: Container(
                                      width: 10,
                                      height: 10,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xFF0D9488),
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            cond,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xFF0F172A),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 16),

                // 7. Description (Optional)
                _buildFieldLabel('Description (Optional)'),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: TextField(
                    controller: _descriptionController,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
                    decoration: const InputDecoration(
                      hintText: 'Include technical specs, working condition, accessories, probes, or service history...',
                      hintStyle: TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Full-width Next Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F2B48),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Next: Upload Images',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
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

  Widget _buildTextInput({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 13, color: Color(0xFF0F172A)),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(fontSize: 13, color: Color(0xFF94A3B8)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        ),
      ),
    );
  }
}

class ProductDocument {
  final String name;
  final String type;
  final String size;

  ProductDocument({
    required this.name,
    this.type = 'PDF',
    this.size = '1.0 MB',
  });
}

class ProductDraft {
  String category;
  String title;
  String brand;
  String model;
  int? manufacturingYear;
  String condition;
  String description;
  final List<String> images;
  final List<XFile> pickedImages;
  double price;
  String city;
  String state;
  String _subCategory;

  ProductDraft({
    this.category = 'MRI',
    String? title,
    String? productName,
    String? subCategory,
    this.brand = '',
    this.model = '',
    this.manufacturingYear,
    this.condition = 'Used',
    this.description = '',
    List<String>? images,
    List<XFile>? pickedImages,
    this.price = 0,
    this.city = 'Mumbai',
    this.state = 'Maharashtra',
  })  : title = title ?? productName ?? '',
        _subCategory = subCategory ?? '',
        images = images ?? [],
        pickedImages = pickedImages ?? [];

  // Compatibility helpers
  String get productName => title;
  set productName(String val) => title = val;
  String get subCategory => _subCategory;
  set subCategory(String val) => _subCategory = val;
  double get discount => 0;
  set discount(double val) {}
  bool get gstApplicable => false;
  set gstApplicable(bool val) {}
  double get gstRate => 0;
  set gstRate(double val) {}
  List<String> get paymentOptions => const [];
  set paymentOptions(List<String> val) {}
  List<ProductDocument> get documents => const [];
  double get finalPrice => price;
}
