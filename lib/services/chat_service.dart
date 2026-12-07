import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import 'session_manager.dart';

class ChatRoomModel {
  final int id;
  final int inquiryId;
  final int buyerId;
  final int sellerId;
  final dynamic equipmentPostId;
  final String? equipmentName;
  final String createdAt;
  final String? inquiryStatus;

  ChatRoomModel({
    required this.id,
    required this.inquiryId,
    required this.buyerId,
    required this.sellerId,
    this.equipmentPostId,
    this.equipmentName,
    required this.createdAt,
    this.inquiryStatus,
  });

  factory ChatRoomModel.fromJson(Map<String, dynamic> json) {
    return ChatRoomModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      inquiryId: json['inquiry_id'] is int ? json['inquiry_id'] : int.tryParse(json['inquiry_id']?.toString() ?? '0') ?? 0,
      buyerId: json['buyer_id'] is int ? json['buyer_id'] : int.tryParse(json['buyer_id']?.toString() ?? '0') ?? 0,
      sellerId: json['seller_id'] is int ? json['seller_id'] : int.tryParse(json['seller_id']?.toString() ?? '0') ?? 0,
      equipmentPostId: json['equipment_post_id'],
      equipmentName: json['equipment_name'] ?? json['equipment_title'],
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
      inquiryStatus: json['inquiry_status'] ?? json['status'],
    );
  }
}

class ChatMessageModel {
  final int id;
  final int roomId;
  final int senderId;
  final String message;
  final bool isRead;
  final String createdAt;

  ChatMessageModel({
    required this.id,
    required this.roomId,
    required this.senderId,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      roomId: json['room_id'] is int ? json['room_id'] : int.tryParse(json['room_id']?.toString() ?? '0') ?? 0,
      senderId: json['sender_id'] is int ? json['sender_id'] : int.tryParse(json['sender_id']?.toString() ?? '0') ?? 0,
      message: json['message'] ?? '',
      isRead: json['is_read'] == true,
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
    );
  }
}

class ChatService {
  static Future<List<ChatRoomModel>> getRooms() async {
    final token = SessionManager.token;
    if (token == null) return [];

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/chat/rooms');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final list = decoded is List ? decoded : (decoded['rooms'] as List?) ?? [];
        return list.map((item) => ChatRoomModel.fromJson(item)).toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<List<ChatMessageModel>> getMessages(int roomId) async {
    final token = SessionManager.token;
    if (token == null) return [];

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/chat/rooms/$roomId/messages');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        final list = decoded is List ? decoded : (decoded['messages'] as List?) ?? [];
        return list.map((item) => ChatMessageModel.fromJson(item)).toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<ChatMessageModel> sendMessage(int roomId, String message) async {
    final token = SessionManager.token;
    if (token == null) throw Exception('Authentication required');

    final url = Uri.parse('${ApiConstants.baseUrl}/chat/rooms/$roomId/messages');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'message': message}),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final decoded = jsonDecode(response.body);
      final msgJson = decoded['message'] ?? decoded;
      return ChatMessageModel.fromJson(msgJson);
    } else {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'Failed to send message');
    }
  }

  static Future<void> lockDeal(int inquiryId) async {
    final token = SessionManager.token;
    if (token == null) throw Exception('Authentication required');

    final url = Uri.parse('${ApiConstants.baseUrl}/inquiries/$inquiryId/status');
    final response = await http.patch(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'status': 'Deal Locked'}),
    );

    if (response.statusCode != 200) {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'Failed to lock deal');
    }
  }
}
