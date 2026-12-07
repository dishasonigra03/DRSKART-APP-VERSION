import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import 'login_screen.dart';
import '../website/website_widgets.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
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
            children: [
              const SizedBox(height: 20),

              const DrsKartBackButton(),

              const DrsKartLogo(
                width: 145,
              ),

              const SizedBox(height: 22),

              const Text(
                'Create Account',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Join DrsKart and grow your business',
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 20),

              DrsKartTextField(
                hintText: 'Full Name',
                controller: nameController,
              ),

              const SizedBox(height: 10),

              DrsKartTextField(
                hintText: 'Email Address',
                controller: emailController,
              ),

              const SizedBox(height: 10),

              DrsKartTextField(
                hintText: 'Mobile Number',
                controller: mobileController,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 10),

              DrsKartTextField(
                hintText: 'Password',
                controller: passwordController,
                obscureText: true,
              ),

              const SizedBox(height: 10),

              DrsKartTextField(
                hintText: 'Confirm Password',
                controller: confirmPasswordController,
                obscureText: true,
              ),

              const SizedBox(height: 11),

              const Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 25),
                  child: Text(
                    'I agree to the Terms & Conditions and Privacy\nPolicy',
                    style: TextStyle(
                      fontSize: 9,
                      color: drsLightText,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

             WebsiteBlueButton(
  text: 'Create Account',
  onPressed: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
    );
  },
),

              const SizedBox(height: 16),

              const Text(
                'or register with',
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: SocialButton(
                      text: 'Google',
                      onPressed: () {
                         Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: SocialButton(
                      text: 'Facebook',
                      onPressed: () {
                         Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 19),

              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text(
                  'Already have an account? Login',
                  style: TextStyle(
                    fontSize: 10,
                    color: drsLightText,
                    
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