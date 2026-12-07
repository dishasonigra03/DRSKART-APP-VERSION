import 'package:drskart/buyer_dashboard/notifications_screen.dart';
import 'package:drskart/orders_payments/shopping_cart_screen.dart';
import 'package:drskart/website/side_menu_screen.dart';
import 'package:flutter/material.dart';

import '../website/website_widgets.dart';
import 'add_new_product_screen.dart';
import 'product_pricing_screen.dart';

class ProductDocumentsScreen extends StatefulWidget {
  final ProductDraft product;
  final String image;

  const ProductDocumentsScreen({
    super.key,
    required this.product,
    required this.image,
  });

  @override
  State<ProductDocumentsScreen> createState() =>
      _ProductDocumentsScreenState();
}

class _ProductDocumentsScreenState
    extends State<ProductDocumentsScreen> {
  late List<ProductDocument> _documents;

  @override
  void initState() {
    super.initState();

    _documents = List<ProductDocument>.from(
      widget.product.documents,
    );

    if (_documents.isEmpty) {
      _documents = [
        ProductDocument(
          name: 'CE Certificate',
          type: 'PDF',
          size: '1.2 MB',
        ),
        ProductDocument(
          name: 'Installation Manual',
          type: 'PDF',
          size: '3.4 MB',
        ),
        ProductDocument(
          name: 'Calibration Certificate',
          type: 'PDF',
          size: '1.1 MB',
        ),
        ProductDocument(
          name: 'Maintenance Record',
          type: 'PDF',
          size: '2.3 MB',
        ),
      ];
    }
  }

  // ------------------------------------------------------------
  // ADD DOCUMENT
  // ------------------------------------------------------------

  void _addDocument() {
    final nameController = TextEditingController();

    final sizeController = TextEditingController(
      text: '1.0 MB',
    );

    String selectedType = 'PDF';

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (
            context,
            setDialogState,
          ) {
            return AlertDialog(
              title: const Text(
                'Add Document',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'Document name',
                        hintText: 'e.g. CE Certificate',
                      ),
                    ),

                    const SizedBox(height: 12),

                    DropdownButtonFormField<String>(
                      initialValue: selectedType,
                      decoration: const InputDecoration(
                        labelText: 'Document type',
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'PDF',
                          child: Text('PDF'),
                        ),
                        DropdownMenuItem(
                          value: 'JPG',
                          child: Text('JPG'),
                        ),
                        DropdownMenuItem(
                          value: 'PNG',
                          child: Text('PNG'),
                        ),
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }

                        setDialogState(() {
                          selectedType = value;
                        });
                      },
                    ),

                    const SizedBox(height: 12),

                    TextField(
                      controller: sizeController,
                      decoration: const InputDecoration(
                        labelText: 'File size',
                        hintText: 'e.g. 2.5 MB',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Cancel'),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: websiteTeal,
                  ),
                  onPressed: () {
                    final name =
                        nameController.text.trim();

                    if (name.isEmpty) {
                      return;
                    }

                    if (_documents.length >= 10) {
                      return;
                    }

                    setState(() {
                      _documents.add(
                        ProductDocument(
                          name: name,
                          type: selectedType,
                          size:
                              sizeController.text.trim(),
                        ),
                      );
                    });

                    Navigator.pop(dialogContext);
                  },
                  child: const Text(
                    'Add',
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ------------------------------------------------------------
  // REMOVE DOCUMENT
  // ------------------------------------------------------------

  void _removeDocument(int index) {
    if (index < 0 || index >= _documents.length) {
      return;
    }

    setState(() {
      _documents.removeAt(index);
    });
  }

  // ------------------------------------------------------------
  // SAVE
  // ------------------------------------------------------------

  void _save() {
    widget.product.documents
      ..clear()
      ..addAll(_documents);
  }

  // ------------------------------------------------------------
  // DOCUMENT ITEM
  // ------------------------------------------------------------

  Widget _documentItem(
    ProductDocument document,
    int index,
  ) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 8,
      ),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: websiteBorder,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEFF1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.description_outlined,
              size: 20,
              color: Color(0xFFE98291),
            ),
          ),

          const SizedBox(width: 9),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  document.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  '${document.type} • ${document.size}',
                  style: const TextStyle(
                    fontSize: 8,
                    color: websiteTextGrey,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              _removeDocument(index);
            },
            icon: const Icon(
              Icons.close,
              size: 16,
              color: websiteTextGrey,
            ),
            constraints: const BoxConstraints(),
            padding: const EdgeInsets.all(5),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------
  // NEXT TO PRICING
  // ------------------------------------------------------------

  void _nextPricing() {
    _save();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductPricingScreen(
          product: widget.product,
          image: widget.image,
        ),
      ),
    );
  }

  // ==========================================================
  // STEPPER - COMMENTED FOR FUTURE USE
  // ==========================================================

  /*
  Widget _stepCircle({
    required int number,
    required bool active,
  }) {
    return Container(
      width: 23,
      height: 23,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active
            ? websiteTeal
            : const Color(0xFFE5E8EA),
      ),
      child: Text(
        '$number',
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: active
              ? Colors.white
              : websiteTextGrey,
        ),
      ),
    );
  }

  Widget _stepTitle({
    required String title,
    required bool active,
  }) {
    return Text(
      title,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 8,
        fontWeight: FontWeight.w600,
        color: active
            ? websiteTeal
            : websiteTextGrey,
      ),
    );
  }

  Widget _stepper() {
    return SizedBox(
      height: 58,
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _stepItem(
            number: 1,
            title: 'Basic Info',
            active: true,
            showLineAfter: true,
          ),
          _stepItem(
            number: 2,
            title: 'Images',
            active: true,
            showLineAfter: true,
          ),
          _stepItem(
            number: 3,
            title: 'Details',
            active: false,
            showLineAfter: true,
          ),
          _stepItem(
            number: 4,
            title: 'Pricing',
            active: false,
            showLineAfter: true,
          ),
          _stepItem(
            number: 5,
            title: 'Review',
            active: false,
            showLineAfter: false,
          ),
        ],
      ),
    );
  }

  Widget _stepItem({
    required int number,
    required String title,
    required bool active,
    required bool showLineAfter,
  }) {
    return Expanded(
      child: Column(
        children: [
          SizedBox(
            height: 23,
            child: Row(
              children: [
                Expanded(
                  child: number == 1
                      ? const SizedBox()
                      : Container(
                          height: 1,
                          color:
                              const Color(0xFFE1E7EA),
                        ),
                ),

                _stepCircle(
                  number: number,
                  active: active,
                ),

                Expanded(
                  child: showLineAfter
                      ? Container(
                          height: 1,
                          color:
                              const Color(0xFFE1E7EA),
                        )
                      : const SizedBox(),
                ),
              ],
            ),
          ),

          const SizedBox(height: 5),

          _stepTitle(
            title: title,
            active: active,
          ),
        ],
      ),
    );
  }
  */

  // ------------------------------------------------------------
  // BUILD
  // ------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: PreferredSize(
  preferredSize: const Size.fromHeight(84),
  child: SafeArea(
    top: true,
    bottom: false,
    child: SizedBox(
      height: 60,
      child: WebsiteHeader(
        onMenu: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SideMenuScreen(),
            ),
          );
        },
        onCart: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ShoppingCartScreen(),
    ),
  );
},

       onNotification: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const NotificationsScreen(),
    ),
  );
},
      ),
    ),
  ),
),


      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 2,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            12,
            10,
            12,
            25,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              // --------------------------------------------------
              // TITLE
              // --------------------------------------------------

              SizedBox(
                height: 32,
                child: Row(
                  crossAxisAlignment:
                      CrossAxisAlignment.center,
                  children: [
                    IconButton(
                      padding: EdgeInsets.zero,
                      constraints:
                          const BoxConstraints(
                        minWidth: 32,
                        minHeight: 32,
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 18,
                        color: websiteNavy,
                      ),
                    ),

                    const SizedBox(width: 8),

                    const Expanded(
                      child: Text(
                        'Product Documents',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: websiteNavy,
                        ),
                      ),
                    ),

                    TextButton(
                      onPressed: _save,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize:
                            const Size(40, 30),
                        tapTargetSize:
                            MaterialTapTargetSize
                                .shrinkWrap,
                      ),
                      child: const Text(
                        'Save',
                        style: TextStyle(
                          color: websiteTeal,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Upload documents (PDF, JPG, PNG • Max 10MB)',
                style: TextStyle(
                  fontSize: 9,
                  color: websiteTextGrey,
                ),
              ),

              const SizedBox(height: 12),

              // --------------------------------------------------
              // STEPPER - COMMENTED FOR FUTURE USE
              // --------------------------------------------------

              /*
              _stepper(),

              const SizedBox(height: 22),
              */

              // --------------------------------------------------
              // DOCUMENTS
              // --------------------------------------------------

              ...List.generate(
                _documents.length,
                (index) => _documentItem(
                  _documents[index],
                  index,
                ),
              ),

              const SizedBox(height: 5),

              // --------------------------------------------------
              // UPLOAD MORE
              // --------------------------------------------------

              InkWell(
                onTap: _addDocument,
                borderRadius:
                    BorderRadius.circular(9),
                child: Container(
                  height: 65,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(9),
                    border: Border.all(
                      color: websiteBorder,
                    ),
                  ),
                  child: const Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.cloud_upload_outlined,
                          size: 18,
                          color: websiteTeal,
                        ),
                        SizedBox(width: 6),
                        Text(
                          'Upload More Documents',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: websiteTeal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // --------------------------------------------------
              // NEXT PRICING
              // --------------------------------------------------

              WebsiteBlueButton(
                text: 'Next',
                onPressed: _nextPricing,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
