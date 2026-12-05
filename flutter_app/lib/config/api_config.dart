import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Manages the backend server URL without modifying the existing backend/frontend.
class ApiConfig {
  static const String _prefBaseUrlKey = 'drskart_api_base_url';
  static const String _prefMarketplaceUrlKey = 'drskart_marketplace_url';

  /// Platform-appropriate default backend origin (Express server runs on port 5000).
  static String get defaultBaseUrl {
    const envUrl = String.fromEnvironment('API_BASE_URL');
    if (envUrl.isNotEmpty) return _normalizeBaseUrl(envUrl);

    if (kIsWeb) {
      return 'http://localhost:5000';
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        // Android emulator maps 10.0.2.2 to host machine's localhost
        return 'http://10.0.2.2:5000';
      default:
        return 'http://localhost:5000';
    }
  }

  static String get defaultMarketplaceUrl {
    const envUrl = String.fromEnvironment('MARKETPLACE_URL');
    if (envUrl.isNotEmpty) return envUrl;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2:5173';
    }
    return 'http://localhost:5173';
  }

  static String _normalizeBaseUrl(String raw) {
    var url = raw.trim();
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }
    if (url.endsWith('/api')) {
      url = url.substring(0, url.length - 4);
    }
    return url;
  }

  static Future<String> getBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefBaseUrlKey);
    if (saved != null && saved.trim().isNotEmpty) {
      return _normalizeBaseUrl(saved);
    }
    return defaultBaseUrl;
  }

  static Future<void> setBaseUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    final normalized = _normalizeBaseUrl(url);
    if (normalized.isEmpty) {
      await prefs.remove(_prefBaseUrlKey);
    } else {
      await prefs.setString(_prefBaseUrlKey, normalized);
    }
  }

  static Future<void> resetBaseUrl() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefBaseUrlKey);
  }

  static Future<String> getMarketplaceUrl() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefMarketplaceUrlKey);
    if (saved != null && saved.trim().isNotEmpty) return saved.trim();
    return defaultMarketplaceUrl;
  }

  static Future<void> setMarketplaceUrl(String url) async {
    final prefs = await SharedPreferences.getInstance();
    if (url.trim().isEmpty) {
      await prefs.remove(_prefMarketplaceUrlKey);
    } else {
      await prefs.setString(_prefMarketplaceUrlKey, url.trim());
    }
  }

  /// Resolves relative upload paths like `/uploads/...` against the active backend origin.
  static String resolveMediaUrl(String baseUrl, String? path) {
    if (path == null || path.trim().isEmpty) return '';
    final trimmed = path.trim();
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return trimmed;
    }
    final cleanBase = _normalizeBaseUrl(baseUrl);
    return trimmed.startsWith('/') ? '$cleanBase$trimmed' : '$cleanBase/$trimmed';
  }

  /// Pings GET /health on the Express backend server.
  static Future<HealthCheckResult> checkHealth(String baseUrl) async {
    final cleanBase = _normalizeBaseUrl(baseUrl);
    try {
      final response = await http
          .get(Uri.parse('$cleanBase/health'))
          .timeout(const Duration(seconds: 6));
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        return HealthCheckResult(
          ok: decoded['status'] == 'ok',
          service: decoded['service']?.toString() ?? 'DKart Admin API',
          message: 'Connected to $cleanBase',
        );
      }
      return HealthCheckResult(
        ok: false,
        message: 'Server responded with HTTP ${response.statusCode}',
      );
    } catch (e) {
      return HealthCheckResult(
        ok: false,
        message: 'Cannot reach $cleanBase ($e)',
      );
    }
  }
}

class HealthCheckResult {
  final bool ok;
  final String? service;
  final String message;

  HealthCheckResult({required this.ok, this.service, required this.message});
}
