import '../core/api_client.dart';
import '../core/api_constants.dart';

/// Feature flag keys controlled from the Admin Panel.
class FeatureFlagKeys {
  static const String homeJustArrived = 'home_just_arrived';
  static const String homeBrandDetails = 'home_brand_details';
  static const String homeCertifiedRefurbished = 'home_certified_refurbished';
  static const String homeWhyChooseUs = 'home_why_choose_us';
}

/// Fetches and caches public feature flags from `/api/feature-flags`.
class FeatureFlagService {
  static Map<String, bool> _cachedFlags = {};

  static Map<String, bool> get cachedFlags => Map.unmodifiable(_cachedFlags);

  /// Returns `true` only if the flag is explicitly enabled on the server.
  /// Defaults to `false` (hidden) until admin toggles it ON.
  static bool isEnabled(String key, {bool defaultValue = false}) {
    return _cachedFlags[key] ?? defaultValue;
  }

  /// Fetches all feature flags from the backend and updates the local cache.
  static Future<Map<String, bool>> fetchFlags() async {
    try {
      final data = await ApiClient.get(ApiConstants.featureFlags);
      if (data is Map && data['flags'] is Map) {
        final rawFlags = data['flags'] as Map;
        final parsed = <String, bool>{};
        rawFlags.forEach((key, value) {
          parsed[key.toString()] = value == true;
        });
        _cachedFlags = parsed;
      }
    } catch (_) {
      // Keep existing cache (defaults to false) if offline or unreachable
    }
    return Map.unmodifiable(_cachedFlags);
  }
}
