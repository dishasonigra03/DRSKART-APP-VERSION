import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../services/inquiry_service.dart';
import '../services/session_manager.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class RequestQuotationScreen extends StatefulWidget {
  final dynamic equipmentId;
  final String productName;
  final String price;
  final String image;

  const RequestQuotationScreen({
    super.key,
    this.equipmentId = 1,
    this.productName = 'Siemens MAGNETOM Skyra 3T MRI',
    this.price = '₹ 1,25,00,000',
    this.image = 'assets/images/mri_machine.png',
  });

  @override
  State<RequestQuotationScreen> createState() =>
      _RequestQuotationScreenState();
}

class _RequestQuotationScreenState
    extends State<RequestQuotationScreen> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;
  late final TextEditingController hospitalController;
  late final TextEditingController requirementsController;

  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final user = SessionManager.currentUser;
    nameController = TextEditingController(text: user?.displayName ?? '');
    emailController = TextEditingController(text: user?.email ?? '');
    phoneController = TextEditingController(text: user?.phone ?? '');
    hospitalController = TextEditingController(text: user?.companyName ?? '');
    requirementsController = TextEditingController(
      text: 'Looking for quotation and availability details for ${widget.productName}.',
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    hospitalController.dispose();
    requirementsController.dispose();
    super.dispose();
  }

  // ================================================================
  // HEADER NAVIGATION
  // ================================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ================================================================
  // SUBMIT QUOTATION
  // ================================================================

  Future<void> _submitRequest() async {
    if (nameController.text.trim().isEmpty) {
      _showMessage('Please enter your name.');
      return;
    }

    if (emailController.text.trim().isEmpty) {
      _showMessage('Please enter your email address.');
      return;
    }

    if (phoneController.text.trim().isEmpty) {
      _showMessage('Please enter your phone number.');
      return;
    }

    if (hospitalController.text.trim().isEmpty) {
      _showMessage('Please enter your company / hospital name.');
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      await InquiryService.createInquiry(
        equipmentPostId: widget.equipmentId ?? 1,
        message: 'RFQ from ${hospitalController.text.trim()}: ${requirementsController.text.trim()}',
      );

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: const Text(
              'Request Submitted',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),
            content: const Text(
              'Your quotation request has been submitted successfully. '
              'The seller will contact you shortly.',
              style: TextStyle(
                fontSize: 10,
                height: 1.4,
                color: websiteTextGrey,
              ),
            ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                nameController.clear();
                emailController.clear();
                phoneController.clear();
                hospitalController.clear();
                requirementsController.clear();
              },
              child: const Text(
                'Done',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: websiteTeal,
                ),
              ),
            ),
          ],
        );
      },
    );
    } catch (e) {
      if (mounted) {
        _showMessage('Failed to submit quotation request: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }
  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 10,
          ),
        ),
        backgroundColor: websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ================================================================
  // FIELD
  // ================================================================

  Widget _field({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: websiteNavy,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(
            fontSize: 10,
            color: websiteNavy,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              fontSize: 10,
              color: websiteTextGrey,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 9,
            ),
            filled: true,
            fillColor: websiteTextGrey.withValues(alpha: 0.08),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: websiteTextGrey.withValues(alpha: 0.35),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(
                color: websiteTextGrey.withValues(alpha: 0.35),
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(6),
              ),
              borderSide: BorderSide(
                color: websiteTeal,
              ),
            ),
          ),
        ),
      ],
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
            // ========================================================
            // SHARED WEBSITE HEADER
            // ========================================================

            WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            // ========================================================
            // CONTENT
            // ========================================================

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  12,
                  10,
                  12,
                  20,
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // ==================================================
                    // REQUEST QUOTATION HEADING
                    // ==================================================

                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            size: 16,
                            color: websiteNavy,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Request Quotation',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: websiteNavy,
                          ),
                        ),
                      ],
                      ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // PRODUCT CARD
                    // ==================================================

                    _productCard(),

                    const SizedBox(height: 12),

                    // ==================================================
                    // DESCRIPTION
                    // ==================================================

                    const Text(
                      'Fill the form below to get best price from seller',
                      style: TextStyle(
                        fontSize: 9,
                        color: websiteTextGrey,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // FULL NAME
                    // ==================================================

                    _field(
                      label: 'Full Name',
                      controller: nameController,
                    ),

                    const SizedBox(height: 9),

                    // ==================================================
                    // EMAIL
                    // ==================================================

                    _field(
                      label: 'Email Address',
                      controller: emailController,
                    ),

                    const SizedBox(height: 9),

                    // ==================================================
                    // PHONE
                    // ==================================================

                    _field(
                      label: 'Phone Number',
                      controller: phoneController,
                    ),

                    const SizedBox(height: 9),

                    // ==================================================
                    // HOSPITAL
                    // ==================================================

                    _field(
                      label: 'Company / Hospital Name',
                      controller: hospitalController,
                    ),

                    const SizedBox(height: 9),

                    // ==================================================
                    // REQUIREMENTS
                    // ==================================================

                    _field(
                      label: 'Requirements (Optional)',
                      controller: requirementsController,
                      maxLines: 3,
                    ),

                    const SizedBox(height: 9),

                    // ==================================================
                    // PREFERRED BUDGET
                    // ==================================================

                    const Text(
                      'Preferred Budget (Optional)',
                      style: TextStyle(
                        fontSize: 9,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color:
                            websiteTextGrey.withValues(alpha: 0.08),
                        borderRadius:
                            BorderRadius.circular(6),
                        border: Border.all(
                          color:
                              websiteTextGrey.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Select Budget Range',
                              style: TextStyle(
                                fontSize: 10,
                                color: websiteTextGrey,
                              ),
                            ),
                          ),
                          Icon(
                            Icons.keyboard_arrow_down,
                            size: 17,
                            color: websiteTextGrey,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ==================================================
                    // SUBMIT
                    // ==================================================

                    SizedBox(
                      width: double.infinity,
                      height: 38,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _submitRequest,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteNavy,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(6),
                          ),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                ),
                              )
                            : const Text(
                                'Submit Request',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // ==================================================
                    // INFORMATION NOTE
                    // ==================================================

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color:
                            websiteTeal.withValues(alpha: 0.06),
                        borderRadius:
                            BorderRadius.circular(6),
                        border: Border.all(
                          color:
                              websiteTeal.withValues(alpha: 0.18),
                        ),
                      ),
                      child: const Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            size: 15,
                            color: websiteTeal,
                          ),
                          SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              'Your request will be shared with the seller so they can provide pricing and availability.',
                              style: TextStyle(
                                fontSize: 8,
                                height: 1.35,
                                color: websiteTextGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ========================================================
            // SHARED WEBSITE BOTTOM NAVIGATION
            // ========================================================

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }

  // ================================================================
  // PRODUCT CARD
  // ================================================================

  Widget _productCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteTextGrey.withValues(alpha: 0.12),
        ),
      ),
      child: Row(
        children: [
          // ==========================================================
          // PRODUCT IMAGE
          // ==========================================================

          ProductImage(
            image: widget.image,
            width: 50,
            height: 50,
          ),

          const SizedBox(width: 9),

          // ==========================================================
          // PRODUCT INFORMATION
          // ==========================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  widget.productName,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Verified Healthcare Listing',
                  style: TextStyle(
                    fontSize: 7.5,
                    color: websiteTeal,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
