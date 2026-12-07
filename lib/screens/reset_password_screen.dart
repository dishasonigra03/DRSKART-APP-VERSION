import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'login_screen.dart';
import 'package:drskart/website/website_widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState
    extends State<ResetPasswordScreen> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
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
                  'Reset Password',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              const Center(
                child: Text(
                  'Create a new password for your account',
                  style: TextStyle(
                    fontSize: 11,
                    color: drsLightText,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'New Password',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              DrsKartTextField(
                hintText: 'Enter new password',
                controller: passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 17),

              const Text(
                'Password must contain:',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              _rule('At least 8 characters'),
              _rule('One uppercase letter'),
              _rule('One lowercase letter'),
              _rule('One number'),
              _rule('One special character'),

              const SizedBox(height: 17),

              const Text(
                'Confirm New Password',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 7),

              DrsKartTextField(
                hintText: 'Confirm new password',
                controller: confirmController,
                obscureText: true,
              ),

              const SizedBox(height: 17),

              WebsiteBlueButton(
                text: 'Reset Password',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'or',
                  style: TextStyle(
                    fontSize: 10,
                    color: drsLightText,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              SocialButton(
                text: 'Back to Login',
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'Need help? Contact Support',
                  style: TextStyle(
                    fontSize: 10,
                    color: drsBlue,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rule(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 7,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.check_box,
            size: 13,
            color: Colors.green,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              fontSize: 9,
              color: drsBlue,
            ),
          ),
        ],
      ),
    );
  }
}