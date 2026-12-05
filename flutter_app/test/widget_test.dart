import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:drskart_admin/config/api_config.dart';
import 'package:drskart_admin/main.dart';
import 'package:drskart_admin/models/admin_models.dart';

void main() {
  testWidgets('Renders Admin 2FA Secret Portal when unauthenticated',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const DrsKartAdminApp());
    await tester.pumpAndSettle();

    expect(find.text("Dr's Kart Control Portal"), findsOneWidget);
    expect(find.text('Send 2FA Security Codes'), findsOneWidget);
  });

  test('Parses Postgres stringified numbers and decimals safely', () {
    final stats = AdminDashboardStats.fromJson({
      'totalUsers': '42',
      'totalSellers': 12,
      'totalListings': '105',
      'activeInquiries': 8,
      'pendingKyc': '3',
      'approvedKyc': 9,
      'pendingPromotions': '2',
      'openTickets': '4',
      'professions': {'Radiologist': '10', 'Hospital': 5},
    });
    expect(stats.totalUsers, 42);
    expect(stats.pendingKyc, 3);
    expect(stats.professions['Radiologist'], 10);

    final funnel = DealFunnelStats.fromJson({
      'total_inquiries': '20',
      'pending': '5',
      'in_progress': '7',
      'deal_locked': '5',
      'closed': '3',
    });
    expect(funnel.totalInquiries, 20);
    expect(funnel.dealLocked, 5);
    expect(funnel.conversionRate, 25.0);

    final promo = PromotionItem.fromJson({
      'id': 1,
      'equipment_post_id': 'abc',
      'type': 'carousel',
      'status': 'Pending',
      'plan_name': 'Hero Weekly',
      'plan_price': '1499.00',
      'duration_days': '7',
      'equipment_title': '1.5T MRI',
      'equipment_category': 'Imaging',
      'seller_email': 'seller@example.com',
      'created_at': '2026-12-05T10:00:00Z',
    });
    expect(promo.planPrice, 1499.0);
    expect(promo.durationDays, 7);
  });

  test('ApiConfig resolves relative and absolute media URLs', () {
    expect(
      ApiConfig.resolveMediaUrl('http://10.0.2.2:5000', '/uploads/banner.jpg'),
      'http://10.0.2.2:5000/uploads/banner.jpg',
    );
    expect(
      ApiConfig.resolveMediaUrl('http://localhost:5000/', 'https://cdn.example.com/a.png'),
      'https://cdn.example.com/a.png',
    );
  });
}
