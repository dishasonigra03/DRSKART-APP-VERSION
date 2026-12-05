import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../models/admin_models.dart';
import '../services/api_client.dart';

class AuthProvider extends ChangeNotifier {
  static const _tokenKey = 'token';
  static const _userKey = 'user';
  static const _is2FaKey = 'admin_2fa_verified';

  String? _token;
  AdminAccount? _user;
  bool _is2FaVerified = false;
  bool _initializing = true;
  String _baseUrl = ApiConfig.defaultBaseUrl;
  String _marketplaceUrl = ApiConfig.defaultMarketplaceUrl;
  AdminDashboardStats? _cachedStats;

  late final AdminApiClient api;

  AuthProvider() {
    api = AdminApiClient(
      getToken: () => _token,
      getBaseUrl: () => _baseUrl,
      onUnauthorized: _handleUnauthorized,
    );
  }

  bool get isInitializing => _initializing;
  bool get isAuthenticated => _token != null && _token!.isNotEmpty && _is2FaVerified;
  AdminAccount? get user => _user;
  String get baseUrl => _baseUrl;
  String get marketplaceUrl => _marketplaceUrl;
  AdminDashboardStats? get cachedStats => _cachedStats;

  Future<void> init() async {
    _initializing = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    _baseUrl = await ApiConfig.getBaseUrl();
    _marketplaceUrl = await ApiConfig.getMarketplaceUrl();
    _token = prefs.getString(_tokenKey);
    _is2FaVerified = prefs.getBool(_is2FaKey) ?? false;

    final rawUser = prefs.getString(_userKey);
    if (rawUser != null && rawUser.isNotEmpty) {
      try {
        _user = AdminAccount.fromJson(jsonDecode(rawUser) as Map<String, dynamic>);
      } catch (_) {}
    }

    if (_token != null && _token!.isNotEmpty && _is2FaVerified) {
      try {
        final sessionUser = await api.checkSession();
        if (sessionUser != null) {
          _user = sessionUser;
          await prefs.setString(_userKey, jsonEncode(sessionUser.toJson()));
        } else {
          await _clearAuthPrefs(prefs);
        }
      } on ApiException catch (e) {
        if (e.statusCode == 401 || e.statusCode == 403) {
          await _clearAuthPrefs(prefs);
        }
        // On network offline errors, keep stored session so user sees the portal/retry cleanly
      } catch (_) {
        // Keep stored state if backend is momentarily unreachable
      }
    }

    _initializing = false;
    notifyListeners();
  }

  Future<void> updateServerUrls({
    required String baseUrl,
    required String marketplaceUrl,
  }) async {
    await ApiConfig.setBaseUrl(baseUrl);
    await ApiConfig.setMarketplaceUrl(marketplaceUrl);
    _baseUrl = await ApiConfig.getBaseUrl();
    _marketplaceUrl = await ApiConfig.getMarketplaceUrl();
    notifyListeners();
  }

  Future<void> resetServerUrls() async {
    await ApiConfig.resetBaseUrl();
    _baseUrl = await ApiConfig.getBaseUrl();
    notifyListeners();
  }

  Future<void> completeDualOtpLogin({
    required String token,
    required AdminAccount user,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    _token = token;
    _user = user;
    _is2FaVerified = true;

    await prefs.setString(_tokenKey, token);
    await prefs.setBool(_is2FaKey, true);
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
    notifyListeners();
  }

  Future<void> refreshDashboardBadges() async {
    if (!isAuthenticated) return;
    try {
      _cachedStats = await api.getDashboardStats();
      notifyListeners();
    } catch (_) {}
  }

  void setCachedStats(AdminDashboardStats stats) {
    _cachedStats = stats;
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await _clearAuthPrefs(prefs);
    _cachedStats = null;
    notifyListeners();
  }

  Future<void> _clearAuthPrefs(SharedPreferences prefs) async {
    _token = null;
    _user = null;
    _is2FaVerified = false;
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
    await prefs.remove(_is2FaKey);
  }

  void _handleUnauthorized() {
    logout();
  }
}
