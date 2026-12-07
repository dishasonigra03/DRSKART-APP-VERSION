import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/api_client.dart';
import '../models/equipment_model.dart';
import 'session_manager.dart';

class WishlistService {
  static const String _prefKey = 'dkart_wishlist_ids';
  static const String _prefItemsKey = 'dkart_wishlist_items';

  static final Set<String> _wishlistedIds = {};
  static final List<EquipmentModel> _cachedWishlist = [];
  static final ValueNotifier<int> countNotifier = ValueNotifier<int>(0);

  /// Initializes cached wishlist IDs from SharedPreferences and syncs with backend
  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedIds = prefs.getStringList(_prefKey) ?? [];
      _wishlistedIds.clear();
      _wishlistedIds.addAll(savedIds);

      final savedItemsJson = prefs.getString(_prefItemsKey);
      if (savedItemsJson != null && savedItemsJson.isNotEmpty) {
        final decoded = jsonDecode(savedItemsJson);
        if (decoded is List) {
          _cachedWishlist.clear();
          for (final item in decoded) {
            _cachedWishlist.add(EquipmentModel.fromJson(Map<String, dynamic>.from(item)));
          }
        }
      }

      countNotifier.value = _wishlistedIds.length;

      // If user is logged in, synchronize with backend
      if (SessionManager.isLoggedIn) {
        await syncWithServer();
      }
    } catch (_) {}
  }

  /// Synchronizes wishlist with server
  static Future<void> syncWithServer() async {
    if (!SessionManager.isLoggedIn) return;

    try {
      final response = await ApiClient.get('/user/wishlist');
      if (response is Map && response['wishlist'] is List) {
        final list = (response['wishlist'] as List)
            .map((item) => EquipmentModel.fromJson(Map<String, dynamic>.from(item)))
            .toList();

        _cachedWishlist.clear();
        _cachedWishlist.addAll(list);

        _wishlistedIds.clear();
        for (final item in list) {
          _wishlistedIds.add(item.id.toString());
        }

        countNotifier.value = _wishlistedIds.length;
        await _persistLocally();
      }
    } catch (_) {}
  }

  /// Returns true if the equipment item is currently in wishlist
  static bool isWishlisted(dynamic equipmentId) {
    if (equipmentId == null) return false;
    return _wishlistedIds.contains(equipmentId.toString());
  }

  /// Toggles wishlist status of an equipment item. Returns new status (true = added, false = removed).
  static Future<bool> toggleWishlist(EquipmentModel equipment) async {
    final idStr = equipment.id.toString();
    final wasWishlisted = _wishlistedIds.contains(idStr);

    if (wasWishlisted) {
      _wishlistedIds.remove(idStr);
      _cachedWishlist.removeWhere((item) => item.id.toString() == idStr);
    } else {
      _wishlistedIds.add(idStr);
      if (!_cachedWishlist.any((item) => item.id.toString() == idStr)) {
        _cachedWishlist.insert(0, equipment);
      }
    }

    countNotifier.value = _wishlistedIds.length;
    await _persistLocally();

    // Sync with backend if logged in
    if (SessionManager.isLoggedIn) {
      try {
        await ApiClient.post('/user/wishlist/toggle/$idStr');
      } catch (_) {}
    }

    return !wasWishlisted;
  }

  /// Removes an item from the wishlist
  static Future<void> removeFromWishlist(dynamic equipmentId) async {
    if (equipmentId == null) return;
    final idStr = equipmentId.toString();

    _wishlistedIds.remove(idStr);
    _cachedWishlist.removeWhere((item) => item.id.toString() == idStr);
    countNotifier.value = _wishlistedIds.length;

    await _persistLocally();

    if (SessionManager.isLoggedIn) {
      try {
        await ApiClient.delete('/user/wishlist/$idStr');
      } catch (_) {}
    }
  }

  /// Fetches all wishlist items
  static Future<List<EquipmentModel>> getWishlist() async {
    if (SessionManager.isLoggedIn) {
      try {
        final response = await ApiClient.get('/user/wishlist');
        if (response is Map && response['wishlist'] is List) {
          final list = (response['wishlist'] as List)
              .map((item) => EquipmentModel.fromJson(Map<String, dynamic>.from(item)))
              .toList();

          _cachedWishlist.clear();
          _cachedWishlist.addAll(list);

          _wishlistedIds.clear();
          for (final item in list) {
            _wishlistedIds.add(item.id.toString());
          }
          countNotifier.value = _wishlistedIds.length;
          await _persistLocally();
          return list;
        }
      } catch (_) {}
    }

    return List.from(_cachedWishlist);
  }

  static Future<void> _persistLocally() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_prefKey, _wishlistedIds.toList());

      final itemsJson = jsonEncode(_cachedWishlist.map((e) => e.toJson()).toList());
      await prefs.setString(_prefItemsKey, itemsJson);
    } catch (_) {}
  }
}
