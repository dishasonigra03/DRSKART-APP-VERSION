import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../buyer_dashboard/notifications_screen.dart';
import '../orders_payments/shopping_cart_screen.dart';
import '../website/side_menu_screen.dart';
import '../website/website_widgets.dart';
import 'add_new_product_screen.dart';
import 'product_pricing_screen.dart';

class ProductImagesScreen extends StatefulWidget {
  final ProductDraft product;

  const ProductImagesScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductImagesScreen> createState() => _ProductImagesScreenState();
}

class _ProductImagesScreenState extends State<ProductImagesScreen> {
  final ImagePicker _picker = ImagePicker();

  final List<XFile> _pickedImages = [];
  final Map<String, Uint8List> _bytesCache = {};
  bool _isLoadingImages = false;

  @override
  void initState() {
    super.initState();
    // Only use user's real images - ZERO dummy images by default!
    if (widget.product.pickedImages.isNotEmpty) {
      _pickedImages.addAll(widget.product.pickedImages);
    }
  }

  Future<void> _pickImages() async {
    if (_pickedImages.length >= 10) {
      _showMessage('Maximum 10 images allowed');
      return;
    }

    setState(() => _isLoadingImages = true);

    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 85,
        maxWidth: 1600,
      );

      if (images.isNotEmpty) {
        for (final img in images) {
          if (_pickedImages.length < 10) {
            final bytes = await img.readAsBytes();
            _bytesCache[img.path] = bytes;
            _pickedImages.add(img);
          }
        }
      }
    } catch (_) {
      try {
        final XFile? img = await _picker.pickImage(
          source: ImageSource.gallery,
          imageQuality: 85,
          maxWidth: 1600,
        );
        if (img != null && _pickedImages.length < 10) {
          final bytes = await img.readAsBytes();
          _bytesCache[img.path] = bytes;
          _pickedImages.add(img);
        }
      } catch (e) {
        _showMessage('Could not open image picker');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoadingImages = false);
      }
    }
  }

  void _removeImage(int index) {
    setState(() {
      _pickedImages.removeAt(index);
    });
  }

  void _showMessage(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _onNext() {
    if (_pickedImages.isEmpty) {
      _showMessage('Please upload at least 1 image of the equipment');
      return;
    }

    widget.product.pickedImages
      ..clear()
      ..addAll(_pickedImages);
    widget.product.images
      ..clear()
      ..addAll(_pickedImages.map((f) => f.path));

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductPricingScreen(
          product: widget.product,
          image: _pickedImages.first.path,
        ),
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
              // Sub-bar with Back Button & Title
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
                    'Product Images',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F2B48),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // Step Indicator: Step 2 of 3
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0D9488).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Step 2 of 3',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Upload Photos',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F2B48),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              const Text(
                'Upload high quality images of your medical equipment (Max 10 images)',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF64748B),
                ),
              ),

              const SizedBox(height: 18),

              // Header Row with Counter Badge
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Selected Images',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F2B48),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDFA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFCCFBF1)),
                    ),
                    child: Text(
                      '${_pickedImages.length}/10',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0D9488),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ─── IF NO IMAGES YET: CLEAN UPLOAD ZONE ─────────────────────
              if (_pickedImages.isEmpty)
                InkWell(
                  onTap: _isLoadingImages ? null : _pickImages,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFFCBD5E1),
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color(0xFF0D9488).withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.cloud_upload_outlined,
                            size: 30,
                            color: Color(0xFF0D9488),
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Tap to Upload Equipment Images',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F2B48),
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'PNG, JPG up to 10MB each • Max 10 images',
                          style: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _isLoadingImages ? null : _pickImages,
                          icon: _isLoadingImages
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.add_photo_alternate, size: 16),
                          label: const Text(
                            'Choose Images',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF0D9488),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                // ─── 2-COLUMN GRID OF REAL UPLOADED IMAGES ──────────────────
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _pickedImages.length < 10
                      ? _pickedImages.length + 1
                      : _pickedImages.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.05,
                  ),
                  itemBuilder: (context, index) {
                    // Show Add More button as the last tile
                    if (index == _pickedImages.length && _pickedImages.length < 10) {
                      return _buildAddMoreCard();
                    }

                    final pickedFile = _pickedImages[index];
                    final cachedBytes = _bytesCache[pickedFile.path];

                    return Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: cachedBytes != null
                                ? Image.memory(cachedBytes, fit: BoxFit.cover)
                                : FutureBuilder<Uint8List>(
                                    future: pickedFile.readAsBytes(),
                                    builder: (context, snapshot) {
                                      if (snapshot.hasData) {
                                        _bytesCache[pickedFile.path] = snapshot.data!;
                                        return Image.memory(snapshot.data!, fit: BoxFit.cover);
                                      }
                                      return Container(
                                        color: const Color(0xFFF1F5F9),
                                        child: const Center(
                                          child: CircularProgressIndicator(strokeWidth: 2),
                                        ),
                                      );
                                    },
                                  ),
                          ),

                          // Top-left number badge
                          Positioned(
                            left: 8,
                            top: 8,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 4,
                                  ),
                                ],
                              ),
                              child: Text(
                                '${index + 1}',
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF0F2B48),
                                ),
                              ),
                            ),
                          ),

                          // Top-right close button
                          Positioned(
                            right: 8,
                            top: 8,
                            child: InkWell(
                              onTap: () => _removeImage(index),
                              borderRadius: BorderRadius.circular(15),
                              child: Container(
                                width: 24,
                                height: 24,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 14,
                                  color: Color(0xFF0F2B48),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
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
                    'Next: Price & Location',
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
    );
  }

  Widget _buildAddMoreCard() {
    return InkWell(
      onTap: _pickImages,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: const Color(0xFFE2E8F0),
            width: 1.5,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add,
                size: 26,
                color: Color(0xFF0D9488),
              ),
              SizedBox(height: 6),
              Text(
                'Add More',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0D9488),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
