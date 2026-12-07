import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'terms_privacy_screen.dart';

class AuthenticationSuccessScreen
    extends StatelessWidget {
  const AuthenticationSuccessScreen({
    super.key,
  });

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
              const SizedBox(height: 30),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 35),

              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE8F6F1),
                ),
                child: const Center(
                  child: Text(
                    '✅',
                    style: TextStyle(
                      fontSize: 38,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Account Created\nSuccessfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Welcome to DrsKart. Your account has been\ncreated successfully.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const Spacer(),

              DrsKartButton(
                text: 'Go to Dashboard',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const TermsPrivacyScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 35),
            ],
          ),
        ),
      ),
    );
  }
}