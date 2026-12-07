import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../website/website_widgets.dart';

class SessionManager {
  static const String _tokenKey = 'dkart_auth_token';
  static const String _userKey = 'dkart_auth_user';

  static SharedPreferences? _prefs;
  static String? _token;
  static UserModel? _currentUser;

  /// Reactive notifiers for live UI updates
  static final ValueNotifier<UserModel?> userNotifier = ValueNotifier<UserModel?>(null);
  static final ValueNotifier<bool> authNotifier = ValueNotifier<bool>(false);

  /// Initializes SharedPreferences and loads cached session
  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
    _token = _prefs?.getString(_tokenKey);

    final userJson = _prefs?.getString(_userKey);
    if (userJson != null && userJson.isNotEmpty) {
      try {
        final decoded = jsonDecode(userJson) as Map<String, dynamic>;
        _currentUser = UserModel.fromJson(decoded);
      } catch (e) {
        _currentUser = null;
      }
    }

    _syncUserSession();
  }

  static String? get token => _token;
  static UserModel? get currentUser => _currentUser;
  static bool get isLoggedIn => _token != null && _token!.isNotEmpty;
  static bool get isSeller => _currentUser?.isSeller ?? false;

  /// Saves token and user after successful authentication
  static Future<void> saveSession({
    required String token,
    required UserModel user,
  }) async {
    _prefs ??= await SharedPreferences.getInstance();
    _token = token;
    _currentUser = user;

    await _prefs?.setString(_tokenKey, token);
    await _prefs?.setString(_userKey, jsonEncode(user.toJson()));

    _syncUserSession();
  }

  /// Updates existing user profile data
  static Future<void> updateUser(UserModel user) async {
    _prefs ??= await SharedPreferences.getInstance();
    _currentUser = user;
    await _prefs?.setString(_userKey, jsonEncode(user.toJson()));

    _syncUserSession();
  }

  /// Clears session and logs out
  static Future<void> clearSession() async {
    _prefs ??= await SharedPreferences.getInstance();
    _token = null;
    _currentUser = null;

    await _prefs?.remove(_tokenKey);
    await _prefs?.remove(_userKey);

    _syncUserSession();
  }

  static void _syncUserSession() {
    UserSession.isLoggedIn = isLoggedIn;
    userNotifier.value = _currentUser;
    authNotifier.value = isLoggedIn;
  }
}

