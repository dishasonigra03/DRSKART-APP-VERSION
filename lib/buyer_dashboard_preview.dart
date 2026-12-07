import 'package:flutter/material.dart';

import 'buyer_dashboard/buyer_dashboard_screen.dart';

void main() {
  runApp(
    const BuyerDashboardPreviewApp(),
  );
}

class BuyerDashboardPreviewApp extends StatelessWidget {
  const BuyerDashboardPreviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Buyer Dashboard Preview',
      home: const BuyerDashboardScreen(),
    );
  }
}