import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../config/api_config.dart';
import '../models/admin_models.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class AdminApiClient {
  final String? Function() getToken;
  final String Function() getBaseUrl;
  final VoidCallback? onUnauthorized;
  final http.Client _client;

  AdminApiClient({
    required this.getToken,
    required this.getBaseUrl,
    this.onUnauthorized,
    http.Client? client,
  }) : _client = client ?? http.Client();

  String get baseUrl => getBaseUrl();

  Uri _uri(String path, [Map<String, String?>? query]) {
    final cleanPath = path.startsWith('/') ? path : '/$path';
    final uri = Uri.parse('$baseUrl/api$cleanPath');
    if (query == null || query.isEmpty) return uri;
    final filtered = <String, String>{};
    query.forEach((k, v) {
      if (v != null && v.isNotEmpty) filtered[k] = v;
    });
    return filtered.isEmpty ? uri : uri.replace(queryParameters: filtered);
  }

  Map<String, String> _headers({bool jsonBody = true}) {
    final headers = <String, String>{};
    if (jsonBody) headers['Content-Type'] = 'application/json';
    final token = getToken();
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  dynamic _decodeResponse(http.Response response, {bool triggerUnauth = true}) {
    if (response.statusCode == 401 && triggerUnauth) {
      onUnauthorized?.call();
    }

    dynamic decoded;
    if (response.body.isNotEmpty) {
      try {
        decoded = jsonDecode(response.body);
      } catch (_) {
        decoded = response.body;
      }
    }

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return decoded;
    }

    final errorMsg = (decoded is Map && decoded['error'] != null)
        ? decoded['error'].toString()
        : 'Request failed (HTTP ${response.statusCode})';
    throw ApiException(errorMsg, response.statusCode);
  }

  // ── 1. Auth Endpoints (/api/admin/auth/...) ────────────────────────────────

  Future<DualOtpResponse> requestDualOtp(String identifier) async {
    final res = await _client
        .post(
          _uri('/admin/auth/request-dual-otp'),
          headers: _headers(),
          body: jsonEncode({'identifier': identifier.trim()}),
        )
        .timeout(const Duration(seconds: 20));
    final data = _decodeResponse(res, triggerUnauth: false) as Map<String, dynamic>;
    return DualOtpResponse.fromJson(data);
  }

  Future<({String token, AdminAccount user, String message})> verifyDualOtp({
    required int userId,
    required String emailOtp,
    required String mobileOtp,
  }) async {
    final res = await _client
        .post(
          _uri('/admin/auth/verify-dual-otp'),
          headers: _headers(),
          body: jsonEncode({
            'userId': userId,
            'emailOtp': emailOtp.trim(),
            'mobileOtp': mobileOtp.trim(),
          }),
        )
        .timeout(const Duration(seconds: 20));
    final data = _decodeResponse(res, triggerUnauth: false) as Map<String, dynamic>;
    return (
      token: data['token']?.toString() ?? '',
      user: AdminAccount.fromJson(data['user'] as Map<String, dynamic>),
      message: data['message']?.toString() ?? 'Verified',
    );
  }

  Future<AdminAccount?> checkSession() async {
    final res = await _client
        .get(_uri('/admin/auth/session'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 10));
    final data = _decodeResponse(res, triggerUnauth: false);
    if (data is Map<String, dynamic> && data['valid'] == true && data['user'] is Map) {
      return AdminAccount.fromJson(data['user'] as Map<String, dynamic>);
    }
    return null;
  }

  // ── 2. Dashboard & Reports ────────────────────────────────────────────────

  Future<AdminDashboardStats> getDashboardStats() async {
    final res = await _client
        .get(_uri('/admin/dashboard'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return AdminDashboardStats.fromJson(data);
  }

  Future<({String csv, String filename})> downloadReportCsv(String type) async {
    final res = await _client
        .get(_uri('/admin/reports/csv', {'type': type}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 20));
    if (res.statusCode == 401) {
      onUnauthorized?.call();
      throw ApiException('Session expired', 401);
    }
    if (res.statusCode < 200 || res.statusCode >= 300) {
      _decodeResponse(res);
    }
    var filename = '${type}_report.csv';
    final disp = res.headers['content-disposition'];
    if (disp != null) {
      final match = RegExp(r'filename="?([^"]+)"?').firstMatch(disp);
      if (match != null && match.group(1) != null) {
        filename = match.group(1)!;
      }
    }
    return (csv: res.body, filename: filename);
  }

  // ── 3. Feature Flags ──────────────────────────────────────────────────────

  Future<Map<String, bool>> getFeatureFlags() async {
    final res = await _client
        .get(_uri('/admin/feature-flags'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    final raw = data['flags'] as Map? ?? {};
    return raw.map((k, v) => MapEntry(k.toString(), v == true));
  }

  Future<void> updateFeatureFlag(String key, bool isEnabled) async {
    final res = await _client
        .patch(
          _uri('/admin/feature-flags/$key'),
          headers: _headers(),
          body: jsonEncode({'is_enabled': isEnabled}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 4. Hero Banners ───────────────────────────────────────────────────────

  Future<List<HeroBanner>> getBanners() async {
    final res = await _client
        .get(_uri('/admin/banners'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    final list = data['banners'] as List? ?? [];
    return list.map((e) => HeroBanner.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<HeroBanner> saveBanner({
    int? id,
    required String title,
    required String subtitle,
    required String badgeText,
    required String linkUrl,
    required String buttonText,
    required int displayOrder,
    required bool isActive,
    String? imageUrl,
    Uint8List? imageBytes,
    String? imageFileName,
  }) async {
    final method = id == null ? 'POST' : 'PUT';
    final path = id == null ? '/admin/banners' : '/admin/banners/$id';
    final req = http.MultipartRequest(method, _uri(path));

    final token = getToken();
    if (token != null && token.isNotEmpty) {
      req.headers['Authorization'] = 'Bearer $token';
    }

    req.fields['title'] = title.trim();
    req.fields['subtitle'] = subtitle.trim();
    req.fields['badge_text'] = badgeText.trim();
    req.fields['link_url'] = linkUrl.trim();
    req.fields['button_text'] = buttonText.trim();
    req.fields['display_order'] = displayOrder.toString();
    req.fields['is_active'] = isActive.toString();

    if (imageBytes != null && imageFileName != null) {
      final ext = imageFileName.split('.').last.toLowerCase();
      final subtype = ext == 'png'
          ? 'png'
          : ext == 'webp'
              ? 'webp'
              : ext == 'gif'
                  ? 'gif'
                  : 'jpeg';
      req.files.add(
        http.MultipartFile.fromBytes(
          'image',
          imageBytes,
          filename: imageFileName,
          contentType: MediaType('image', subtype),
        ),
      );
    } else if (imageUrl != null && imageUrl.trim().isNotEmpty) {
      req.fields['image_url'] = imageUrl.trim();
    }

    final streamed = await req.send().timeout(const Duration(seconds: 30));
    final res = await http.Response.fromStream(streamed);
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return HeroBanner.fromJson(data['banner'] as Map<String, dynamic>);
  }

  Future<void> toggleBannerActive(int id, bool isActive) async {
    final req = http.MultipartRequest('PUT', _uri('/admin/banners/$id'));
    final token = getToken();
    if (token != null && token.isNotEmpty) {
      req.headers['Authorization'] = 'Bearer $token';
    }
    req.fields['is_active'] = isActive.toString();
    final streamed = await req.send().timeout(const Duration(seconds: 15));
    final res = await http.Response.fromStream(streamed);
    _decodeResponse(res);
  }

  Future<void> deleteBanner(int id) async {
    final res = await _client
        .delete(_uri('/admin/banners/$id'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> reorderBanners(List<int> bannerIds) async {
    final res = await _client
        .post(
          _uri('/admin/banners/reorder'),
          headers: _headers(),
          body: jsonEncode({'bannerIds': bannerIds}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 5. Promotions ─────────────────────────────────────────────────────────

  Future<List<PromotionItem>> getPromotions({String? status}) async {
    final res = await _client
        .get(_uri('/admin/promotions', {'status': status}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    final list = data['promotions'] as List? ?? [];
    return list
        .map((e) => PromotionItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updatePromotionStatus({
    required int id,
    required String status,
    String? adminNote,
  }) async {
    final res = await _client
        .patch(
          _uri('/admin/promotions/$id/status'),
          headers: _headers(),
          body: jsonEncode({'status': status, 'admin_note': adminNote}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 6. KYC Applications ───────────────────────────────────────────────────

  Future<List<KycApplication>> getKycApplications({
    String? status,
    String? search,
  }) async {
    final res = await _client
        .get(
          _uri('/admin/kyc', {
            if (status != null && status != 'all') 'status': status,
            'search': search,
          }),
          headers: _headers(jsonBody: false),
        )
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => KycApplication.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> approveKyc(int userId) async {
    final res = await _client
        .post(_uri('/admin/kyc/$userId/approve'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> rejectKyc(int userId, String reason) async {
    final res = await _client
        .post(
          _uri('/admin/kyc/$userId/reject'),
          headers: _headers(),
          body: jsonEncode({'reason': reason}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 7. Support Tickets ────────────────────────────────────────────────────

  Future<List<SupportTicket>> getTickets({String? status}) async {
    final res = await _client
        .get(_uri('/admin/tickets', {'status': status}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    final list = data['tickets'] as List? ?? [];
    return list
        .map((e) => SupportTicket.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateTicket({
    required int id,
    String? status,
    String? priority,
  }) async {
    final body = <String, dynamic>{};
    if (status != null) body['status'] = status;
    if (priority != null) body['priority'] = priority;
    final res = await _client
        .patch(_uri('/admin/tickets/$id'), headers: _headers(), body: jsonEncode(body))
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 8. Fraud Reports ──────────────────────────────────────────────────────

  Future<List<FraudReport>> getFraudReports() async {
    final res = await _client
        .get(_uri('/admin/reports'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => FraudReport.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateFraudReportStatus(int id, String status) async {
    final res = await _client
        .patch(
          _uri('/admin/reports/$id/status'),
          headers: _headers(),
          body: jsonEncode({'status': status}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 9. Service Requests ───────────────────────────────────────────────────

  Future<List<ServiceRequestItem>> getServiceRequests() async {
    final res = await _client
        .get(_uri('/admin/services'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res);
    final list = data is Map ? (data['requests'] as List? ?? []) : (data as List? ?? []);
    return list
        .map((e) => ServiceRequestItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateServiceRequestStatus(int id, String status) async {
    final res = await _client
        .patch(
          _uri('/admin/services/$id'),
          headers: _headers(),
          body: jsonEncode({'status': status}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 10. Deal Funnel & Analytics ───────────────────────────────────────────

  Future<DealFunnelStats> getDealFunnelStats(int periodDays) async {
    final res = await _client
        .get(_uri('/admin/deals', {'period': '$periodDays'}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return DealFunnelStats.fromJson(data);
  }

  Future<AnalyticsFunnel> getAnalyticsFunnel() async {
    final res = await _client
        .get(_uri('/analytics/funnel'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return AnalyticsFunnel.fromJson(data);
  }

  Future<List<TrendingEquipmentItem>> getTrendingEquipment() async {
    final res = await _client
        .get(_uri('/analytics/trending'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => TrendingEquipmentItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<DemandReportsData> getDemandReports() async {
    final res = await _client
        .get(_uri('/analytics/demand'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return DemandReportsData.fromJson(data);
  }

  Future<GeographicAnalyticsData> getGeographicAnalytics() async {
    final res = await _client
        .get(_uri('/analytics/geographic'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final data = _decodeResponse(res) as Map<String, dynamic>;
    return GeographicAnalyticsData.fromJson(data);
  }

  // ── 11. Users ─────────────────────────────────────────────────────────────

  Future<List<PlatformUser>> getUsers({
    String? search,
    String? role,
    String? status,
  }) async {
    final res = await _client
        .get(
          _uri('/admin/users', {
            'search': search,
            'role': role,
            'status': status,
          }),
          headers: _headers(jsonBody: false),
        )
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => PlatformUser.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> suspendUser(int id) async {
    final res = await _client
        .patch(_uri('/admin/users/$id/suspend'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> reactivateUser(int id) async {
    final res = await _client
        .patch(_uri('/admin/users/$id/reactivate'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> togglePaidPromotionsAccess(int id, bool enabled) async {
    final res = await _client
        .patch(
          _uri('/admin/users/$id/paid-promotions'),
          headers: _headers(),
          body: jsonEncode({'enabled': enabled}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 12. Security, IP Blacklist & Audit Logs ───────────────────────────────

  Future<List<LoginHistoryRecord>> getLoginHistory({String? search}) async {
    final res = await _client
        .get(_uri('/admin/login-history', {'search': search}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => LoginHistoryRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<IpBlacklistRecord>> getIpBlacklist() async {
    final res = await _client
        .get(_uri('/admin/ip-blacklist'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => IpBlacklistRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> addIpToBlacklist(String ipAddress, String reason) async {
    final res = await _client
        .post(
          _uri('/admin/ip-blacklist'),
          headers: _headers(),
          body: jsonEncode({'ip_address': ipAddress.trim(), 'reason': reason.trim()}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> removeIpFromBlacklist(String ip) async {
    final encoded = Uri.encodeComponent(ip);
    final res = await _client
        .delete(_uri('/admin/ip-blacklist/$encoded'),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<List<AuditLogRecord>> getAuditLogs({int limit = 50}) async {
    final res = await _client
        .get(_uri('/admin/audit-logs', {'limit': '$limit'}),
            headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => AuditLogRecord.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // ── 13. Notifications ─────────────────────────────────────────────────────

  Future<List<AdminNotificationItem>> getNotifications() async {
    final res = await _client
        .get(_uri('/admin/notifications'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => AdminNotificationItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> markNotificationRead(int id) async {
    final res = await _client
        .put(_uri('/admin/notifications/$id/read'), headers: _headers())
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  // ── 14. Listings & Categories ─────────────────────────────────────────────

  Future<List<EquipmentListing>> getListings() async {
    final res = await _client
        .get(_uri('/admin/listings'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => EquipmentListing.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> updateListingStatus(String id, String status) async {
    final res = await _client
        .patch(
          _uri('/admin/listings/$id/status'),
          headers: _headers(),
          body: jsonEncode({'status': status}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<List<EquipmentCategory>> getCategories() async {
    final res = await _client
        .get(_uri('/admin/categories'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    final list = _decodeResponse(res) as List? ?? [];
    return list
        .map((e) => EquipmentCategory.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> createCategory(String name, String description) async {
    final res = await _client
        .post(
          _uri('/admin/categories'),
          headers: _headers(),
          body: jsonEncode({'name': name.trim(), 'description': description.trim()}),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> updateCategory({
    required int id,
    String? name,
    String? description,
    bool? isActive,
  }) async {
    final res = await _client
        .put(
          _uri('/admin/categories/$id'),
          headers: _headers(),
          body: jsonEncode({
            if (name != null) 'name': name.trim(),
            if (description != null) 'description': description.trim(),
            'is_active': ?isActive,
          }),
        )
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  Future<void> deleteCategory(int id) async {
    final res = await _client
        .delete(_uri('/admin/categories/$id'), headers: _headers(jsonBody: false))
        .timeout(const Duration(seconds: 15));
    _decodeResponse(res);
  }

  /// Helper to resolve `/uploads/...` against active baseUrl.
  String resolveMedia(String? path) => ApiConfig.resolveMediaUrl(baseUrl, path);
}
