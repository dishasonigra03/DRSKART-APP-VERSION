import 'dart:async';

import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'notification_preferences_screen.dart';
import 'package:drskart/website/website_widgets.dart';

// ==================================================
// EMAIL VERIFICATION SCREEN
// UI-ONLY DEMO - NO BACKEND REQUIRED
// ==================================================

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({super.key});

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState
    extends State<EmailVerificationScreen> {
  bool _isResending = false;

  Future<void> _resendEmail() async {
    if (_isResending) return;

    setState(() {
      _isResending = true;
    });

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const EmailLoadingScreen(
          message: 'Sending verification email...',
        ),
      ),
    );

    if (!mounted) return;

    setState(() {
      _isResending = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Verification email sent successfully!',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _openEmailDemo() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmailAppDemoScreen(
          onVerified: _showSuccess,
        ),
      ),
    );
  }

  void _showSuccess() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmailVerificationSuccessScreen(
          onContinue: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const NotificationPreferencesScreen(),
              ),
              (route) => false,
            );
          },
        ),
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
              const SizedBox(height: 20),

              // Back Button
              const DrsKartBackButton(),

              // DrsKart Logo
              const DrsKartLogo(width: 145),

              const SizedBox(height: 28),

              // Title
              const Text(
                'Verify Your Email',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              // Description
              const Text(
                'We have sent a verification link to',
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 5),

              // Email
              const Text(
                'user@example.com',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: websiteTeal,
                ),
              ),

              const SizedBox(height: 20),

              // Email Icon
              Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFE7F5F1),
                ),
                child: const Icon(
                  Icons.mail_outline,
                  size: 40,
                  color: Color(0xFFD4DCD9),
                ),
              ),

              const SizedBox(height: 20),

              // Verification Message
              const Text(
                'Please check your inbox and click the link to verify your\nemail.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 20),

              // Open Email App - UI Demo
              WebsiteBlueButton(
                text: 'Open Email App',
                onPressed: _openEmailDemo,
              ),

              const SizedBox(height: 20),

              // Resend Email
              GestureDetector(
                onTap: _isResending ? null : _resendEmail,
                child: Text(
                  _isResending
                      ? 'Sending verification email...'
                      : "Didn't receive email? Resend",
                  style: TextStyle(
                    fontSize: 10,
                    color: _isResending
                        ? drsLightText
                        : websiteTeal,
                    fontWeight: _isResending
                        ? FontWeight.normal
                        : FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Demo information
              // const Text(
              //   'UI demo only — no email is actually sent.',
              //   textAlign: TextAlign.center,
              //   style: TextStyle(
              //     fontSize: 9,
              //     color: drsLightText,
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// EMAIL APP DEMO SCREEN
// Simulates the email-opening experience
// ==================================================

class EmailAppDemoScreen extends StatelessWidget {
  final VoidCallback onVerified;

  const EmailAppDemoScreen({
    super.key,
    required this.onVerified,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Color(0xFFE7F5F1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.mark_email_unread_outlined,
                  size: 42,
                  color: websiteTeal,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Check Your Email',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Your email application would open here in a '
                'real implementation.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: drsLightText,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F9FB),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: drsBorder,
                  ),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'From: DrsKart',
                      style: TextStyle(
                        fontSize: 11,
                        color: drsLightText,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Subject: Verify your email address',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: drsNavy,
                      ),
                    ),
                    SizedBox(height: 14),
                    Text(
                      'Welcome to DrsKart!',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: drsNavy,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Please verify your email address to continue '
                      'setting up your account.',
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.5,
                        color: drsLightText,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // const Text(
              //   'This is a sample email preview for demonstration. '
              //   'No email has been sent.',
              //   textAlign: TextAlign.center,
              //   style: TextStyle(
              //     fontSize: 10,
              //     color: drsLightText,
              //   ),
              // ),

              const Spacer(),

              WebsiteBlueButton(
                text: "I've Verified My Email",
                onPressed: onVerified,
              ),

              const SizedBox(height: 15),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  'Back to Email Verification',
                  style: TextStyle(
                    fontSize: 11,
                    color: websiteTeal,
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================================================
// LOADING SCREEN
// ==================================================

class EmailLoadingScreen extends StatefulWidget {
  final String message;

  const EmailLoadingScreen({
    super.key,
    required this.message,
  });

  @override
  State<EmailLoadingScreen> createState() =>
      _EmailLoadingScreenState();
}

class _EmailLoadingScreenState extends State<EmailLoadingScreen> {
  @override
  void initState() {
    super.initState();
    _finishLoading();
  }

  Future<void> _finishLoading() async {
    await Future<void>.delayed(
      const Duration(seconds: 2),
    );

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const DrsKartLogo(width: 145),

                const SizedBox(height: 45),

                Container(
                  width: 66,
                  height: 66,
                  decoration: const BoxDecoration(
                    color: Color(0xFFD9F3F4),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: websiteTeal,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                Text(
                  widget.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Please wait...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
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
// SUCCESS SCREEN
// ==================================================

class EmailVerificationSuccessScreen extends StatelessWidget {
  final VoidCallback onContinue;

  const EmailVerificationSuccessScreen({
    super.key,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 68,
                height: 68,
                decoration: const BoxDecoration(
                  color: Color(0xFFD9F3F4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 38,
                  color: websiteTeal,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Success!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Your email has been verified successfully.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const Spacer(),

              WebsiteBlueButton(
                text: 'Continue',
                onPressed: onContinue,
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
// FAILURE SCREEN
// ==================================================

class EmailVerificationFailureScreen extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const EmailVerificationFailureScreen({
    super.key,
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEEE),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Icon(
                  Icons.close_rounded,
                  size: 38,
                  color: Colors.red,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Oops! Something went wrong',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const Spacer(),

              WebsiteBlueButton(
                text: 'Try Again',
                onPressed: onRetry,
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
// NO INTERNET SCREEN
// ==================================================

class EmailNoInternetScreen extends StatelessWidget {
  final VoidCallback onRetry;

  const EmailNoInternetScreen({
    super.key,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(width: 145),

              const Spacer(),

              Container(
                width: 68,
                height: 68,
                decoration: const BoxDecoration(
                  color: Color(0xFFD9F3F4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.wifi_off_rounded,
                  size: 32,
                  color: websiteTeal,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'No Internet Connection',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Looks like you are offline. Please check '
                'your connection and try again.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const Spacer(),

              WebsiteBlueButton(
                text: 'Retry',
                onPressed: onRetry,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}