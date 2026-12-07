// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

import '../models/equipment_model.dart';
import '../services/equipment_service.dart';
import '../website/website_widgets.dart';
import 'add_new_product_screen.dart';

class EditProductScreen extends StatefulWidget {
  final EquipmentModel? equipment;
  final ProductDraft? product;

  const EditProductScreen({
    super.key,
    this.equipment,
    this.product,
  });

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _productNameController;
  late TextEditingController _brandController;
  late TextEditingController _modelController;
  late TextEditingController _yearController;
  late TextEditingController _priceController;
  late TextEditingController _cityController;
  late TextEditingController _descriptionController;

  late String _selectedCategory;
  late String _condition;
  late String _selectedState;

  bool _isSaving = false;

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

  static const List<String> _conditions = [
    'New',
    'Used',
    'Refurbished',
    'Spare',
  ];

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

    final eq = widget.equipment;
    final draft = widget.product;

    _productNameController = TextEditingController(
      text: eq?.title ?? draft?.productName ?? '',
    );

    _brandController = TextEditingController(
      text: eq?.brand ?? draft?.brand ?? '',
    );

    _modelController = TextEditingController(
      text: eq?.model ?? draft?.model ?? '',
    );

    _yearController = TextEditingController(
      text: eq?.manufacturingYear != null
          ? eq!.manufacturingYear.toString()
          : (draft?.manufacturingYear != null ? draft!.manufacturingYear.toString() : ''),
    );

    _priceController = TextEditingController(
      text: eq?.price != null
          ? eq!.price!.toInt().toString()
          : (draft?.price != null ? draft!.price.toInt().toString() : '12500000'),
    );

    _cityController = TextEditingController(
      text: eq?.city ?? draft?.city ?? 'Mumbai',
    );

    _descriptionController = TextEditingController(
      text: eq?.description ?? draft?.description ?? '',
    );

    // Initial category matching backend constants
    final rawCategory = eq?.category ?? draft?.category ?? 'MRI';
    if (_categories.contains(rawCategory)) {
      _selectedCategory = rawCategory;
    } else {
      _selectedCategory = _categories.firstWhere(
        (c) => rawCategory.toLowerCase().contains(c.toLowerCase()),
        orElse: () => 'MRI',
      );
    }

    // Initial condition matching backend constants
    final rawCondition = eq?.condition ?? draft?.condition ?? 'Used';
    if (_conditions.contains(rawCondition)) {
      _condition = rawCondition;
    } else {
      _condition = 'Used';
    }

    // Initial state
    final rawState = eq?.state ?? draft?.state ?? 'Maharashtra';
    if (_states.contains(rawState)) {
      _selectedState = rawState;
    } else {
      _selectedState = 'Maharashtra';
    }
  }

  @override
  void dispose() {
    _productNameController.dispose();
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _priceController.dispose();
    _cityController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final double priceVal =
          double.tryParse(_priceController.text.replaceAll(',', '').trim()) ?? 0;
      final int? yearVal = int.tryParse(_yearController.text.trim());

      if (widget.equipment != null) {
        await EquipmentService.updateEquipment(
          id: widget.equipment!.id,
          title: _productNameController.text.trim(),
          category: _selectedCategory,
          brand: _brandController.text.trim(),
          model: _modelController.text.trim(),
          condition: _condition,
          price: priceVal,
          city: _cityController.text.trim(),
          state: _selectedState,
          description: _descriptionController.text.trim(),
          manufacturingYear: yearVal,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Equipment updated successfully in inventory',
              style: TextStyle(fontSize: 11),
            ),
            backgroundColor: websiteTeal,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Failed to update equipment: $e',
              style: const TextStyle(fontSize: 11),
            ),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 9,
        color: websiteTextGrey,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 10,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(
          color: websiteBorder,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(
          color: websiteBorder,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(7),
        borderSide: const BorderSide(
          color: websiteTeal,
        ),
      ),
    );
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w600,
              color: websiteNavy,
            ),
          ),
          const SizedBox(height: 4),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            maxLines: maxLines,
            style: const TextStyle(
              fontSize: 9.5,
              color: websiteNavy,
            ),
            decoration: _decoration(hint),
            validator: validator ??
                (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '$label is required';
                  }
                  return null;
                },
          ),
        ],
      ),
    );
  }

  Widget _conditionRadio(String value) {
    final isSelected = _condition == value;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _condition = value;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          margin: const EdgeInsets.only(right: 4),
          decoration: BoxDecoration(
            color: isSelected ? websiteLightTeal : Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: isSelected ? websiteTeal : websiteBorder,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Radio<String>(
                value: value,
                groupValue: _condition,
                activeColor: websiteTeal,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                visualDensity: const VisualDensity(
                  horizontal: -4,
                  vertical: -4,
                ),
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _condition = val;
                    });
                  }
                },
              ),
              const SizedBox(width: 2),
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 8,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? websiteTeal : websiteNavy,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _productPreview() {
    final eq = widget.equipment;
    final imgUrl = eq?.primaryImageUrl ?? '';

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: websiteLightTeal,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: websiteTeal.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: imgUrl.startsWith('http://') || imgUrl.startsWith('https://')
                ? Image.network(
                    imgUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.medical_services_outlined,
                      color: websiteTeal,
                      size: 24,
                    ),
                  )
                : Image.asset(
                    'assets/images/mri_machine.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.medical_services_outlined,
                      color: websiteTeal,
                      size: 24,
                    ),
                  ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _productNameController.text.isNotEmpty
                      ? _productNameController.text
                      : (eq?.title ?? 'Medical Equipment'),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: websiteTeal.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        _selectedCategory,
                        style: const TextStyle(
                          fontSize: 7.5,
                          fontWeight: FontWeight.w600,
                          color: websiteTeal,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _condition,
                      style: const TextStyle(
                        fontSize: 8,
                        color: websiteNavy,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _logoHeader(BuildContext context) {
    return Container(
      height: 60,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: websiteBorder,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 48,
            height: 60,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 16,
                color: Colors.black87,
              ),
            ),
          ),
          Image.asset(
            'assets/images/drskart_logo.jpg',
            width: 82,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return const Text(
                'DrsKart',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: websiteNavy,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: _logoHeader(context),
      ),
      bottomNavigationBar: const WebsiteBottomNavigation(
        selectedIndex: 2,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                      'Edit Equipment Listing',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: websiteNavy,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                _productPreview(),

                const SizedBox(height: 16),

                const Text(
                  'Basic Information',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 10),

                // Category Dropdown
                const Text(
                  'Category *',
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 4),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: _decoration('Select Category'),
                  items: _categories.map((cat) {
                    return DropdownMenuItem<String>(
                      value: cat,
                      child: Text(
                        cat,
                        style: const TextStyle(fontSize: 9.5, color: websiteNavy),
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _selectedCategory = val;
                      });
                    }
                  },
                ),
                const SizedBox(height: 10),

                // Title / Product Name
                _field(
                  label: 'Product Title *',
                  controller: _productNameController,
                  hint: 'e.g. Siemens MAGNETOM Skyra 3T MRI Machine',
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Product title is required';
                    }
                    if (value.trim().length < 5) {
                      return 'Title must be at least 5 characters';
                    }
                    if (value.trim().length > 150) {
                      return 'Title cannot exceed 150 characters';
                    }
                    return null;
                  },
                ),

                Row(
                  children: [
                    Expanded(
                      child: _field(
                        label: 'Brand *',
                        controller: _brandController,
                        hint: 'e.g. Siemens',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _field(
                        label: 'Model *',
                        controller: _modelController,
                        hint: 'e.g. Skyra 3T',
                      ),
                    ),
                  ],
                ),

                Row(
                  children: [
                    Expanded(
                      child: _field(
                        label: 'Manufacturing Year',
                        controller: _yearController,
                        hint: 'e.g. 2021',
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value != null && value.trim().isNotEmpty) {
                            final y = int.tryParse(value.trim());
                            if (y == null || y < 1980 || y > DateTime.now().year) {
                              return 'Invalid year';
                            }
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _field(
                        label: 'Price (₹) *',
                        controller: _priceController,
                        hint: 'e.g. 12500000',
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Price is required';
                          }
                          final p = double.tryParse(value.replaceAll(',', '').trim());
                          if (p == null || p < 0) {
                            return 'Enter a valid price';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),

                const Text(
                  'Condition *',
                  style: TextStyle(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w600,
                    color: websiteNavy,
                  ),
                ),
                const SizedBox(height: 5),

                Row(
                  children: _conditions.map((c) => _conditionRadio(c)).toList(),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _field(
                        label: 'City *',
                        controller: _cityController,
                        hint: 'e.g. Mumbai',
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'State *',
                            style: TextStyle(
                              fontSize: 8.5,
                              fontWeight: FontWeight.w600,
                              color: websiteNavy,
                            ),
                          ),
                          const SizedBox(height: 4),
                          DropdownButtonFormField<String>(
                            value: _selectedState,
                            decoration: _decoration('State'),
                            items: _states.map((st) {
                              return DropdownMenuItem<String>(
                                value: st,
                                child: Text(
                                  st,
                                  style: const TextStyle(fontSize: 9.5, color: websiteNavy),
                                ),
                              );
                            }).toList(),
                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  _selectedState = val;
                                });
                              }
                            },
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),

                _field(
                  label: 'Description',
                  controller: _descriptionController,
                  hint: 'Provide details about condition, maintenance, accessories...',
                  maxLines: 4,
                  validator: (value) {
                    if (value != null && value.length > 3000) {
                      return 'Description cannot exceed 3000 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: websiteTeal,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: _isSaving
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text(
                            'Save Changes',
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
