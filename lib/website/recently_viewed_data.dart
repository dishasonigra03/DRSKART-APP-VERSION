import 'package:flutter/foundation.dart';

class RecentlyViewedData {
  // ==========================================================
  // PRIVATE CONSTRUCTOR
  // ==========================================================

  RecentlyViewedData._();

  // ==========================================================
  // SINGLETON
  // ==========================================================

  static final RecentlyViewedData instance =
      RecentlyViewedData._();

  // ==========================================================
  // RECENTLY VIEWED PRODUCTS
  //
  // Sample products are included initially so the screen
  // looks realistic when opened for the first time.
  //
  // The list remains fully dynamic after that.
  // ==========================================================

  final ValueNotifier<List<Map<String, String>>> products =
      ValueNotifier<List<Map<String, String>>>([
    {
      'name':
          'Siemens MAGNETOM Skyra 3T MRI Machine',
      'category':
          'MRI Machine',
      'location':
          'Mumbai, Maharashtra',
      'price':
          '₹ 1,25,00,000',
      'image':
          'assets/images/mri_machine.png',
      'shortName':
          'Skyra MRI',
    },

    {
      'name':
          'GE Optima XR220amX Digital X-Ray Machine',
      'category':
          'X-Ray Machine',
      'location':
          'Delhi, Delhi',
      'price':
          '₹ 18,50,000',
      'image':
          'assets/images/xray_machine.png',
      'shortName':
          'GE X-Ray',
    },

    {
      'name':
          'Philips Affiniti 70 Ultrasound System',
      'category':
          'Ultrasound',
      'location':
          'Bengaluru, Karnataka',
      'price':
          '₹ 22,00,000',
      'image':
          'assets/images/ultrasound.png',
      'shortName':
          'Philips Affiniti',
    },

    {
      'name':
          'Mindray BeneVision N1 Patient Monitor',
      'category':
          'Patient Monitor',
      'location':
          'Hyderabad, Telangana',
      'price':
          '₹ 1,25,000',
      'image':
          'assets/images/patient_monitor.png',
      'shortName':
          'Mindray Monitor',
    },

    {
      'name':
          'GE MAC 2000 ECG Cardiograph',
      'category':
          'ECG Machine',
      'location':
          'Mumbai, Maharashtra',
      'price':
          '₹ 85,000',
      'image':
          'assets/images/ECG_Cardiograph.png',
      'shortName':
          'GE ECG',
    },

    {
      'name':
          'Dräger Primus Anesthesia Workstation',
      'category':
          'Anesthesia Machine',
      'location':
          'Delhi, Delhi',
      'price':
          '₹ 8,50,000',
      'image':
          'assets/images/anesthesia_ventilator.png',
      'shortName':
          'Dräger Primus',
    },

    {
      'name':
          'Siemens SOMATOM CT Scanner',
      'category':
          'CT Scanner',
      'location':
          'Bengaluru, Karnataka',
      'price':
          '₹ 65,00,000',
      'image':
          'assets/images/somatom_CT_Scanner.png',
      'shortName':
          'SOMATOM CT',
    },

    {
      'name':
          'Philips Azurion Cath Lab System',
      'category':
          'Cath Lab',
      'location':
          'Hyderabad, Telangana',
      'price':
          '₹ 1,80,00,000',
      'image':
          'assets/images/philips_cath_lab.png',
      'shortName':
          'Philips Azurion',
    },
  ]);

  // ==========================================================
  // ADD PRODUCT
  // ==========================================================

  void addProduct(
    Map<String, String> product,
  ) {
    final productName =
        product['name']?.trim() ?? '';

    if (productName.isEmpty) {
      return;
    }

    final currentList =
        List<Map<String, String>>.from(
      products.value,
    );

    // --------------------------------------------------------
    // REMOVE DUPLICATE
    // --------------------------------------------------------

    currentList.removeWhere(
      (item) =>
          (item['name']?.trim().toLowerCase() ?? '') ==
          productName.toLowerCase(),
    );

    // --------------------------------------------------------
    // ADD NEWEST PRODUCT AT TOP
    // --------------------------------------------------------

    currentList.insert(
      0,
      Map<String, String>.from(product),
    );

    // --------------------------------------------------------
    // KEEP ONLY 10 PRODUCTS
    // --------------------------------------------------------

    if (currentList.length > 10) {
      currentList.removeRange(
        10,
        currentList.length,
      );
    }

    // --------------------------------------------------------
    // UPDATE UI
    // --------------------------------------------------------

    products.value = currentList;
  }

  // ==========================================================
  // ADD PRODUCT DETAILS
  // ==========================================================

  void addProductDetails({
    required String name,
    required String category,
    required String location,
    required String price,
    required String image,
    String shortName = '',
  }) {
    addProduct({
      'name': name,
      'category': category,
      'location': location,
      'price': price,
      'image': image,
      'shortName':
          shortName.isEmpty
              ? name
              : shortName,
    });
  }

  // ==========================================================
  // REMOVE PRODUCT
  // ==========================================================

  void removeProduct(
    String name,
  ) {
    final currentList =
        List<Map<String, String>>.from(
      products.value,
    );

    currentList.removeWhere(
      (item) =>
          (item['name']?.trim().toLowerCase() ?? '') ==
          name.trim().toLowerCase(),
    );

    products.value = currentList;
  }

  // ==========================================================
  // CHECK PRODUCT
  // ==========================================================

  bool containsProduct(
    String name,
  ) {
    return products.value.any(
      (product) =>
          (product['name']?.trim().toLowerCase() ?? '') ==
          name.trim().toLowerCase(),
    );
  }

  // ==========================================================
  // GET PRODUCT
  // ==========================================================

  Map<String, String>? getProduct(
    String name,
  ) {
    for (final product in products.value) {
      if ((product['name']?.trim().toLowerCase() ?? '') ==
          name.trim().toLowerCase()) {
        return Map<String, String>.from(
          product,
        );
      }
    }

    return null;
  }

  // ==========================================================
  // CLEAR ALL
  // ==========================================================

  void clearAll() {
    products.value = [];
  }
}