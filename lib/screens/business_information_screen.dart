import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../onboarding/location_setup_screen.dart';

class BusinessInformationScreen extends StatefulWidget {
  const BusinessInformationScreen({super.key});

  @override
  State<BusinessInformationScreen> createState() =>
      _BusinessInformationScreenState();
}

class _BusinessInformationScreenState
    extends State<BusinessInformationScreen> {
  final businessNameController =
      TextEditingController();

  final addressController =
      TextEditingController();

  final pincodeController =
      TextEditingController();

  @override
  void dispose() {
    businessNameController.dispose();
    addressController.dispose();
    pincodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              Center(
                child: const DrsKartLogo(
                  width: 145,
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Business Information',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                        FontWeight.w700,
                    color: drsNavy,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              const Center(
                child: Text(
                  'Enter your business details',
                  style: TextStyle(
                    fontSize: 11,
                    color: drsLightText,
                  ),
                ),
              ),

              const SizedBox(height: 13),

              const Divider(
                color:
                    Color(0xFFE7E7E7),
              ),

              const SizedBox(height: 17),

              _label('Business Type'),

              const SizedBox(height: 6),

              DropdownButtonFormField<String>(
                decoration:
                    const InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border:
                      OutlineInputBorder(
                    borderSide:
                        BorderSide(
                      color: drsBorder,
                    ),
                  ),
                  enabledBorder:
                      OutlineInputBorder(
                    borderSide:
                        BorderSide(
                      color: drsBorder,
                    ),
                  ),
                  focusedBorder:
                      OutlineInputBorder(
                    borderSide:
                        BorderSide(
                      color: drsBorder,
                    ),
                  ),
                ),
                hint: const Text(
                  'Select business type',
                  style: TextStyle(
                    fontSize: 12,
                    color: drsLightText,
                  ),
                ),
                items: const [
                  DropdownMenuItem<String>(
                    value: 'Seller',
                    child: Text(
                      'Seller',
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Dealer',
                    child: Text(
                      'Dealer',
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Manufacturer',
                    child: Text(
                      'Manufacturer',
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),
                  DropdownMenuItem<String>(
                    value: 'Hospital',
                    child: Text(
                      'Hospital',
                      style: TextStyle(
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
                onChanged: (_) {},
              ),

              const SizedBox(height: 13),

              _label('Business Name'),

              const SizedBox(height: 6),

              DrsKartTextField(
                hintText:
                    'Enter business name',
                controller:
                    businessNameController,
              ),

              const SizedBox(height: 13),

              _label('Business Address'),

              const SizedBox(height: 6),

              DrsKartTextField(
                hintText:
                    'Enter business address',
                controller:
                    addressController,
                maxLines: 2,
              ),

              const SizedBox(height: 13),

              _label('Pincode'),

              const SizedBox(height: 6),

              DrsKartTextField(
                hintText: 'Enter pincode',
                controller:
                    pincodeController,
                keyboardType:
                    TextInputType.number,
              ),

              const SizedBox(height: 17),

              // BUSINESS INFORMATION
              // -> LOCATION SETUP
              WebsiteBlueButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const LocationSetupScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 10,
        fontWeight:
            FontWeight.w600,
        color: drsNavy,
      ),
    );
  }
}