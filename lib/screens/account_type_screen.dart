import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'business_information_screen.dart';

class AccountTypeScreen extends StatefulWidget {
  const AccountTypeScreen({super.key});

  @override
  State<AccountTypeScreen> createState() =>
      _AccountTypeScreenState();
}

class _AccountTypeScreenState
    extends State<AccountTypeScreen> {
  String? selectedType;

  final types = [
    ['Buyer', 'Buy medical equipment'],
    ['Seller', 'Sell medical equipment'],
    ['Hospital', 'Hospitals & Healthcare'],
    ['Dealer', 'Distributors & Dealers'],
    ['Manufacturer', 'Manufacturers & Brands'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 28),

              const Text(
                'Choose Account Type',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Select the option that best\ndescribes you',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 22),

              ...types.map(
                (type) => _accountType(
                  title: type[0],
                  subtitle: type[1],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _accountType({
    required String title,
    required String subtitle,
  }) {
    final selected = selectedType == title;

    // Account type icons
    IconData accountIcon;

    switch (title) {
      case 'Buyer':
        accountIcon = Icons.shopping_cart_outlined;
        break;
      case 'Seller':
        accountIcon = Icons.storefront_outlined;
        break;
      case 'Hospital':
        accountIcon = Icons.local_hospital_outlined;
        break;
      case 'Dealer':
        accountIcon = Icons.business_outlined;
        break;
      case 'Manufacturer':
        accountIcon = Icons.factory_outlined;
        break;
      default:
        accountIcon = Icons.business_center_outlined;
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedType = title;
        });

        // ACCOUNT TYPE -> BUSINESS INFORMATION
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                const BusinessInformationScreen(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 51,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          border: Border.all(
            color: drsBorder,
          ),
          borderRadius: BorderRadius.circular(7),
        ),
        child: Row(
          children: [
            // ACCOUNT TYPE ICON
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFE0E0E0),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                accountIcon,
                size: 21,
                color: websiteTeal,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: drsNavy,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 9,
                      color: drsLightText,
                    ),
                  ),
                ],
              ),
            ),

            Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: drsNavy,
                ),
              ),
              child: selected
                  ? const Center(
                      child: CircleAvatar(
                        radius: 6,
                        backgroundColor: drsNavy,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}