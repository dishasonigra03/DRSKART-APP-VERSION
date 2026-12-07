import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'product_interests_screen.dart';

class LocationSetupScreen extends StatefulWidget {
  const LocationSetupScreen({super.key});

  @override
  State<LocationSetupScreen> createState() =>
      _LocationSetupScreenState();
}

class _LocationSetupScreenState
    extends State<LocationSetupScreen> {
  final TextEditingController countryController =
      TextEditingController();

  final TextEditingController stateController =
      TextEditingController();

  final TextEditingController cityController =
      TextEditingController();

  final TextEditingController pincodeController =
      TextEditingController();

  String? selectedCountry;
  String? selectedState;
  String? selectedCity;

  String? countryError;
  String? stateError;
  String? cityError;
  String? pincodeError;

  bool isDetectingLocation = false;

  final List<String> countries = [
    'India',
    'United States',
    'United Kingdom',
    'Canada',
    'Australia',
  ];

  final Map<String, List<String>> statesByCountry = {
    'India': [
      'Maharashtra',
      'Delhi',
      'Karnataka',
      'Tamil Nadu',
      'Gujarat',
      'Rajasthan',
      'Uttar Pradesh',
      'West Bengal',
      'Telangana',
      'Kerala',
    ],
    'United States': [
      'California',
      'Texas',
      'Florida',
      'New York',
    ],
    'United Kingdom': [
      'England',
      'Scotland',
      'Wales',
      'Northern Ireland',
    ],
    'Canada': [
      'Ontario',
      'Quebec',
      'British Columbia',
      'Alberta',
    ],
    'Australia': [
      'New South Wales',
      'Victoria',
      'Queensland',
      'Western Australia',
    ],
  };

  final Map<String, List<String>> citiesByState = {
    'Maharashtra': [
      'Mumbai',
      'Pune',
      'Nagpur',
      'Nashik',
      'Thane',
    ],
    'Delhi': [
      'New Delhi',
      'Dwarka',
      'Rohini',
    ],
    'Karnataka': [
      'Bengaluru',
      'Mysuru',
      'Mangaluru',
    ],
    'Tamil Nadu': [
      'Chennai',
      'Coimbatore',
      'Madurai',
    ],
    'Gujarat': [
      'Ahmedabad',
      'Surat',
      'Vadodara',
    ],
    'Rajasthan': [
      'Jaipur',
      'Jodhpur',
      'Udaipur',
    ],
    'Uttar Pradesh': [
      'Lucknow',
      'Kanpur',
      'Varanasi',
    ],
    'West Bengal': [
      'Kolkata',
      'Howrah',
      'Durgapur',
    ],
    'Telangana': [
      'Hyderabad',
      'Warangal',
    ],
    'Kerala': [
      'Kochi',
      'Thiruvananthapuram',
      'Kozhikode',
    ],
    'California': [
      'Los Angeles',
      'San Francisco',
      'San Diego',
    ],
    'Texas': [
      'Houston',
      'Austin',
      'Dallas',
    ],
    'Florida': [
      'Miami',
      'Orlando',
      'Tampa',
    ],
    'New York': [
      'New York City',
      'Buffalo',
      'Albany',
    ],
    'England': [
      'London',
      'Manchester',
      'Birmingham',
    ],
    'Scotland': [
      'Edinburgh',
      'Glasgow',
    ],
    'Wales': [
      'Cardiff',
      'Swansea',
    ],
    'Northern Ireland': [
      'Belfast',
    ],
    'Ontario': [
      'Toronto',
      'Ottawa',
      'Hamilton',
    ],
    'Quebec': [
      'Montreal',
      'Quebec City',
    ],
    'British Columbia': [
      'Vancouver',
      'Victoria',
    ],
    'Alberta': [
      'Calgary',
      'Edmonton',
    ],
    'New South Wales': [
      'Sydney',
      'Newcastle',
    ],
    'Victoria': [
      'Melbourne',
      'Geelong',
    ],
    'Queensland': [
      'Brisbane',
      'Gold Coast',
    ],
    'Western Australia': [
      'Perth',
      'Bunbury',
    ],
  };

  List<String> get availableStates =>
      statesByCountry[selectedCountry] ?? [];

  List<String> get availableCities =>
      citiesByState[selectedState] ?? [];

  bool get isIndianLocation =>
      selectedCountry == 'India';

  @override
  void dispose() {
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    pincodeController.dispose();
    super.dispose();
  }

  // ==================================================
  // COUNTRY SELECTION
  // ==================================================

  void _onCountryChanged(String? value) {
    if (value == null) return;

    setState(() {
      selectedCountry = value;
      countryController.text = value;

      selectedState = null;
      stateController.clear();

      selectedCity = null;
      cityController.clear();

      pincodeController.clear();

      countryError = null;
      stateError = null;
      cityError = null;
      pincodeError = null;
    });
  }

  // ==================================================
  // STATE SELECTION
  // ==================================================

  void _onStateChanged(String? value) {
    if (value == null) return;

    setState(() {
      selectedState = value;
      stateController.text = value;

      selectedCity = null;
      cityController.clear();

      stateError = null;
      cityError = null;
    });
  }

  // ==================================================
  // CITY SELECTION
  // ==================================================

  void _onCityChanged(String? value) {
    if (value == null) return;

    setState(() {
      selectedCity = value;
      cityController.text = value;
      cityError = null;
    });
  }

  // ==================================================
  // UI-ONLY LOCATION DETECTION
  // ==================================================

  Future<void> _detectLocation() async {
    if (isDetectingLocation) return;

    setState(() {
      isDetectingLocation = true;
    });

    await Future<void>.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    setState(() {
      isDetectingLocation = false;

      // Demo location values.
      selectedCountry = 'India';
      countryController.text = 'India';

      selectedState = 'Maharashtra';
      stateController.text = 'Maharashtra';

      selectedCity = 'Mumbai';
      cityController.text = 'Mumbai';

      // Demo Mumbai pincode.
      pincodeController.text = '400001';

      countryError = null;
      stateError = null;
      cityError = null;
      pincodeError = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'location and pincode filled successfully.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // ==================================================
  // VALIDATION
  // ==================================================

  bool _validateFields() {
    FocusScope.of(context).unfocus();

    setState(() {
      countryError = selectedCountry == null
          ? 'Please select a country.'
          : null;

      stateError = selectedState == null
          ? 'Please select a state.'
          : null;

      cityError = selectedCity == null
          ? 'Please select a city.'
          : null;

      final pincode = pincodeController.text.trim();

      if (pincode.isEmpty) {
        pincodeError = 'Please enter your pincode.';
      } else if (isIndianLocation &&
          !RegExp(r'^[1-9][0-9]{5}$').hasMatch(pincode)) {
        pincodeError =
            'Enter a valid 6-digit Indian pincode.';
      } else if (!isIndianLocation &&
          !RegExp(r'^[a-zA-Z0-9 -]{3,10}$')
              .hasMatch(pincode)) {
        pincodeError = 'Please enter a valid postal code.';
      } else {
        pincodeError = null;
      }
    });

    return countryError == null &&
        stateError == null &&
        cityError == null &&
        pincodeError == null;
  }

  // ==================================================
  // CONTINUE
  // ==================================================

  void _continue() {
    if (!_validateFields()) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProductInterestsScreen(),
      ),
    );
  }

  // ==================================================
  // SCREEN UI
  // ==================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(
                width: 125,
              ),

              const SizedBox(height: 15),

              const Text(
                'Location Setup',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Where is your business located?',
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                height: 1,
                color: const Color(0xFFE5E9ED),
              ),

              const SizedBox(height: 12),

              // DETECT LOCATION BUTTON
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  onPressed: isDetectingLocation
                      ? null
                      : _detectLocation,
                  icon: isDetectingLocation
                      ? const SizedBox(
                          width: 15,
                          height: 15,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: websiteTeal,
                          ),
                        )
                      : const Icon(
                          Icons.my_location_rounded,
                          size: 16,
                        ),
                  label: Text(
                    isDetectingLocation
                        ? 'Detecting location...'
                        : 'Detect My Location',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: websiteTeal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 6),

              // COUNTRY
              _dropdownField(
                title: 'Country',
                hint: 'Select your country',
                icon: Icons.public_rounded,
                value: selectedCountry,
                items: countries,
                errorText: countryError,
                onChanged: _onCountryChanged,
              ),

              // STATE
              _dropdownField(
                title: 'State',
                hint: selectedCountry == null
                    ? 'Select country first'
                    : 'Select your state',
                icon: Icons.map_outlined,
                value: selectedState,
                items: availableStates,
                errorText: stateError,
                enabled: selectedCountry != null,
                onChanged: _onStateChanged,
              ),

              // CITY
              _dropdownField(
                title: 'City',
                hint: selectedState == null
                    ? 'Select state first'
                    : 'Select your city',
                icon: Icons.location_city_outlined,
                value: selectedCity,
                items: availableCities,
                errorText: cityError,
                enabled: selectedState != null,
                onChanged: _onCityChanged,
              ),

              // PINCODE
              _field(
                title: isIndianLocation
                    ? 'Pincode'
                    : 'Postal Code',
                hint: isIndianLocation
                    ? 'e.g. 400001'
                    : 'Enter postal code',
                icon: Icons.markunread_mailbox_outlined,
                controller: pincodeController,
                errorText: pincodeError,
                keyboardType: isIndianLocation
                    ? TextInputType.number
                    : TextInputType.text,
                maxLength: isIndianLocation ? 6 : 10,
                onChanged: (_) {
                  if (pincodeError != null) {
                    setState(() {
                      pincodeError = null;
                    });
                  }
                },
              ),

              // CONTINUE DIRECTLY BELOW PINCODE
              const SizedBox(height: 8),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: WebsiteBlueButton(
                  text: 'Continue',
                  onPressed: _continue,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ==================================================
  // DROPDOWN FIELD
  // ==================================================

  Widget _dropdownField({
    required String title,
    required String hint,
    required IconData icon,
    required List<String> items,
    required ValueChanged<String?> onChanged,
    String? value,
    String? errorText,
    bool enabled = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: drsNavy,
            ),
          ),

          const SizedBox(height: 5),

          SizedBox(
            height: 40,
            child: DropdownButtonFormField<String>(
              value: value,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: drsLightText,
                size: 20,
              ),
              style: const TextStyle(
                fontSize: 11,
                color: drsNavy,
              ),
              decoration: InputDecoration(
                prefixIcon: Icon(
                  icon,
                  size: 17,
                  color: websiteTeal,
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 35,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(
                    color: drsBorder,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(
                    color: errorText != null
                        ? Colors.red
                        : drsBorder,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(
                    color: drsNavy,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(
                    color: drsBorder,
                  ),
                ),
                errorText: errorText,
                errorStyle: const TextStyle(
                  fontSize: 9,
                  height: 0.8,
                ),
              ),
              hint: Text(
                hint,
                style: const TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),
              items: items
                  .map(
                    (item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: enabled ? onChanged : null,
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // PINCODE FIELD
  // ==================================================

  Widget _field({
    required String title,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    String? errorText,
    TextInputType? keyboardType,
    int? maxLength,
    ValueChanged<String>? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: drsNavy,
            ),
          ),

          const SizedBox(height: 5),

          SizedBox(
            height: 40,
            child: TextField(
              controller: controller,
              keyboardType: keyboardType,
              maxLength: maxLength,
              textInputAction: TextInputAction.done,
              onChanged: onChanged,
              style: const TextStyle(
                fontSize: 11,
                color: drsNavy,
              ),
              decoration: InputDecoration(
                counterText: '',
                prefixIcon: Icon(
                  icon,
                  size: 17,
                  color: websiteTeal,
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 35,
                ),
                hintText: hint,
                hintStyle: const TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                errorText: errorText,
                errorStyle: const TextStyle(
                  fontSize: 9,
                  height: 0.8,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(
                    color: drsBorder,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: BorderSide(
                    color: errorText != null
                        ? Colors.red
                        : drsBorder,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(7),
                  borderSide: const BorderSide(
                    color: drsNavy,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}