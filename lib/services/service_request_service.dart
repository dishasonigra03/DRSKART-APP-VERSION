import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import 'session_manager.dart';

class ServiceRequestModel {
  final int id;
  final int userId;
  final String equipmentType;
  final String issueDescription;
  final String? contactName;
  final String? contactPhone;
  final String? city;
  final String status;
  final String createdAt;

  ServiceRequestModel({
    required this.id,
    required this.userId,
    required this.equipmentType,
    required this.issueDescription,
    this.contactName,
    this.contactPhone,
    this.city,
    required this.status,
    required this.createdAt,
  });

  factory ServiceRequestModel.fromJson(Map<String, dynamic> json) {
    return ServiceRequestModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      userId: json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id']?.toString() ?? '0') ?? 0,
      equipmentType: json['equipment_type'] ?? 'Medical Equipment',
      issueDescription: json['issue_description'] ?? '',
      contactName: json['contact_name'],
      contactPhone: json['contact_phone'],
      city: json['city'],
      status: json['status'] ?? 'Pending',
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}

class ServiceRequestService {
  static Future<List<ServiceRequestModel>> getMyServiceRequests() async {
    final token = SessionManager.token;
    if (token == null) return [];

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/service-requests/my-requests');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final list = decoded is List ? decoded : (decoded['requests'] as List?) ?? [];
        return list.map((item) => ServiceRequestModel.fromJson(item)).toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<Map<String, dynamic>> createServiceRequest({
    required String equipmentType,
    required String issueDescription,
    String? contactName,
    String? contactPhone,
    String? city,
  }) async {
    final token = SessionManager.token;
    if (token == null) throw Exception('Authentication required');

    final url = Uri.parse('${ApiConstants.baseUrl}/service-requests');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'equipment_type': equipmentType,
        'issue_description': issueDescription,
        'contact_name': contactName,
        'contact_phone': contactPhone,
        'city': city,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'Failed to book service request');
    }
  }
}
