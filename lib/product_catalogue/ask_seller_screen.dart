import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../core/auth_guard.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../services/inquiry_service.dart';
import '../website/website_widgets.dart';
import '../website/side_menu_screen.dart';

class AskSellerScreen extends StatefulWidget {
  final dynamic equipmentId;
  final String productName;
  final String category;
  final String price;
  final String image;
  final String location;
  final String sellerName;

  const AskSellerScreen({
    super.key,
    this.equipmentId = 1,
    required this.productName,
    required this.category,
    required this.price,
    required this.image,
    required this.location,
    this.sellerName = 'MedEquip Solutions',
  });

  @override
  State<AskSellerScreen> createState() => _AskSellerScreenState();
}

class _AskSellerScreenState extends State<AskSellerScreen> {
  late final TextEditingController subjectController;
  late final TextEditingController messageController;

  String? selectedFileName;
  double? selectedFileSizeMb;

  bool isSending = false;

  @override
  void initState() {
    super.initState();

    subjectController = TextEditingController(
      text: 'Inquiry about ${widget.productName}',
    );

    messageController = TextEditingController(
      text:
          'Hello,\nI would like to know more about the machine condition and installation requirements.',
    );
  }

  @override
  void dispose() {
    subjectController.dispose();
    messageController.dispose();
    super.dispose();
  }

  // ============================================================
  // HAMBURGER / SIDE MENU
  // ============================================================

  void _openSideMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SideMenuScreen(),
      ),
    );
  }

  // ============================================================
  // CART
  // ============================================================

  void _openCart() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ShoppingCartScreen(),
      ),
    );
  }

  // ============================================================
  // NOTIFICATIONS
  // ============================================================

  void _openNotifications() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationsScreen(),
      ),
    );
  }

  // ============================================================
  // TEXT FIELD
  // ============================================================

  Widget _field({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            color: websiteNavy,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          maxLines: maxLines,
          textInputAction: maxLines > 1
              ? TextInputAction.newline
              : TextInputAction.next,
          style: const TextStyle(
            fontSize: 12,
            color: websiteNavy,
          ),
          decoration: InputDecoration(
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

  // ============================================================
  // REAL FILE PICKER
  // ============================================================

  Future<void> _addAttachment() async {
    try {
      final FilePickerResult? result =
          await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'jpg',
          'jpeg',
        ],
        allowMultiple: false,
      );

      if (!mounted || result == null) {
        return;
      }

      final PlatformFile file = result.files.single;

      // Actual selected file size in MB.
      final double fileSizeMb = file.size / (1024 * 1024);

      if (fileSizeMb > 5) {
        _showMessage(
          'File size must not exceed 5 MB.',
          isError: true,
        );
        return;
      }

      setState(() {
        selectedFileName = file.name;
        selectedFileSizeMb = fileSizeMb;
      });

      _showMessage('${file.name} attached successfully.');
    } catch (e) {
      if (!mounted) {
        return;
      }

      _showMessage(
        'Unable to open files. Please try again.',
        isError: true,
      );
    }
  }

  // ============================================================
  // REMOVE ATTACHMENT
  // ============================================================

  void _removeAttachment() {
    setState(() {
      selectedFileName = null;
      selectedFileSizeMb = null;
    });

    _showMessage('Attachment removed.');
  }

  // ============================================================
  // VALIDATION
  // ============================================================

  bool _validateForm() {
    final subject = subjectController.text.trim();
    final message = messageController.text.trim();

    if (subject.isEmpty) {
      _showMessage(
        'Subject is required.',
        isError: true,
      );
      return false;
    }

    if (message.isEmpty) {
      _showMessage(
        'Message is required.',
        isError: true,
      );
      return false;
    }

    if (message.length < 10) {
      _showMessage(
        'Message must contain at least 10 characters.',
        isError: true,
      );
      return false;
    }

    if (selectedFileSizeMb != null &&
        selectedFileSizeMb! > 5) {
      _showMessage(
        'Attachment must not exceed 5 MB.',
        isError: true,
      );
      return false;
    }

    return true;
  }

  // ============================================================
  // SEND INQUIRY
  // ============================================================

  Future<void> _sendInquiry() async {
    if (isSending) {
      return;
    }

    if (!AuthGuard.protect(
      context,
      onAuthenticated: () {},
      title: 'Login Required',
      message: 'Please sign in or register to submit an inquiry to the seller.',
    )) return;

    FocusScope.of(context).unfocus();

    if (!_validateForm()) {
      return;
    }

    setState(() {
      isSending = true;
    });

    try {
      await InquiryService.createInquiry(
        equipmentPostId: widget.equipmentId ?? 1,
        message: '${subjectController.text.trim()}\n\n${messageController.text.trim()}',
      );

      if (!mounted) return;
      _showInquirySuccess();
    } catch (e) {
      if (!mounted) return;
      _showMessage('Failed to send inquiry: ${e.toString()}', isError: true);
    } finally {
      if (mounted) {
        setState(() {
          isSending = false;
        });
      }
    }
  }

  // ============================================================
  // SUCCESS DIALOG
  // ============================================================

  void _showInquirySuccess() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          title: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: websiteTeal.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  size: 18,
                  color: websiteTeal,
                ),
              ),
              const SizedBox(width: 9),
              const Expanded(
                child: Text(
                  'Inquiry Sent',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
              ),
            ],
          ),
          content: Text(
            'Your inquiry has been sent successfully to ${widget.sellerName}.',
            style: const TextStyle(
              fontSize: 12,
              height: 1.4,
              color: websiteTextGrey,
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: websiteTeal,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'Done',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // SNACKBAR
  // ============================================================

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(
            fontSize: 13,
          ),
        ),
        backgroundColor: isError ? Colors.red : websiteNavy,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // WEBSITE HEADER

            WebsiteHeader(
              onMenu: _openSideMenu,
              onCart: _openCart,
              onNotification: _openNotifications,
            ),

            // BACK BUTTON + TITLE

            SizedBox(
              height: 40,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 28,
                    height: 32,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.chevron_left,
                        size: 21,
                        color: websiteNavy,
                      ),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 32,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Ask Seller',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: websiteNavy,
                    ),
                  ),
                ],
              ),
            ),

            // CONTENT

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _productCard(),

                    const SizedBox(height: 12),

                    const Text(
                      'To',
                      style: TextStyle(
                        fontSize: 11,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 4),

                    _sellerCard(),

                    const SizedBox(height: 10),

                    _field(
                      label: 'Subject',
                      controller: subjectController,
                    ),

                    const SizedBox(height: 10),

                    _field(
                      label: 'Message',
                      controller: messageController,
                      maxLines: 4,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'Attach File (Optional)',
                      style: TextStyle(
                        fontSize: 11,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // ATTACHMENT PICKER

                    if (selectedFileName == null)
                      GestureDetector(
                        onTap: _addAttachment,
                        child: Container(
                          width: double.infinity,
                          height: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: websiteTextGrey.withValues(
                                alpha: 0.5,
                              ),
                            ),
                          ),
                          child: const Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.attach_file,
                                  size: 16,
                                  color: websiteTeal,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Add Attachment',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: websiteTeal,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    'PDF, DOC, JPG up to 5MB',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: websiteTextGrey,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else
                      _selectedAttachment(),

                    const SizedBox(height: 12),

                    // SEND INQUIRY

                    SizedBox(
                      width: double.infinity,
                      height: 38,
                      child: ElevatedButton(
                        onPressed: isSending ? null : _sendInquiry,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: websiteNavy,
                          disabledBackgroundColor:
                              websiteNavy.withValues(alpha: 0.5),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        child: isSending
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                ),
                              )
                            : const Text(
                                'Send Inquiry',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Center(
                      child: Text(
                        'Your contact details will be shared with the seller.',
                        style: TextStyle(
                          fontSize: 9,
                          color: websiteTextGrey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),

            // BOTTOM NAVIGATION

            const WebsiteBottomNavigation(),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DYNAMIC PRODUCT CARD WITH LARGER IMAGE
  // ============================================================

  Widget _productCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // LARGER PRODUCT IMAGE

          Container(
            width: 76,
            height: 76,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                color: websiteBorder,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.asset(
                widget.image,
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                alignment: Alignment.center,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                    child: Icon(
                      Icons.medical_services_outlined,
                      color: websiteTeal,
                      size: 32,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(width: 10),

          // PRODUCT NAME, PRICE, CATEGORY AND LOCATION

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.productName,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  widget.category,
                  style: const TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),

                if (widget.location.isNotEmpty) ...[
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 12,
                        color: websiteTextGrey,
                      ),
                      const SizedBox(width: 3),
                      Expanded(
                        child: Text(
                          widget.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 9,
                            color: websiteTextGrey,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SELLER CARD
  // ============================================================

  Widget _sellerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: websiteTextGrey.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: websiteTextGrey.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: websiteTeal.withValues(alpha: 0.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.storefront,
              size: 14,
              color: websiteTeal,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              widget.sellerName,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: websiteNavy,
              ),
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
              vertical: 3,
            ),
            decoration: BoxDecoration(
              color: websiteTeal.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.verified,
                  size: 12,
                  color: websiteTeal,
                ),
                SizedBox(width: 3),
                Text(
                  'Verified Seller',
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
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

  // ============================================================
  // SELECTED ATTACHMENT
  // ============================================================

  Widget _selectedAttachment() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: websiteTeal.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: websiteTeal.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(5),
            ),
            child: const Icon(
              Icons.insert_drive_file,
              size: 16,
              color: Colors.red,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedFileName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  selectedFileSizeMb != null
                      ? '${selectedFileSizeMb!.toStringAsFixed(2)} MB'
                      : '',
                  style: const TextStyle(
                    fontSize: 9,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            tooltip: 'Remove attachment',
            onPressed: _removeAttachment,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 28,
              minHeight: 28,
            ),
            icon: const Icon(
              Icons.close,
              size: 16,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
