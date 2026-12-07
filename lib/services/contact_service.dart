import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';

class ContactService {
  static Future<Map<String, dynamic>> submitContactMessage({
    required String name,
    required String email,
    required String phone,
    required String subject,
    required String message,
  }) async {
    final url = Uri.parse('${ApiConstants.baseUrl}/contact');
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'phone': phone,
        'subject': subject,
        'message': message,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'Failed to send message');
    }
  }
}
