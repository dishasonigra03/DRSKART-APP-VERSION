import '../core/api_client.dart';
import '../core/api_constants.dart';

class InquiryService {
  /// Submits an inquiry for an equipment listing
  static Future<Map<String, dynamic>> createInquiry({
    required dynamic equipmentPostId,
    String? message,
  }) async {
    final response = await ApiClient.post(
      ApiConstants.inquiries,
      body: {
        'equipment_post_id': equipmentPostId,
        if (message != null && message.trim().isNotEmpty)
          'message': message.trim(),
      },
    );

    return response as Map<String, dynamic>;
  }

  /// Fetches inquiries submitted by the current user
  static Future<List<dynamic>> getBuyerInquiries() async {
    final response = await ApiClient.get(ApiConstants.buyerInquiries);
    if (response is List) {
      return response;
    }
    return [];
  }

  /// Fetches inquiries received on seller's equipment listings
  static Future<List<dynamic>> getSellerInquiries() async {
    final response = await ApiClient.get(ApiConstants.sellerInquiries);
    if (response is List) {
      return response;
    }
    return [];
  }
}
