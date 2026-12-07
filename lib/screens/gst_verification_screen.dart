import 'dart:async';

import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../onboarding/delivery_preferences_screen.dart';

// ==================================================
// GST VERIFICATION SCREEN
// ==================================================

class GstVerificationScreen extends StatefulWidget {
  const GstVerificationScreen({super.key});

  @override
  State<GstVerificationScreen> createState() =>
      _GstVerificationScreenState();
}

class _GstVerificationScreenState
    extends State<GstVerificationScreen> {
  final TextEditingController gstController =
      TextEditingController();

  final FocusNode gstFocusNode = FocusNode();

  String? gstError;
  bool isVerifying = false;

  // UI-only demo GST number.
  static const String demoGst = '22AAAAA0000A1ZS';

  // Standard Indian GSTIN format.
  static final RegExp gstPattern = RegExp(
    r'^[0-9]{2}[A-Z]{5}[0-9]{4}[A-Z][1-9A-Z]Z[0-9A-Z]$',
  );

  @override
  void dispose() {
    gstController.dispose();
    gstFocusNode.dispose();
    super.dispose();
  }

  // ==================================================
  // GST VALIDATION
  // ==================================================

  bool _validateGst() {
    final gst = gstController.text.trim().toUpperCase();

    if (gst.isEmpty) {
      setState(() {
        gstError = 'Please enter your GST number.';
      });
      return false;
    }

    if (!gstPattern.hasMatch(gst)) {
      setState(() {
        gstError =
            'Enter a valid 15-character GST number.';
      });
      return false;
    }

    setState(() {
      gstError = null;
    });

    return true;
  }

  // ==================================================
  // GST INPUT HANDLING
  // ==================================================

  void _onGstChanged(String value) {
    final uppercaseValue = value.toUpperCase();

    if (uppercaseValue != value) {
      gstController.value = TextEditingValue(
        text: uppercaseValue,
        selection: TextSelection.collapsed(
          offset: uppercaseValue.length,
        ),
      );
    }

    if (gstError != null) {
      setState(() {
        gstError = null;
      });
    }
  }

  // ==================================================
  // UI-ONLY GST VERIFICATION
  // ==================================================

  Future<void> _verifyGst() async {
    if (isVerifying) return;

    FocusScope.of(context).unfocus();

    if (!_validateGst()) return;

    setState(() {
      isVerifying = true;
    });

    // Simulate verification processing.
    unawaited(
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const GstLoadingScreen(),
        ),
      ),
    );

    await Future<void>.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    // The demo GSTIN is the only successful value.
    final isSuccess =
        gstController.text.trim().toUpperCase() == demoGst;

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) {
          if (isSuccess) {
            return const GstSuccessScreen();
          }

          return GstFailureScreen(
            onRetry: () {
              Navigator.of(context).pop();
            },
          );
        },
      ),
    );

    if (mounted) {
      setState(() {
        isVerifying = false;
      });
    }
  }

  // ==================================================
  // MAIN UI
  // ==================================================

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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const Center(
                child: DrsKartLogo(
                  width: 145,
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'GST Verification',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),
              ),

              const SizedBox(height: 6),

              const Center(
                child: Text(
                  'Enter your GST number to verify your business',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: drsLightText,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const Divider(),

              const SizedBox(height: 18),

              const Text(
                'GST Number',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 6),

              // GST INPUT
              TextField(
                controller: gstController,
                focusNode: gstFocusNode,
                enabled: !isVerifying,
                textCapitalization: TextCapitalization.characters,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                maxLength: 15,
                onChanged: _onGstChanged,
                style: const TextStyle(
                  fontSize: 11,
                  color: drsNavy,
                  letterSpacing: 0.5,
                ),
                decoration: InputDecoration(
                  hintText: '22AAAAA0000A1ZS',
                  hintStyle: const TextStyle(
                    fontSize: 11,
                    color: drsLightText,
                  ),
                  counterText: '',
                  prefixIcon: const Icon(
                    Icons.receipt_long_outlined,
                    size: 18,
                    color: websiteTeal,
                  ),
                  suffixIcon: gstController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            gstController.clear();
                            setState(() {
                              gstError = null;
                            });
                          },
                          icon: const Icon(
                            Icons.close_rounded,
                            size: 17,
                            color: drsLightText,
                          ),
                        )
                      : null,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  errorText: gstError,
                  errorStyle: const TextStyle(
                    fontSize: 10,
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
                      color: gstError != null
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

              const SizedBox(height: 17),

              // INFORMATION CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF8F5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFC6E9DF),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 17,
                      color: Color(0xFF6685A0),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'We use GST details to verify your business '
                        'and build trust on DrsKart.',
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.5,
                          color: websiteTeal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // VERIFY BUTTON
              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: isVerifying
                      ? 'Verifying...'
                      : 'Verify GST',
                  onPressed: _verifyGst,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// GST LOADING SCREEN
// ==================================================

class GstLoadingScreen extends StatelessWidget {
  const GstLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const DrsKartLogo(width: 145),

                const SizedBox(height: 45),

                Container(
                  width: 70,
                  height: 70,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFFEAF8F5),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(20),
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: websiteTeal,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Verifying GST...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),

                const SizedBox(height: 9),

                const Text(
                  'Please wait while we check your business details.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.5,
                    color: drsLightText,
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

// ==================================================
// GST SUCCESS SCREEN
// ==================================================

class GstSuccessScreen extends StatelessWidget {
  const GstSuccessScreen({super.key});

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

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 82,
                height: 82,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE2F6ED),
                ),
                child: const Icon(
                  Icons.verified_rounded,
                  size: 47,
                  color: Color(0xFF20A574),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'GST Verified!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Your GST details have been verified successfully. '
                'You are one step closer to completing your DrsKart profile.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.6,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF8F5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      color: websiteTeal,
                      size: 20,
                    ),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'GST verification completed successfully.',
                        style: TextStyle(
                          fontSize: 10,
                          color: websiteTeal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: 'Continue',
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const DeliveryPreferencesScreen(),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// GST FAILURE SCREEN
// ==================================================

class GstFailureScreen extends StatelessWidget {
  final VoidCallback onRetry;

  const GstFailureScreen({
    super.key,
    required this.onRetry,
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
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 82,
                height: 82,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFFEEEE),
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  size: 47,
                  color: Colors.redAccent,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Verification Failed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'We could not verify the GST number provided. '
                'Please check your details and try again.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  height: 1.6,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3F3),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFFFDADA),
                  ),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 18,
                      color: Colors.redAccent,
                    ),
                    SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        'For this UI demo, only the sample GST '
                        'number is accepted.',
                        style: TextStyle(
                          fontSize: 10,
                          height: 1.5,
                          color: Colors.redAccent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: WebsiteBlueButton(
                  text: 'Try Again',
                  onPressed: onRetry,
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}