import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import 'session_manager.dart';

class DashboardStatsModel {
  final int totalPosts;
  final int totalViews;
  final int totalClicks;
  final int totalInquiries;
  final double productCtr;
  final int bannerViews;
  final int bannerClicks;
  final double bannerCtr;

  DashboardStatsModel({
    required this.totalPosts,
    required this.totalViews,
    required this.totalClicks,
    required this.totalInquiries,
    required this.productCtr,
    required this.bannerViews,
    required this.bannerClicks,
    required this.bannerCtr,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    final s = json['stats'] ?? json;
    return DashboardStatsModel(
      totalPosts: int.tryParse(s['totalPosts']?.toString() ?? '0') ?? 0,
      totalViews: int.tryParse(s['totalViews']?.toString() ?? '0') ?? 0,
      totalClicks: int.tryParse(s['totalClicks']?.toString() ?? '0') ?? 0,
      totalInquiries: int.tryParse(s['totalInquiries']?.toString() ?? '0') ?? 0,
      productCtr: double.tryParse(s['productCtr']?.toString() ?? '0') ?? 0.0,
      bannerViews: int.tryParse(s['bannerViews']?.toString() ?? '0') ?? 0,
      bannerClicks: int.tryParse(s['bannerClicks']?.toString() ?? '0') ?? 0,
      bannerCtr: double.tryParse(s['bannerCtr']?.toString() ?? '0') ?? 0.0,
    );
  }
}

class DashboardService {
  static Future<DashboardStatsModel> getUserDashboard() async {
    final token = SessionManager.token;
    if (token == null) {
      throw Exception('Unauthenticated');
    }

    final url = Uri.parse('${ApiConstants.baseUrl}/user/dashboard');
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return DashboardStatsModel.fromJson(decoded);
    } else {
      throw Exception('Failed to load dashboard: ${response.body}');
    }
  }
}
