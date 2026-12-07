import 'package:flutter/material.dart';
import '../widgets/drskart_widgets.dart';
import 'location_setup_screen.dart';


class DashboardReadyScreen extends StatelessWidget {
  const DashboardReadyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              const SizedBox(height: 50),

              const DrsKartLogo(
                width: 125,
              ),

              const SizedBox(height: 20),

              const Text(
                "You're All Set!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: drsNavy,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Your onboarding is complete.\n"
                "Let's start your journey on DrsKart.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: drsLightText,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 20),

              _infoCard(
                Icons.search,
                'Explore thousands of medical equipment\nlistings',
              ),

              const SizedBox(height: 7),

              _infoCard(
                Icons.people,
                'Connect with verified buyers and sellers',
              ),

              const SizedBox(height: 7),

              _infoCard(
                Icons.trending_up,
                'Grow your business with DrsKart',
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: DrsKartButton(
                  text: 'Go to Dashboard',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const LocationSetupScreen(),
                      ),
                    );
                  },
                ),
              ),
//               SizedBox(
//   width: double.infinity,
//   height: 48,
//   child: DrsKartButton(
//     text: 'Go to Dashboard',
//     onPressed: () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(
//           builder: (context) => const HomeScreen(),
//         ),
//       );
//     },
//   ),
// ),

              const SizedBox(height: 68),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoCard(
    IconData icon,
    String text,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FA),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(
          color: const Color(0xFFE5E9ED),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 16,
            color: drsNavy,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 9,
                color: drsNavy,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}