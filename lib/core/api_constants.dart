import 'package:flutter/foundation.dart';

class ApiConstants {
  /// Live Hostinger backend URL for Dr's Kart (beta subdomain)
  static const String liveBaseUrl = 'https://beta.drskart.tech/api';

  // Configurable override for physical devices or custom deployment:
  // e.g. "http://192.168.1.100:3000/api"
  static String? _overrideBaseUrl;

  static void setOverrideBaseUrl(String? url) {
    _overrideBaseUrl = url;
  }

  static String get baseUrl {
    if (_overrideBaseUrl != null && _overrideBaseUrl!.isNotEmpty) {
      return _overrideBaseUrl!;
    }

    // Optional compile-time override via --dart-define=API_URL=...
    const compileTimeEnv = String.fromEnvironment('API_URL');
    if (compileTimeEnv.isNotEmpty) {
      return compileTimeEnv;
    }

    // Default to the live backend so APK, mobile devices, and web connect automatically
    return liveBaseUrl;
  }

  // Auth endpoints
  static const String sendOtp = '/auth/send-otp';
  static const String register = '/auth/register';
  static const String verifyOtp = '/auth/verify-otp';
  static const String googleLogin = '/auth/google';
  static const String logout = '/auth/logout';

  // Dedicated email & phone endpoints (optional alternatives)
  static const String emailSignup = '/auth/email/signup';
  static const String emailLogin = '/auth/email/login';
  static const String phoneSignup = '/auth/phone/signup';
  static const String phoneLogin = '/auth/phone/login';

  // User endpoints
  static const String profile = '/user/profile';
  static const String dashboard = '/user/dashboard';
  static const String kyc = '/user/kyc';
  static const String kycStatus = '/user/kyc/status';

  // Inquiry endpoints
  static const String inquiries = '/inquiries';
  static const String buyerInquiries = '/inquiries/buyer';
  static const String sellerInquiries = '/inquiries/seller';

  // Equipment endpoints
  static const String equipment = '/equipment';
  static const String myEquipment = '/equipment/my-posts';

  // Feature Flags endpoints
  static const String featureFlags = '/feature-flags';
}

