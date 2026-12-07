import 'package:flutter/material.dart';

import '../core/api_client.dart';
import '../services/auth_service.dart';
import '../services/session_manager.dart';
import '../widgets/drskart_widgets.dart';
import '../website/website_widgets.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key});

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController ageController;
  late final TextEditingController locationController;
  late final TextEditingController companyController;
  late final TextEditingController bioController;

  String? _selectedProfession;
  bool _isSubmitting = false;
  String? _serverError;

  final List<String> _professions = const [
    'Doctor',
    'Clinic Owner',
    'Hospital Management',
    'Dealer',
    'Just To Explore',
  ];

  @override
  void initState() {
    super.initState();
    final user = SessionManager.currentUser;

    firstNameController = TextEditingController(text: user?.firstName ?? '');
    lastNameController = TextEditingController(text: user?.lastName ?? '');
    ageController = TextEditingController(
      text: user?.age != null ? user!.age.toString() : '30',
    );
    locationController = TextEditingController(text: user?.location ?? '');
    companyController = TextEditingController(text: user?.companyName ?? '');
    bioController = TextEditingController(text: user?.bio ?? '');

    if (user?.profession != null && user!.profession!.isNotEmpty) {
      final match = _professions.firstWhere(
        (p) => p.toLowerCase() == user.profession!.toLowerCase(),
        orElse: () => '',
      );
      if (match.isNotEmpty) {
        _selectedProfession = match;
      }
    }
    _selectedProfession ??= 'Doctor';
  }

  @override
  void dispose() {
    firstNameController.dispose();
    lastNameController.dispose();
    ageController.dispose();
    locationController.dispose();
    companyController.dispose();
    bioController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate() || _isSubmitting) return;

    final ageNum = int.tryParse(ageController.text.trim());
    if (ageNum == null || ageNum < 18 || ageNum > 120) {
      setState(() {
        _serverError = 'Age must be a valid number between 18 and 120';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _serverError = null;
    });

    try {
      await AuthService.updateProfile(
        firstName: firstNameController.text.trim(),
        lastName: lastNameController.text.trim(),
        age: ageNum,
        profession: _selectedProfession,
        location: locationController.text.trim(),
        companyName: companyController.text.trim(),
        bio: bioController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: websiteTeal,
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pop(context, true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _serverError = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _serverError = 'Failed to update profile: ${e.toString()}';
      });
    }
  }

  Widget _label(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: drsNavy,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = SessionManager.currentUser;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: drsNavy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Personal Details',
          style: TextStyle(
            color: drsNavy,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Avatar
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: const BoxDecoration(
                          color: Color(0xFFD8E9FF),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          (user?.displayName.isNotEmpty == true)
                              ? user!.displayName.substring(0, 1).toUpperCase()
                              : 'U',
                          style: const TextStyle(
                            color: Color(0xFF1E5CC8),
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        user?.email ?? user?.phone ?? 'Active User',
                        style: const TextStyle(
                          fontSize: 12,
                          color: drsLightText,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                if (_serverError != null) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Text(
                      _serverError!,
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ),
                ],

                // First Name & Last Name in row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('First Name *'),
                          DrsKartTextField(
                            hintText: 'First name',
                            controller: firstNameController,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Last Name *'),
                          DrsKartTextField(
                            hintText: 'Surname',
                            controller: lastNameController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Profession Dropdown
                _label('Profession / Role *'),
                DropdownButtonFormField<String>(
                  value: _selectedProfession,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down_rounded, color: drsLightText),
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                    filled: true,
                    fillColor: const Color(0xFFF7F9FB),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE1E7EA)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE1E7EA)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: websiteTeal, width: 1.5),
                    ),
                  ),
                  items: _professions
                      .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedProfession = val);
                  },
                ),

                const SizedBox(height: 16),

                // Age & Location in row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 100,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('Age *'),
                          DrsKartTextField(
                            hintText: 'e.g. 32',
                            controller: ageController,
                            keyboardType: TextInputType.number,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _label('City / Location *'),
                          DrsKartTextField(
                            hintText: 'e.g. Mumbai, Delhi',
                            controller: locationController,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Hospital / Company Name
                _label('Hospital / Clinic / Organization *'),
                DrsKartTextField(
                  hintText: 'e.g. Apollo Hospital / City Dental Clinic',
                  controller: companyController,
                ),

                const SizedBox(height: 16),

                // Bio
                _label('About / Short Bio *'),
                DrsKartTextField(
                  hintText: 'Briefly describe your specialization or facility...',
                  controller: bioController,
                  maxLines: 3,
                ),

                const SizedBox(height: 28),

                // Save Button
                WebsiteBlueButton(
                  text: _isSubmitting ? 'Saving changes...' : 'Save Profile',
                  onPressed: _isSubmitting ? null : _saveProfile,
                ),

                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
