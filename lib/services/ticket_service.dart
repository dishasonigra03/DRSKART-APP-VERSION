import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import 'session_manager.dart';

class SupportTicketModel {
  final int id;
  final int userId;
  final String subject;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String createdAt;
  final String? updatedAt;

  SupportTicketModel({
    required this.id,
    required this.userId,
    required this.subject,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.createdAt,
    this.updatedAt,
  });

  factory SupportTicketModel.fromJson(Map<String, dynamic> json) {
    return SupportTicketModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      userId: json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id']?.toString() ?? '0') ?? 0,
      subject: json['subject'] ?? '',
      description: json['description'] ?? '',
      category: json['category'] ?? 'General',
      priority: json['priority'] ?? 'Medium',
      status: json['status'] ?? 'Open',
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
      updatedAt: json['updated_at'],
    );
  }
}

class TicketService {
  static Future<List<SupportTicketModel>> getMyTickets() async {
    final token = SessionManager.token;
    if (token == null) return [];

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/tickets/mine');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final list = (decoded['tickets'] as List?) ?? [];
        return list.map((item) => SupportTicketModel.fromJson(item)).toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<Map<String, dynamic>> createTicket({
    required String subject,
    required String description,
    required String category,
    required String priority,
  }) async {
    final token = SessionManager.token;
    if (token == null) throw Exception('Authentication required');

    final url = Uri.parse('${ApiConstants.baseUrl}/tickets');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'subject': subject,
        'description': description,
        'category': category,
        'priority': priority,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'Failed to create support ticket');
    }
  }
}
