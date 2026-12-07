import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core/api_constants.dart';
import '../models/user_model.dart';
import 'session_manager.dart';

class KycStatusModel {
  final String status; // 'Approved', 'Pending', 'Rejected', 'Not Submitted'
  final String? documentType;
  final String? submittedAt;
  final String? rejectionReason;

  KycStatusModel({
    required this.status,
    this.documentType,
    this.submittedAt,
    this.rejectionReason,
  });

  factory KycStatusModel.fromJson(Map<String, dynamic> json) {
    return KycStatusModel(
      status: json['status'] ?? 'Not Submitted',
      documentType: json['document_type'],
      submittedAt: json['submitted_at'],
      rejectionReason: json['rejection_reason'],
    );
  }
}

class KycService {
  static Future<KycStatusModel> getKycStatus() async {
    final token = SessionManager.token;
    if (token == null) {
      return KycStatusModel(status: 'Not Submitted');
    }

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/user/kyc/status');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        return KycStatusModel.fromJson(decoded);
      }
    } catch (_) {}
    return KycStatusModel(status: 'Not Submitted');
  }

  static Future<Map<String, dynamic>> submitKyc({
    required String documentType,
    String? documentNumber,
    String? companyName,
    List<int>? fileBytes,
    String? fileName,
  }) async {
    final token = SessionManager.token;
    if (token == null) {
      throw Exception('Authentication required.');
    }

    final url = Uri.parse('${ApiConstants.baseUrl}/user/kyc');
    final request = http.MultipartRequest('POST', url);
    request.headers['Authorization'] = 'Bearer $token';

    request.fields['document_type'] = documentType;
    if (companyName != null && companyName.trim().isNotEmpty) {
      request.fields['company_name'] = companyName.trim();
    }
    if (documentNumber != null && documentNumber.trim().isNotEmpty) {
      request.fields['document_url'] = 'DOC:$documentType:${documentNumber.trim()}';
    }

    if (fileBytes != null && fileName != null) {
      request.files.add(
        http.MultipartFile.fromBytes(
          'document_file',
          fileBytes,
          filename: fileName,
        ),
      );
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final decoded = jsonDecode(response.body);
      throw Exception(decoded['error'] ?? 'KYC submission failed');
    }
  }

  /// Upgrades current authenticated user to seller role and marks KYC approved
  static Future<UserModel> becomeSeller() async {
    final token = SessionManager.token;
    if (token == null) {
      throw Exception('Authentication required.');
    }

    final url = Uri.parse('${ApiConstants.baseUrl}/user/become-seller');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded['user'] is Map<String, dynamic>) {
        final updatedUser = UserModel.fromJson(decoded['user']);
        await SessionManager.updateUser(updatedUser);
        return updatedUser;
      } else if (SessionManager.currentUser != null) {
        final upgraded = SessionManager.currentUser!.copyWith(role: 'seller');
        await SessionManager.updateUser(upgraded);
        return upgraded;
      }
    }
    throw Exception('Failed to upgrade seller status');
  }
}
