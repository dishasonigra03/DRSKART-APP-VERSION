import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../screens/onboarding_complete_screen.dart';

class TermsPrivacyScreen extends StatefulWidget {
  const TermsPrivacyScreen({super.key});

  @override
  State<TermsPrivacyScreen> createState() =>
      _TermsPrivacyScreenState();
}

class _TermsPrivacyScreenState
    extends State<TermsPrivacyScreen> {
  bool accepted = false;
  String? acceptanceError;

  // UI-only policy content.
  void _showPolicyDialog(String title) {
    String content;

    switch (title) {
      case 'Terms & Conditions':
        content =
            'Welcome to DrsKart.\n\n'
            '1. Account Information\n'
            'Please provide accurate business and contact information '
            'when creating your account.\n\n'
            '2. Account Responsibility\n'
            'You are responsible for maintaining the confidentiality '
            'of your account information.\n\n'
            '3. Platform Usage\n'
            'Use DrsKart responsibly and provide accurate information '
            'about products and services.\n\n'
            '4. Updates\n'
            'These demo terms may be updated as the platform evolves.';
        break;

      case 'Privacy Policy':
        content =
            'Your Privacy on DrsKart\n\n'
            '1. Information\n'
            'Business and contact information may be used to support '
            'your account and platform experience.\n\n'
            '2. Data Protection\n'
            'Account information should be handled securely.\n\n'
            '3. Information Sharing\n'
            'Information sharing should follow the platform’s '
            'applicable privacy practices.\n\n'
            '4. Your Choices\n'
            'Please review the applicable privacy policy before '
            'providing personal or business information.';
        break;

      default:
        content =
            'Return & Refund Policy\n\n'
            '1. Eligibility\n'
            'Return eligibility depends on the applicable product '
            'and seller terms.\n\n'
            '2. Requests\n'
            'Customers should retain relevant order information '
            'when requesting a return or refund.\n\n'
            '3. Review\n'
            'Requests are subject to the applicable seller and '
            'platform policies.\n\n'
            'Note: This is sample UI content, not an official '
            'DrsKart policy.';
    }

    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: const BoxDecoration(
                    color: Color(0xFFEAF8F5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    color: websiteTeal,
                    size: 25,
                  ),
                ),

                const SizedBox(height: 14),

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),

                const SizedBox(height: 14),

                Flexible(
                  child: SingleChildScrollView(
                    child: Text(
                      content,
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.7,
                        color: drsLightText,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18),

                SizedBox(
                  width: double.infinity,
                  child: WebsiteBlueButton(
                    text: 'Close',
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _continue() {
    if (!accepted) {
      setState(() {
        acceptanceError =
            'Please accept the Terms & Conditions and Privacy Policy.';
      });
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const OnboardingCompleteScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
          ),
          child: Column(
            children: [
              const SizedBox(height: 25),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 25),

              const Text(
                'Terms & Privacy',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              const Text(
                'Please read and accept the terms to continue',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 22),

              _policyItem(
                Icons.description_outlined,
                'Terms & Conditions',
              ),

              _policyItem(
                Icons.lock_outline_rounded,
                'Privacy Policy',
              ),

              _policyItem(
                Icons.assignment_return_outlined,
                'Return & Refund Policy',
              ),

              const SizedBox(height: 16),

              // ACCEPTANCE CARD
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: accepted
                      ? const Color(0xFFEAF8F5)
                      : const Color(0xFFF7F9FA),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: accepted
                        ? websiteTeal
                        : const Color(0xFFE5E9EC),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: accepted,
                      activeColor: websiteNavy,
                      checkColor: Colors.white,
                      visualDensity: VisualDensity.compact,
                      onChanged: (value) {
                        setState(() {
                          accepted = value ?? false;
                          acceptanceError = null;
                        });
                      },
                    ),

                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(top: 10),
                        child: Text(
                          'I have read and agree to the Terms & Conditions and Privacy Policy.',
                          style: TextStyle(
                            fontSize: 10,
                            height: 1.5,
                            color: drsNavy,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              if (acceptanceError != null) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    acceptanceError!,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.red,
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 22),

              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: 'Accept & Continue',
                  onPressed: accepted ? _continue : null,
                ),
              ),

              const SizedBox(height: 18),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.verified_user_outlined,
                    size: 14,
                    color: websiteTeal,
                  ),
                  SizedBox(width: 6),
                  Text(
                    'Your information matters to us',
                    style: TextStyle(
                      fontSize: 9,
                      color: drsLightText,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }

  Widget _policyItem(
    IconData icon,
    String title,
  ) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(7),
        onTap: () => _showPolicyDialog(title),
        child: Container(
          height: 48,
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFF7F9FA),
            borderRadius: BorderRadius.circular(7),
            border: Border.all(
              color: const Color(0xFFE5E9EC),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 18,
                color: websiteTeal,
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: drsNavy,
                  ),
                ),
              ),

              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: drsLightText,
              ),
            ],
          ),
        ),
      ),
    );
  }
}