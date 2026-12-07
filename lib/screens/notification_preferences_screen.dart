import 'package:drskart/website/website_widgets.dart';
import 'package:flutter/material.dart';

import '../widgets/drskart_widgets.dart';
import '../onboarding/introduction_screen.dart';

class NotificationPreferencesScreen
    extends StatefulWidget {
  const NotificationPreferencesScreen({
    super.key,
  });

  @override
  State<NotificationPreferencesScreen> createState() =>
      _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState
    extends State<NotificationPreferencesScreen> {
  bool email = false;
  bool sms = false;
  bool push = false;
  bool whatsapp = false;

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

              const SizedBox(height: 26),

              const Text(
                'Notification Preferences',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: websiteNavy,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Select how you want to receive notifications',
                style: TextStyle(
                  fontSize: 11,
                  color: drsLightText,
                ),
              ),

              const SizedBox(height: 18),

              _notification(
                'Email',
                'Receive email updates',
                email,
                (value) {
                  setState(() {
                    email = value;
                  });
                },
              ),

              _notification(
                'SMS',
                'Receive SMS alerts',
                sms,
                (value) {
                  setState(() {
                    sms = value;
                  });
                },
              ),

              _notification(
                'Push Notifications',
                'Receive push notifications',
                push,
                (value) {
                  setState(() {
                    push = value;
                  });
                },
              ),

              _notification(
                'WhatsApp',
                'Receive WhatsApp updates',
                whatsapp,
                (value) {
                  setState(() {
                    whatsapp = value;
                  });
                },
              ),

              const SizedBox(height: 15),

              WebsiteBlueButton(
                text: 'Continue',
                onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const IntroductionScreen(),
    ),
  );
},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _notification(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      height: 57,
      margin: const EdgeInsets.only(
        bottom: 8,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          color: drsBorder,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Checkbox(
            value: value,
            onChanged: (newValue) {
              onChanged(newValue ?? false);
            },
            activeColor: drsNavy,
          ),
          Expanded(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center,
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: drsNavy,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 8,
                    color: drsLightText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}