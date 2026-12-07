// import 'package:drskart/product_catalogue/product_documents_screen.dart';
import 'package:drskart/seller_portal/published_products_screen.dart';
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../website/website_widgets.dart';

class ProductInventoryScreen extends StatefulWidget {
  const ProductInventoryScreen({super.key});

  @override
  State<ProductInventoryScreen> createState() =>
      _ProductInventoryScreenState();
}

class _ProductInventoryScreenState
    extends State<ProductInventoryScreen> {
  final TextEditingController availableController =
      TextEditingController(
    text: '2',
  );

  final TextEditingController reservedController =
      TextEditingController(
    text: '0',
  );

  final TextEditingController skuController =
      TextEditingController(
    text: 'SIEM-SKYRA-3T-001',
  );

  String stockStatus = 'In Stock';

  // ----------------------------------------------------------
  // TOTAL QUANTITY
  // ----------------------------------------------------------

  int get totalQuantity {
    final available = int.tryParse(
          availableController.text,
        ) ??
        0;

    final reserved = int.tryParse(
          reservedController.text,
        ) ??
        0;

    return available + reserved;
  }

  // ----------------------------------------------------------
  // FIELD LABEL
  // ----------------------------------------------------------

  Widget _fieldLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 6,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 9,
          color: websiteTextGrey,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // INVENTORY INPUT
  // ----------------------------------------------------------

  Widget _inventoryField({
    required TextEditingController controller,
    required String label,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _fieldLabel(label),

          SizedBox(
            height: 35,
            child: TextField(
              controller: controller,
              keyboardType:
                  TextInputType.number,
              style: const TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
              decoration:
                  InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                filled: true,
                fillColor:
                    const Color(0xFFFAFAFA),
                border:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(7),
                  borderSide:
                      const BorderSide(
                    color: websiteBorder,
                  ),
                ),
                enabledBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(7),
                  borderSide:
                      const BorderSide(
                    color: websiteBorder,
                  ),
                ),
                focusedBorder:
                    OutlineInputBorder(
                  borderRadius:
                      BorderRadius.circular(7),
                  borderSide:
                      const BorderSide(
                    color: websiteTeal,
                  ),
                ),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // UNIT BOX
  // ----------------------------------------------------------

  Widget _unitBox() {
    return SizedBox(
      width: 76,
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          _fieldLabel('Unit'),

          Container(
            height: 35,
            alignment:
                Alignment.center,
            decoration:
                BoxDecoration(
              color:
                  const Color(0xFFFAFAFA),
              borderRadius:
                  BorderRadius.circular(7),
              border: Border.all(
                color: websiteBorder,
              ),
            ),
            child: const Text(
              'Units',
              style: TextStyle(
                fontSize: 10,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------------------------------------------------
  // SKU FIELD
  // ----------------------------------------------------------

  Widget _skuField() {
    return SizedBox(
      height: 35,
      child: TextField(
        controller: skuController,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.black87,
        ),
        decoration:
            InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 8,
          ),
          filled: true,
          fillColor:
              const Color(0xFFFAFAFA),
          border:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(7),
            borderSide:
                const BorderSide(
              color: websiteBorder,
            ),
          ),
          enabledBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(7),
            borderSide:
                const BorderSide(
              color: websiteBorder,
            ),
          ),
          focusedBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(7),
            borderSide:
                const BorderSide(
              color: websiteTeal,
            ),
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------------
  // STOCK RADIO
  // ----------------------------------------------------------

  Widget _stockRadio({
    required String title,
  }) {
    return Row(
      mainAxisSize:
          MainAxisSize.min,
      children: [
        Radio<String>(
          value: title,
          groupValue:
              stockStatus,
          onChanged: (value) {
            if (value == null) {
              return;
            }

            setState(() {
              stockStatus = value;
            });
          },
          activeColor:
              websiteTeal,
          materialTapTargetSize:
              MaterialTapTargetSize
                  .shrinkWrap,
        ),

        Text(
          title,
          style: const TextStyle(
            fontSize: 9,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------
  // SAVE
  // ----------------------------------------------------------

  void _saveInventory() {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const PublishedProductsScreen(),
    ),
  );
}


  // ----------------------------------------------------------
  // DISPOSE
  // ----------------------------------------------------------

  @override
  void dispose() {
    availableController.dispose();
    reservedController.dispose();
    skuController.dispose();

    super.dispose();
  }

  // ----------------------------------------------------------
  // BUILD
  // ----------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ------------------------------------------------------
      // APP BAR
      // ------------------------------------------------------

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 8,

        bottom: const PreferredSize(
          preferredSize:
              Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: websiteBorder,
          ),
        ),

        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 17,
                color: Colors.black87,
              ),
            ),

            const Text(
              'Product Inventory',
              style: TextStyle(
                fontSize: 11,
                fontWeight:
                    FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),

        actions: [
          TextButton(
            onPressed:
                _saveInventory,
            child: const Text(
              'Save',
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    FontWeight.w700,
                color: websiteTeal,
              ),
            ),
          ),

          const SizedBox(width: 3),
        ],
      ),

      // ------------------------------------------------------
      // BOTTOM NAVIGATION
      // ------------------------------------------------------

      bottomNavigationBar:
          const WebsiteBottomNavigation(
        selectedIndex: 1,
      ),

      // ------------------------------------------------------
      // BODY
      // ------------------------------------------------------

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.fromLTRB(
            12,
            10,
            12,
            20,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              // =================================================
              // STOCK INFORMATION
              // =================================================

              const Text(
                'Stock Information',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight:
                      FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 10),

              // =================================================
              // AVAILABLE QUANTITY
              // =================================================

              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _inventoryField(
                    controller:
                        availableController,
                    label:
                        'Available Quantity *',
                  ),

                  const SizedBox(width: 10),

                  _unitBox(),
                ],
              ),

              const SizedBox(height: 11),

              // =================================================
              // RESERVED QUANTITY
              // =================================================

              Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  _inventoryField(
                    controller:
                        reservedController,
                    label:
                        'Reserved Quantity',
                  ),

                  const SizedBox(width: 10),

                  _unitBox(),
                ],
              ),

              const SizedBox(height: 15),

              // =================================================
              // TOTAL QUANTITY
              // =================================================

              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Total Quantity',
                      style: TextStyle(
                        fontSize: 10,
                        color:
                            websiteTextGrey,
                      ),
                    ),
                  ),

                  Text(
                    '$totalQuantity Units',
                    style:
                        const TextStyle(
                      fontSize: 10,
                      fontWeight:
                          FontWeight.w600,
                      color:
                          Colors.black87,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 13),

              // =================================================
              // SKU
              // =================================================

              _fieldLabel(
                'SKU (Stock Keeping Unit)',
              ),

              _skuField(),

              const SizedBox(height: 13),

              // =================================================
              // STOCK STATUS
              // =================================================

              const Text(
                'Stock Status',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight:
                      FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 3),

              Wrap(
                spacing: 0,
                runSpacing: 0,
                children: [
                  _stockRadio(
                    title: 'In Stock',
                  ),

                  _stockRadio(
                    title: 'Low Stock',
                  ),

                  _stockRadio(
                    title: 'Out of Stock',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
