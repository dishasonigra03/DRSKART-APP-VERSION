import '../core/api_constants.dart';

class EquipmentImage {
  final dynamic id;
  final String imageUrl;
  final String mediaType;

  EquipmentImage({
    this.id,
    required this.imageUrl,
    this.mediaType = 'image',
  });

  factory EquipmentImage.fromJson(Map<String, dynamic> json) {
    return EquipmentImage(
      id: json['id'],
      imageUrl: json['image_url']?.toString() ?? '',
      mediaType: json['media_type']?.toString() ?? 'image',
    );
  }

  String get fullUrl {
    if (imageUrl.startsWith('http://') || imageUrl.startsWith('https://')) {
      return imageUrl;
    }
    final base = ApiConstants.baseUrl.replaceAll('/api', '');
    return '$base$imageUrl';
  }

  String get resolvedUrl => fullUrl;
}

class EquipmentModel {
  final dynamic id;
  final dynamic sellerId;
  final String title;
  final String? description;
  final String category;
  final String brand;
  final String model;
  final dynamic manufacturingYear;
  final String condition;
  final double? price;
  final String city;
  final String? state;
  final String? country;
  final String status;
  final String? sellerEmail;
  final bool isSponsored;
  final List<EquipmentImage> images;

  EquipmentModel({
    required this.id,
    this.sellerId,
    required this.title,
    this.description,
    required this.category,
    required this.brand,
    required this.model,
    this.manufacturingYear,
    required this.condition,
    this.price,
    required this.city,
    this.state,
    this.country,
    this.status = 'Active',
    this.sellerEmail,
    this.isSponsored = false,
    this.images = const [],
  });

  String get formattedPrice {
    if (price == null || price == 0) {
      return 'Price on Request';
    }
    // Format Indian style currency
    final p = price!.toInt();
    final s = p.toString();
    if (s.length <= 3) return '₹ $s';
    final lastThree = s.substring(s.length - 3);
    var remaining = s.substring(0, s.length - 3);
    final groups = <String>[];
    while (remaining.length > 2) {
      groups.insert(0, remaining.substring(remaining.length - 2));
      remaining = remaining.substring(0, remaining.length - 2);
    }
    if (remaining.isNotEmpty) groups.insert(0, remaining);
    return '₹ ${groups.join(',')},$lastThree';
  }

  String get primaryImageUrl {
    if (images.isNotEmpty && images.first.imageUrl.isNotEmpty) {
      return images.first.fullUrl;
    }
    return 'assets/images/mri_machine.png';
  }

  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    List<EquipmentImage> parsedImages = [];
    if (json['images'] is List) {
      for (final img in json['images']) {
        if (img is Map<String, dynamic>) {
          parsedImages.add(EquipmentImage.fromJson(img));
        } else if (img is String) {
          parsedImages.add(EquipmentImage(imageUrl: img));
        }
      }
    }

    double? parsedPrice;
    if (json['price'] != null) {
      parsedPrice = double.tryParse(json['price'].toString());
    }

    return EquipmentModel(
      id: json['id'],
      sellerId: json['seller_id'],
      title: json['title']?.toString() ?? 'Medical Equipment',
      description: json['description']?.toString(),
      category: json['category']?.toString() ?? 'Other',
      brand: json['brand']?.toString() ?? '',
      model: json['model']?.toString() ?? '',
      manufacturingYear: json['manufacturing_year'],
      condition: json['condition']?.toString() ?? 'Used',
      price: parsedPrice,
      city: json['city']?.toString() ?? 'India',
      state: json['state']?.toString(),
      country: json['country']?.toString(),
      status: json['status']?.toString() ?? 'Active',
      sellerEmail: json['seller_email']?.toString(),
      isSponsored: json['is_sponsored'] == true,
      images: parsedImages,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'seller_id': sellerId,
      'title': title,
      'description': description,
      'category': category,
      'brand': brand,
      'model': model,
      'manufacturing_year': manufacturingYear,
      'condition': condition,
      'price': price,
      'city': city,
      'state': state,
      'country': country,
      'status': status,
      'seller_email': sellerEmail,
      'is_sponsored': isSponsored,
      'images': images.map((i) => {'id': i.id, 'image_url': i.imageUrl, 'media_type': i.mediaType}).toList(),
    };
  }
}
