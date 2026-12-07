import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';

class HeroBannerModel {
  final int id;
  final String title;
  final String subtitle;
  final String badgeText;
  final String imageUrl;
  final String linkUrl;
  final String buttonText;
  final int displayOrder;
  final bool isActive;

  HeroBannerModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.imageUrl,
    required this.linkUrl,
    required this.buttonText,
    required this.displayOrder,
    required this.isActive,
  });

  String get fullImageUrl {
    if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
      return imageUrl;
    }
    final cleanBase = ApiConstants.baseUrl.replaceAll('/api', '');
    final cleanPath = imageUrl.startsWith('/') ? imageUrl : '/$imageUrl';
    return '$cleanBase$cleanPath';
  }

  factory HeroBannerModel.fromJson(Map<String, dynamic> json) {
    return HeroBannerModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      badgeText: json['badge_text'] ?? "India's B2B Healthcare Marketplace",
      imageUrl: json['image_url'] ?? '',
      linkUrl: json['link_url'] ?? '/search',
      buttonText: json['button_text'] ?? 'Explore Equipment',
      displayOrder: json['display_order'] is int ? json['display_order'] : 1,
      isActive: json['is_active'] == true,
    );
  }
}

class BannerService {
  static final List<HeroBannerModel> fallbackBanners = [
    HeroBannerModel(
      id: -1,
      title: 'Advanced 1.5T & 3.0T MRI Scanners',
      subtitle: 'Connect with verified hospitals and clinics for top-tier GE, Siemens & Philips magnetic resonance imaging systems.',
      badgeText: 'High Demand Equipment',
      imageUrl: 'https://images.unsplash.com/photo-1516549655169-df83a0774514?auto=format&fit=crop&q=80&w=1600',
      linkUrl: '/search?category=MRI',
      buttonText: 'Browse MRI Systems',
      displayOrder: 1,
      isActive: true,
    ),
    HeroBannerModel(
      id: -2,
      title: 'Precision 3D & 4D Diagnostic Ultrasound',
      subtitle: 'Complete ultrasound workstations with multi-probe packages for Cardiology, OB/GYN, and General Radiology.',
      badgeText: 'Verified Dealers',
      imageUrl: 'https://images.unsplash.com/photo-1579684385127-1ef15d508118?auto=format&fit=crop&q=80&w=1600',
      linkUrl: '/search?category=Ultrasound',
      buttonText: 'Explore Ultrasounds',
      displayOrder: 2,
      isActive: true,
    ),
    HeroBannerModel(
      id: -3,
      title: 'Digital Radiography & Fixed C-Arm Systems',
      subtitle: 'Low-radiation dose surgical imaging engineered for hospitals and multi-specialty surgical centers.',
      badgeText: 'Hospital Grade',
      imageUrl: 'https://images.unsplash.com/photo-1584515979956-d9f6e5d09982?auto=format&fit=crop&q=80&w=1600',
      linkUrl: '/search?category=X-Ray',
      buttonText: 'View Radiography Units',
      displayOrder: 3,
      isActive: true,
    ),
  ];

  static Future<List<HeroBannerModel>> getActiveBanners() async {
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/banners');
      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final list = (decoded['banners'] as List?) ?? [];
        if (list.isNotEmpty) {
          return list.map((b) => HeroBannerModel.fromJson(b)).toList();
        }
      }
    } catch (_) {}
    return fallbackBanners;
  }

  static void trackView(int bannerId) {
    if (bannerId <= 0) return;
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/banners/$bannerId/view');
      http.post(url);
    } catch (_) {}
  }

  static void trackClick(int bannerId) {
    if (bannerId <= 0) return;
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/banners/$bannerId/click');
      http.post(url);
    } catch (_) {}
  }
}
