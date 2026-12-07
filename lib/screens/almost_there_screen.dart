
import 'package:drskart/website/home_screen.dart';
import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../core/api_client.dart';
import '../services/auth_service.dart';
import '../services/session_manager.dart';

const Color almostNavy = Color(0xFF12345B);
const Color almostBlue = Color(0xFF0869A5);
const Color almostBackground = Color(0xFFF4F7FB);
const Color almostBorder = Color(0xFFE1E7EA);
const Color almostGrey = Color(0xFF71849A);

class AlmostThereScreen extends StatefulWidget {
  const AlmostThereScreen({super.key});

  @override
  State<AlmostThereScreen> createState() => _AlmostThereScreenState();
}

class _AlmostThereScreenState extends State<AlmostThereScreen> {
  final _formKey = GlobalKey<FormState>();

  String? _selectedRole;
  String? _selectedLocation;
  final TextEditingController _customLocationController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  final List<String> _roles = const [
    'Doctor',
    'Clinic Owner',
    'Hospital Management',
    'Dealer',
    'Just To Explore',
  ];

  final List<String> _locations = const [
    'Mumbai',
    'Navi Mumbai',
    'Thane',
    'Pune',
    'Delhi',
    'Bengaluru',
    'Hyderabad',
    'Chennai',
    'Kolkata',
    'Ahmedabad',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    final user = SessionManager.currentUser;
    if (user != null) {
      if (user.profession != null && user.profession!.isNotEmpty) {
        final match = _roles.firstWhere(
          (r) => r.toLowerCase() == user.profession!.toLowerCase(),
          orElse: () => '',
        );
        if (match.isNotEmpty) _selectedRole = match;
      }
      if (user.location != null && user.location!.isNotEmpty) {
        if (_locations.contains(user.location)) {
          _selectedLocation = user.location;
        } else {
          _selectedLocation = 'Other';
          _customLocationController.text = user.location!;
        }
      }
    }
  }

  @override
  void dispose() {
    _customLocationController.dispose();
    super.dispose();
  }

  Future<void> _completeSetup() async {
    if (!_formKey.currentState!.validate() || _isLoading) return;

    final finalLocation = (_selectedLocation == 'Other' && _customLocationController.text.trim().isNotEmpty)
        ? _customLocationController.text.trim()
        : _selectedLocation;

    if (finalLocation == null || finalLocation.isEmpty) {
      setState(() => _errorMessage = 'Please specify your location');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await AuthService.updateProfile(
        profession: _selectedRole,
        location: finalLocation,
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
        ),
        (route) => false,
      );
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = e.message;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to save details: ${e.toString()}';
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: almostBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 28,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 450),
              child: Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: almostBorder),
                  boxShadow: [
                    BoxShadow(
                      color: almostNavy.withValues(alpha: 0.05),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(
                        child: Image.asset(
                          'assets/images/drskart_logo.jpg',
                          width: 170,
                          height: 70,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => const Text(
                            'DrsKart',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: almostNavy,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Almost There!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                          color: almostNavy,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Tell us a bit about yourself so we can personalize your experience. ',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: almostGrey,
                        ),
                      ),
                      const SizedBox(height: 30),

                      const Text(
                        'Profession / Role',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: almostNavy,
                        ),
                      ),
                      const SizedBox(height: 9),
                      DropdownButtonFormField<String>(
                        value: _selectedRole,
                        isExpanded: true,
                        hint: const Text('Select your profession'),
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: almostGrey,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.person_outline,
                            color: almostGrey,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 15,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: almostBorder),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: almostBlue,
                              width: 1.5,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: Colors.red),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Colors.red,
                              width: 1.5,
                            ),
                          ),
                        ),
                        items: _roles
                            .map(
                              (role) => DropdownMenuItem<String>(
                                value: role,
                                child: Text(
                                  role,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedRole = value);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select your role.';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 22),
                      const Text(
                        'City / Location',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: almostNavy,
                        ),
                      ),
                      const SizedBox(height: 9),
                      DropdownButtonFormField<String>(
                        value: _selectedLocation,
                        isExpanded: true,
                        hint: const Text('Choose your location'),
                        icon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: almostGrey,
                        ),
                        decoration: InputDecoration(
                          prefixIcon: const Icon(
                            Icons.location_on_outlined,
                            color: almostGrey,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 15,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: almostBorder),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: almostBlue,
                              width: 1.5,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide:
                                const BorderSide(color: Colors.red),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(
                              color: Colors.red,
                              width: 1.5,
                            ),
                          ),
                        ),
                        items: _locations
                            .map(
                              (location) => DropdownMenuItem<String>(
                                value: location,
                                child: Text(location),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedLocation = value);
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please select your location.';
                          }
                          return null;
                        },
                      ),

                      if (_selectedLocation == 'Other') ...[
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _customLocationController,
                          decoration: InputDecoration(
                            hintText: 'Enter your city / location',
                            prefixIcon: const Icon(
                              Icons.edit_location_alt_outlined,
                              color: almostGrey,
                            ),
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 15,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(color: almostBorder),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: almostBlue,
                                width: 1.5,
                              ),
                            ),
                          ),
                          validator: (value) {
                            if (_selectedLocation == 'Other' && (value == null || value.trim().isEmpty)) {
                              return 'Please enter your city';
                            }
                            return null;
                          },
                        ),
                      ],

                      if (_errorMessage != null) ...[
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 13,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],

                      const SizedBox(height: 24),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _completeSetup,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: websiteNavy,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Text(
                                  'Complete Registration',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'By Continuing, you agree to DrsKart Terms of Service & Privacy Policy',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: almostGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
