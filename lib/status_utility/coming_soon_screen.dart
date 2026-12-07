import 'package:flutter/material.dart';
import '../website/website_widgets.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: websiteLightGrey,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 35),

            Image.asset(
              'assets/images/drskart_logo.jpg',
              width: 105,
              height: 55,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Text(
                  'DrsKart',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: websiteNavy,
                  ),
                );
              },
            ),

            const Spacer(),

            // Status Circle
            Container(
              width: 74,
              height: 74,
              decoration: const BoxDecoration(
                color: Color(0xFFD5F4F4),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.north_east,
                size: 30,
                color: websiteTeal,
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Something amazing is on the way!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: websiteNavy,
              ),
            ),

            const SizedBox(height: 10),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 35),
              child: Text(
                "We're working hard to bring you this feature. Stay tuned!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  height: 1.5,
                  color: websiteTextGrey,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: SizedBox(
                width: double.infinity,
                height: 43,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/home');
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: websiteTeal,
                    side: const BorderSide(
                      color: websiteTeal,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: const Text(
                    'Explore Products',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: websiteTeal,
                    ),
                  ),
                ),
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
