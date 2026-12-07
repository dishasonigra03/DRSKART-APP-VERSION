import 'package:flutter/material.dart';

const Color drsNavy = Color(0xFF12345B);

const Color drsBlue = Color(0xFF0869A5);

const Color drsTeal = Color(0xFF18B5B5);

const Color drsLightText = Color(0xFF71849A);

const Color drsBorder = Color(0xFFE0E5EA);

class DrsKartLogo extends StatelessWidget {
  final double width;

  const DrsKartLogo({
    super.key,
    this.width = 150,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/drskart_logo.jpg',
      width: width,
      fit: BoxFit.contain,
    );
  }
}

class DrsKartBackButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const DrsKartBackButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        onPressed: onPressed ?? () => Navigator.pop(context),
        icon: const Icon(
          Icons.arrow_back,
          color: drsNavy,
          size: 27,
        ),
      ),
    );
  }
}

class DrsKartTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final bool obscureText;
  final TextInputType keyboardType;
  final Widget? suffixIcon;
  final int maxLines;

  const DrsKartTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.suffixIcon,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(
        fontSize: 12,
        color: drsNavy,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(
          fontSize: 12,
          color: drsLightText,
        ),
        suffixIcon: suffixIcon,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: drsBorder,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(
            color: drsBlue,
          ),
        ),
      ),
    );
  }
}

class DrsKartButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const DrsKartButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: drsBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const SocialButton({
    super.key,
    required this.text,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 40,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: drsNavy,
          side: const BorderSide(
            color: drsBorder,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}