import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import '../screens/account_type_screen.dart';

class IntroductionScreen extends StatelessWidget {
  const IntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 38),

              const DrsKartLogo(
                width: 125,
              ),

              const SizedBox(height: 16),

              const Text(
                'Welcome to DrsKart',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 42),

              const Text(
                "India's Most Trusted\n"
                "Healthcare\n"
                "Marketplace",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  height: 1.18,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const Spacer(),

              _buildPoint(
                "Buy & Sell medical equipment easily and securely",
              ),

              const SizedBox(height: 18),

              _buildPoint(
                "Trusted by verified hospitals and sellers across India",
              ),

              const SizedBox(height: 18),

              _buildPoint(
                "100% secure transactions and data protection",
              ),

              const SizedBox(height: 18),

              _buildPoint(
                "Pan India delivery fast & reliable",
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: WebsiteBlueButton(
                  text: 'Continue',
                  onPressed: () {
                    // INTRODUCTION -> ACCOUNT TYPE
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const AccountTypeScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 68),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPoint(String text) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Text(
            '✓',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: websiteTeal,
            ),
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: drsNavy,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }
}