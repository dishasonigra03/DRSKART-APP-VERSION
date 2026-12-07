import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../core/api_client.dart';
import '../core/api_constants.dart';
import '../models/equipment_model.dart';
import 'session_manager.dart';

class EquipmentListResult {
  final List<EquipmentModel> equipment;
  final int total;
  final int page;
  final int pages;

  EquipmentListResult({
    required this.equipment,
    required this.total,
    required this.page,
    required this.pages,
  });
}

class EquipmentService {
  /// Fetches public equipment listings with filters, text search, pagination
  static Future<EquipmentListResult> listEquipment({
    String? category,
    String? condition,
    String? city,
    String? brand,
    String? search,
    String? sort,
    double? minPrice,
    double? maxPrice,
    int page = 1,
    int limit = 20,
  }) async {
    final query = <String, dynamic>{
      'page': page,
      'limit': limit,
      if (category != null && category.isNotEmpty && category != 'All')
        'category': category,
      if (condition != null && condition.isNotEmpty) 'condition': condition,
      if (city != null && city.isNotEmpty) 'city': city,
      if (brand != null && brand.isNotEmpty) 'brand': brand,
      if (search != null && search.isNotEmpty) 'search': search,
      if (sort != null && sort.isNotEmpty) 'sort': sort,
      if (minPrice != null) 'minPrice': minPrice,
      if (maxPrice != null) 'maxPrice': maxPrice,
    };

    final response = await ApiClient.get(
      ApiConstants.equipment,
      queryParams: query,
    );

    List<EquipmentModel> list = [];
    int total = 0;
    int pages = 1;

    if (response is Map) {
      if (response['data'] is List) {
        list = (response['data'] as List)
            .map((item) =>
                EquipmentModel.fromJson(Map<String, dynamic>.from(item)))
            .toList();
      }
      if (response['pagination'] is Map) {
        total = response['pagination']['total'] ?? list.length;
        pages = response['pagination']['pages'] ?? 1;
      }
    }

    return EquipmentListResult(
      equipment: list,
      total: total,
      page: page,
      pages: pages,
    );
  }

  /// Fetches single equipment post details by ID
  static Future<EquipmentModel> getSingleEquipment(dynamic id) async {
    final response = await ApiClient.get('${ApiConstants.equipment}/$id');
    if (response is Map && response['post'] is Map) {
      final postData = Map<String, dynamic>.from(response['post']);
      if (response['images'] is List) {
        postData['images'] = response['images'];
      }
      return EquipmentModel.fromJson(postData);
    }
    return EquipmentModel.fromJson(response as Map<String, dynamic>);
  }

  /// Fetches seller's own equipment listings
  static Future<List<EquipmentModel>> getMyEquipment() async {
    final response = await ApiClient.get(ApiConstants.myEquipment);
    if (response is Map) {
      final listData = response['data'] ?? response['posts'];
      if (listData is List) {
        return listData
            .map((item) =>
                EquipmentModel.fromJson(Map<String, dynamic>.from(item)))
            .toList();
      }
    } else if (response is List) {
      return response
          .map((item) =>
              EquipmentModel.fromJson(Map<String, dynamic>.from(item)))
          .toList();
    }
    return [];
  }

  /// Creates a new equipment listing with images
  static Future<EquipmentModel> createEquipment({
    required String title,
    required String category,
    required String brand,
    required String model,
    required String condition,
    required double price,
    required String city,
    String? state,
    String? description,
    int? manufacturingYear,
    List<XFile> images = const [],
  }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.equipment}');
    final request = http.MultipartRequest('POST', uri);

    final token = SessionManager.token;
    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    request.fields['title'] = title.trim();
    request.fields['category'] = category.trim();
    request.fields['brand'] = brand.trim();
    request.fields['model'] = model.trim();
    request.fields['condition'] = condition.trim();
    request.fields['price'] = price.toInt().toString();
    request.fields['city'] = city.trim();
    if (state != null && state.trim().isNotEmpty) {
      request.fields['state'] = state.trim();
    }
    if (description != null && description.trim().isNotEmpty) {
      request.fields['description'] = description.trim();
    }
    if (manufacturingYear != null) {
      request.fields['manufacturingYear'] = manufacturingYear.toString();
    }

    // Attach images
    for (int i = 0; i < images.length && i < 10; i++) {
      final file = images[i];
      final bytes = await file.readAsBytes();
      final multipartFile = http.MultipartFile.fromBytes(
        'images',
        bytes,
        filename: file.name.isNotEmpty ? file.name : 'image_$i.jpg',
      );
      request.files.add(multipartFile);
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    final body = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body is Map && body['post'] is Map) {
        final postMap = Map<String, dynamic>.from(body['post']);
        if (body['images'] is List) postMap['images'] = body['images'];
        return EquipmentModel.fromJson(postMap);
      }
      return EquipmentModel.fromJson(body as Map<String, dynamic>);
    } else {
      final msg = body is Map && body['error'] != null
          ? body['error'].toString()
          : 'Failed to create listing';
      throw ApiException(message: msg, statusCode: response.statusCode);
    }
  }

  /// Updates an existing equipment post
  static Future<EquipmentModel> updateEquipment({
    required dynamic id,
    String? title,
    String? category,
    String? brand,
    String? model,
    String? condition,
    double? price,
    String? city,
    String? state,
    String? description,
    int? manufacturingYear,
  }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.equipment}/$id');
    final request = http.MultipartRequest('PUT', uri);

    final token = SessionManager.token;
    if (token != null && token.isNotEmpty) {
      request.headers['Authorization'] = 'Bearer $token';
    }

    if (title != null) request.fields['title'] = title.trim();
    if (category != null) request.fields['category'] = category.trim();
    if (brand != null) request.fields['brand'] = brand.trim();
    if (model != null) request.fields['model'] = model.trim();
    if (condition != null) request.fields['condition'] = condition.trim();
    if (price != null) request.fields['price'] = price.toInt().toString();
    if (city != null) request.fields['city'] = city.trim();
    if (state != null) request.fields['state'] = state.trim();
    if (description != null) request.fields['description'] = description.trim();
    if (manufacturingYear != null) {
      request.fields['manufacturingYear'] = manufacturingYear.toString();
    }

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);
    final body = jsonDecode(response.body);

    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body is Map && body['post'] is Map) {
        final postMap = Map<String, dynamic>.from(body['post']);
        if (body['images'] is List) postMap['images'] = body['images'];
        return EquipmentModel.fromJson(postMap);
      }
      return EquipmentModel.fromJson(body as Map<String, dynamic>);
    } else {
      final msg = body is Map && body['error'] != null
          ? body['error'].toString()
          : 'Failed to update equipment';
      throw ApiException(message: msg, statusCode: response.statusCode);
    }
  }

  /// Deletes an equipment post (soft delete / archive)
  static Future<void> deleteEquipment(dynamic id) async {
    await ApiClient.delete('${ApiConstants.equipment}/$id');
  }

  /// Updates status of an equipment post (Active, Draft, Sold, Archived)
  static Future<void> updateStatus(dynamic id, String status) async {
    await ApiClient.patch(
      '${ApiConstants.equipment}/$id/status',
      body: {'status': status},
    );
  }
}
