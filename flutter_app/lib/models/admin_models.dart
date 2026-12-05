int _asInt(dynamic value, [int fallback = 0]) {
  if (value == null) return fallback;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return int.tryParse(value.toString()) ?? fallback;
}

double _asDouble(dynamic value, [double fallback = 0]) {
  if (value == null) return fallback;
  if (value is double) return value;
  if (value is num) return value.toDouble();
  return double.tryParse(value.toString()) ?? fallback;
}

bool _asBool(dynamic value, [bool fallback = false]) {
  if (value == null) return fallback;
  if (value is bool) return value;
  if (value is num) return value != 0;
  final s = value.toString().toLowerCase().trim();
  if (s == 'true' || s == '1') return true;
  if (s == 'false' || s == '0') return false;
  return fallback;
}

String? _asStr(dynamic value) => value?.toString();

class AdminAccount {
  final int id;
  final String? email;
  final String? phone;
  final String role;
  final String? firstName;
  final String? lastName;
  final bool admin2Fa;

  AdminAccount({
    required this.id,
    this.email,
    this.phone,
    required this.role,
    this.firstName,
    this.lastName,
    this.admin2Fa = true,
  });

  factory AdminAccount.fromJson(Map<String, dynamic> json) => AdminAccount(
        id: _asInt(json['id']),
        email: _asStr(json['email']),
        phone: _asStr(json['phone']),
        role: _asStr(json['role']) ?? 'admin',
        firstName: _asStr(json['first_name']),
        lastName: _asStr(json['last_name']),
        admin2Fa: _asBool(json['admin2Fa'], true),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'phone': phone,
        'role': role,
        'first_name': firstName,
        'last_name': lastName,
        'admin2Fa': admin2Fa,
      };

  String get displayName {
    final full = [firstName, lastName]
        .where((s) => s != null && s.trim().isNotEmpty)
        .join(' ');
    return full.isNotEmpty ? full : 'Admin';
  }
}

class DualOtpResponse {
  final String message;
  final int userId;
  final String maskedEmail;
  final String maskedPhone;
  final bool emailDelivered;
  final bool phoneDelivered;

  DualOtpResponse({
    required this.message,
    required this.userId,
    required this.maskedEmail,
    required this.maskedPhone,
    required this.emailDelivered,
    required this.phoneDelivered,
  });

  factory DualOtpResponse.fromJson(Map<String, dynamic> json) => DualOtpResponse(
        message: _asStr(json['message']) ?? 'Codes sent',
        userId: _asInt(json['userId']),
        maskedEmail: _asStr(json['maskedEmail']) ?? '',
        maskedPhone: _asStr(json['maskedPhone']) ?? '',
        emailDelivered: _asBool(json['emailDelivered']),
        phoneDelivered: _asBool(json['phoneDelivered']),
      );
}

class AdminDashboardStats {
  final int totalUsers;
  final int totalSellers;
  final int totalListings;
  final int activeInquiries;
  final int pendingKyc;
  final int approvedKyc;
  final int pendingPromotions;
  final int openTickets;
  final Map<String, int> professions;

  AdminDashboardStats({
    required this.totalUsers,
    required this.totalSellers,
    required this.totalListings,
    required this.activeInquiries,
    required this.pendingKyc,
    required this.approvedKyc,
    required this.pendingPromotions,
    required this.openTickets,
    required this.professions,
  });

  factory AdminDashboardStats.fromJson(Map<String, dynamic> json) {
    final rawProf = json['professions'];
    final Map<String, int> profMap = {};
    if (rawProf is Map) {
      rawProf.forEach((k, v) {
        profMap[k.toString()] = _asInt(v);
      });
    }
    return AdminDashboardStats(
      totalUsers: _asInt(json['totalUsers']),
      totalSellers: _asInt(json['totalSellers']),
      totalListings: _asInt(json['totalListings']),
      activeInquiries: _asInt(json['activeInquiries']),
      pendingKyc: _asInt(json['pendingKyc']),
      approvedKyc: _asInt(json['approvedKyc']),
      pendingPromotions: _asInt(json['pendingPromotions']),
      openTickets: _asInt(json['openTickets']),
      professions: profMap,
    );
  }
}

class HeroBanner {
  final int id;
  final String title;
  final String subtitle;
  final String badgeText;
  final String imageUrl;
  final String linkUrl;
  final String buttonText;
  final int displayOrder;
  final bool isActive;
  final int viewsCount;
  final int clicksCount;
  final String? createdAt;

  HeroBanner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badgeText,
    required this.imageUrl,
    required this.linkUrl,
    required this.buttonText,
    required this.displayOrder,
    required this.isActive,
    required this.viewsCount,
    required this.clicksCount,
    this.createdAt,
  });

  factory HeroBanner.fromJson(Map<String, dynamic> json) => HeroBanner(
        id: _asInt(json['id']),
        title: _asStr(json['title']) ?? '',
        subtitle: _asStr(json['subtitle']) ?? '',
        badgeText: _asStr(json['badge_text']) ?? 'Featured Equipment',
        imageUrl: _asStr(json['image_url']) ?? '',
        linkUrl: _asStr(json['link_url']) ?? '/search',
        buttonText: _asStr(json['button_text']) ?? 'Explore Now',
        displayOrder: _asInt(json['display_order']),
        isActive: _asBool(json['is_active'], true),
        viewsCount: _asInt(json['views_count']),
        clicksCount: _asInt(json['clicks_count']),
        createdAt: _asStr(json['created_at']),
      );
}

class PromotionItem {
  final int id;
  final String equipmentPostId;
  final String type;
  final String status;
  final String? startsAt;
  final String? expiresAt;
  final String planName;
  final double planPrice;
  final int durationDays;
  final String equipmentTitle;
  final String equipmentCategory;
  final String sellerEmail;
  final String? sellerCompany;
  final String? paymentReference;
  final String? adminNote;
  final String createdAt;

  PromotionItem({
    required this.id,
    required this.equipmentPostId,
    required this.type,
    required this.status,
    this.startsAt,
    this.expiresAt,
    required this.planName,
    required this.planPrice,
    required this.durationDays,
    required this.equipmentTitle,
    required this.equipmentCategory,
    required this.sellerEmail,
    this.sellerCompany,
    this.paymentReference,
    this.adminNote,
    required this.createdAt,
  });

  factory PromotionItem.fromJson(Map<String, dynamic> json) => PromotionItem(
        id: _asInt(json['id']),
        equipmentPostId: _asStr(json['equipment_post_id']) ?? '',
        type: _asStr(json['type']) ?? 'sponsored',
        status: _asStr(json['status']) ?? 'Pending',
        startsAt: _asStr(json['starts_at']),
        expiresAt: _asStr(json['expires_at']),
        planName: _asStr(json['plan_name']) ?? 'Standard',
        planPrice: _asDouble(json['plan_price']),
        durationDays: _asInt(json['duration_days']),
        equipmentTitle: _asStr(json['equipment_title']) ?? 'Equipment',
        equipmentCategory: _asStr(json['equipment_category']) ?? '',
        sellerEmail: _asStr(json['seller_email']) ?? '',
        sellerCompany: _asStr(json['seller_company']),
        paymentReference: _asStr(json['payment_reference']),
        adminNote: _asStr(json['admin_note']),
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class KycApplication {
  final int kycId;
  final int userId;
  final String documentType;
  final String? documentUrl;
  final String? documentFileUrl;
  final String kycStatus;
  final String? rejectionReason;
  final String submittedAt;
  final String? reviewedAt;
  final String? email;
  final String? phone;
  final String role;
  final String userStatus;
  final String? userCreatedAt;
  final String? firstName;
  final String? lastName;
  final String? companyName;

  KycApplication({
    required this.kycId,
    required this.userId,
    required this.documentType,
    this.documentUrl,
    this.documentFileUrl,
    required this.kycStatus,
    this.rejectionReason,
    required this.submittedAt,
    this.reviewedAt,
    this.email,
    this.phone,
    required this.role,
    required this.userStatus,
    this.userCreatedAt,
    this.firstName,
    this.lastName,
    this.companyName,
  });

  factory KycApplication.fromJson(Map<String, dynamic> json) => KycApplication(
        kycId: _asInt(json['kyc_id'] ?? json['id']),
        userId: _asInt(json['user_id']),
        documentType: _asStr(json['document_type']) ?? 'Document',
        documentUrl: _asStr(json['document_url']),
        documentFileUrl: _asStr(json['document_file_url']),
        kycStatus: _asStr(json['kyc_status'] ?? json['status']) ?? 'Pending',
        rejectionReason: _asStr(json['rejection_reason']),
        submittedAt: _asStr(json['submitted_at']) ?? '',
        reviewedAt: _asStr(json['reviewed_at']),
        email: _asStr(json['email']),
        phone: _asStr(json['phone']),
        role: _asStr(json['role']) ?? 'user',
        userStatus: _asStr(json['user_status']) ?? 'Active',
        userCreatedAt: _asStr(json['user_created_at']),
        firstName: _asStr(json['first_name']),
        lastName: _asStr(json['last_name']),
        companyName: _asStr(json['company_name']),
      );

  String get displayName {
    final full = [firstName, lastName]
        .where((s) => s != null && s.trim().isNotEmpty)
        .join(' ');
    if (full.isNotEmpty) return full;
    if (companyName != null && companyName!.trim().isNotEmpty) return companyName!;
    if (email != null && email!.trim().isNotEmpty) return email!;
    if (phone != null && phone!.trim().isNotEmpty) return phone!;
    return 'User #$userId';
  }
}

class SupportTicket {
  final int id;
  final int userId;
  final String subject;
  final String description;
  final String category;
  final String priority;
  final String status;
  final String createdAt;
  final String userEmail;
  final String? userPhone;
  final String userRole;

  SupportTicket({
    required this.id,
    required this.userId,
    required this.subject,
    required this.description,
    required this.category,
    required this.priority,
    required this.status,
    required this.createdAt,
    required this.userEmail,
    this.userPhone,
    required this.userRole,
  });

  factory SupportTicket.fromJson(Map<String, dynamic> json) => SupportTicket(
        id: _asInt(json['id']),
        userId: _asInt(json['user_id']),
        subject: _asStr(json['subject']) ?? '',
        description: _asStr(json['description']) ?? '',
        category: _asStr(json['category']) ?? 'General',
        priority: _asStr(json['priority']) ?? 'Medium',
        status: _asStr(json['status']) ?? 'Open',
        createdAt: _asStr(json['created_at']) ?? '',
        userEmail: _asStr(json['user_email']) ?? '',
        userPhone: _asStr(json['user_phone']),
        userRole: _asStr(json['user_role']) ?? 'user',
      );
}

class FraudReport {
  final int id;
  final int reporterId;
  final int reportedUserId;
  final String? equipmentPostId;
  final String reason;
  final String? description;
  final String status;
  final String createdAt;
  final String? reporterEmail;
  final String? reporterFirstName;
  final String? reporterLastName;
  final String? sellerEmail;
  final String? sellerCompany;
  final String? equipmentTitle;
  final String? equipmentCategory;
  final String? equipmentStatus;

  FraudReport({
    required this.id,
    required this.reporterId,
    required this.reportedUserId,
    this.equipmentPostId,
    required this.reason,
    this.description,
    required this.status,
    required this.createdAt,
    this.reporterEmail,
    this.reporterFirstName,
    this.reporterLastName,
    this.sellerEmail,
    this.sellerCompany,
    this.equipmentTitle,
    this.equipmentCategory,
    this.equipmentStatus,
  });

  factory FraudReport.fromJson(Map<String, dynamic> json) => FraudReport(
        id: _asInt(json['id']),
        reporterId: _asInt(json['reporter_id']),
        reportedUserId: _asInt(json['reported_user_id']),
        equipmentPostId: _asStr(json['equipment_post_id']),
        reason: _asStr(json['reason']) ?? 'Suspicious Listing',
        description: _asStr(json['description']),
        status: _asStr(json['status']) ?? 'Pending',
        createdAt: _asStr(json['created_at']) ?? '',
        reporterEmail: _asStr(json['reporter_email']),
        reporterFirstName: _asStr(json['reporter_first_name']),
        reporterLastName: _asStr(json['reporter_last_name']),
        sellerEmail: _asStr(json['seller_email']),
        sellerCompany: _asStr(json['seller_company']),
        equipmentTitle: _asStr(json['equipment_title']),
        equipmentCategory: _asStr(json['equipment_category']),
        equipmentStatus: _asStr(json['equipment_status']),
      );
}

class ServiceRequestItem {
  final int id;
  final int userId;
  final String? equipmentType;
  final String issueDescription;
  final String? contactName;
  final String? contactPhone;
  final String? city;
  final String status;
  final int? assignedTo;
  final String createdAt;

  ServiceRequestItem({
    required this.id,
    required this.userId,
    this.equipmentType,
    required this.issueDescription,
    this.contactName,
    this.contactPhone,
    this.city,
    required this.status,
    this.assignedTo,
    required this.createdAt,
  });

  factory ServiceRequestItem.fromJson(Map<String, dynamic> json) => ServiceRequestItem(
        id: _asInt(json['id']),
        userId: _asInt(json['user_id']),
        equipmentType: _asStr(json['equipment_type']),
        issueDescription: _asStr(json['issue_description']) ?? '',
        contactName: _asStr(json['contact_name']),
        contactPhone: _asStr(json['contact_phone']),
        city: _asStr(json['city']),
        status: _asStr(json['status']) ?? 'Pending',
        assignedTo: json['assigned_to'] != null ? _asInt(json['assigned_to']) : null,
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class DealFunnelStats {
  final int totalInquiries;
  final int pending;
  final int inProgress;
  final int dealLocked;
  final int closed;

  DealFunnelStats({
    required this.totalInquiries,
    required this.pending,
    required this.inProgress,
    required this.dealLocked,
    required this.closed,
  });

  factory DealFunnelStats.fromJson(Map<String, dynamic> json) => DealFunnelStats(
        totalInquiries: _asInt(json['total_inquiries']),
        pending: _asInt(json['pending']),
        inProgress: _asInt(json['in_progress']),
        dealLocked: _asInt(json['deal_locked']),
        closed: _asInt(json['closed']),
      );

  double get conversionRate =>
      totalInquiries > 0 ? (dealLocked / totalInquiries) * 100.0 : 0.0;
}

class AnalyticsFunnel {
  final int search;
  final int view;
  final int inquiry;
  final int deal;

  AnalyticsFunnel({
    required this.search,
    required this.view,
    required this.inquiry,
    required this.deal,
  });

  factory AnalyticsFunnel.fromJson(Map<String, dynamic> json) {
    final map = json['funnel'] is Map<String, dynamic>
        ? json['funnel'] as Map<String, dynamic>
        : json;
    return AnalyticsFunnel(
      search: _asInt(map['search']),
      view: _asInt(map['view']),
      inquiry: _asInt(map['inquiry']),
      deal: _asInt(map['deal']),
    );
  }
}

class TrendingEquipmentItem {
  final String id;
  final String title;
  final String? category;
  final double price;
  final int viewCount;
  final int saveCount;
  final int inquiryCount;
  final int popularityScore;

  TrendingEquipmentItem({
    required this.id,
    required this.title,
    this.category,
    required this.price,
    required this.viewCount,
    required this.saveCount,
    required this.inquiryCount,
    required this.popularityScore,
  });

  factory TrendingEquipmentItem.fromJson(Map<String, dynamic> json) =>
      TrendingEquipmentItem(
        id: _asStr(json['id']) ?? '',
        title: _asStr(json['title']) ?? '',
        category: _asStr(json['category']),
        price: _asDouble(json['price']),
        viewCount: _asInt(json['view_count']),
        saveCount: _asInt(json['save_count']),
        inquiryCount: _asInt(json['inquiry_count']),
        popularityScore: _asInt(json['popularity_score']),
      );
}

class DemandReportsData {
  final List<Map<String, dynamic>> mostSearched;
  final List<Map<String, dynamic>> mostViewed;

  DemandReportsData({required this.mostSearched, required this.mostViewed});

  factory DemandReportsData.fromJson(Map<String, dynamic> json) => DemandReportsData(
        mostSearched: (json['mostSearched'] as List? ?? [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
        mostViewed: (json['mostViewed'] as List? ?? [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
      );
}

class GeographicAnalyticsData {
  final List<Map<String, dynamic>> demandByCity;
  final List<Map<String, dynamic>> demandByState;

  GeographicAnalyticsData({required this.demandByCity, required this.demandByState});

  factory GeographicAnalyticsData.fromJson(Map<String, dynamic> json) =>
      GeographicAnalyticsData(
        demandByCity: (json['demandByCity'] as List? ?? [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
        demandByState: (json['demandByState'] as List? ?? [])
            .map((e) => Map<String, dynamic>.from(e as Map))
            .toList(),
      );
}

class PlatformUser {
  final int id;
  final String? email;
  final String? phone;
  final bool isVerified;
  final String role;
  final String status;
  final String createdAt;
  final String? firstName;
  final String? lastName;
  final String? companyName;
  final String? kycStatus;
  final String? documentType;
  final bool paidPromotionsEnabled;

  PlatformUser({
    required this.id,
    this.email,
    this.phone,
    required this.isVerified,
    required this.role,
    required this.status,
    required this.createdAt,
    this.firstName,
    this.lastName,
    this.companyName,
    this.kycStatus,
    this.documentType,
    required this.paidPromotionsEnabled,
  });

  factory PlatformUser.fromJson(Map<String, dynamic> json) => PlatformUser(
        id: _asInt(json['id']),
        email: _asStr(json['email']),
        phone: _asStr(json['phone']),
        isVerified: _asBool(json['is_verified']),
        role: _asStr(json['role']) ?? 'user',
        status: _asStr(json['status']) ?? 'Active',
        createdAt: _asStr(json['created_at']) ?? '',
        firstName: _asStr(json['first_name']),
        lastName: _asStr(json['last_name']),
        companyName: _asStr(json['company_name']),
        kycStatus: _asStr(json['kyc_status']),
        documentType: _asStr(json['document_type']),
        paidPromotionsEnabled: _asBool(json['paid_promotions_enabled']),
      );

  String get displayName {
    final full = [firstName, lastName]
        .where((s) => s != null && s.trim().isNotEmpty)
        .join(' ');
    if (full.isNotEmpty) return full;
    if (companyName != null && companyName!.trim().isNotEmpty) return companyName!;
    return '—';
  }
}

class LoginHistoryRecord {
  final int id;
  final int userId;
  final String ipAddress;
  final String userAgent;
  final String createdAt;
  final String? email;
  final String? phone;
  final String role;

  LoginHistoryRecord({
    required this.id,
    required this.userId,
    required this.ipAddress,
    required this.userAgent,
    required this.createdAt,
    this.email,
    this.phone,
    required this.role,
  });

  factory LoginHistoryRecord.fromJson(Map<String, dynamic> json) =>
      LoginHistoryRecord(
        id: _asInt(json['id']),
        userId: _asInt(json['user_id']),
        ipAddress: _asStr(json['ip_address']) ?? 'Unknown',
        userAgent: _asStr(json['user_agent']) ?? 'Unknown',
        createdAt: _asStr(json['created_at']) ?? '',
        email: _asStr(json['email']),
        phone: _asStr(json['phone']),
        role: _asStr(json['role']) ?? 'user',
      );
}

class IpBlacklistRecord {
  final int id;
  final String ipAddress;
  final String? reason;
  final String createdAt;

  IpBlacklistRecord({
    required this.id,
    required this.ipAddress,
    this.reason,
    required this.createdAt,
  });

  factory IpBlacklistRecord.fromJson(Map<String, dynamic> json) => IpBlacklistRecord(
        id: _asInt(json['id']),
        ipAddress: _asStr(json['ip_address']) ?? '',
        reason: _asStr(json['reason']),
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class AuditLogRecord {
  final int id;
  final int? userId;
  final String action;
  final String? entityType;
  final String? entityId;
  final String? ipAddress;
  final String? userEmail;
  final String? userRole;
  final String createdAt;

  AuditLogRecord({
    required this.id,
    this.userId,
    required this.action,
    this.entityType,
    this.entityId,
    this.ipAddress,
    this.userEmail,
    this.userRole,
    required this.createdAt,
  });

  factory AuditLogRecord.fromJson(Map<String, dynamic> json) => AuditLogRecord(
        id: _asInt(json['id']),
        userId: json['user_id'] != null ? _asInt(json['user_id']) : null,
        action: _asStr(json['action']) ?? '',
        entityType: _asStr(json['entity_type']),
        entityId: _asStr(json['entity_id']),
        ipAddress: _asStr(json['ip_address']),
        userEmail: _asStr(json['user_email']),
        userRole: _asStr(json['user_role']),
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class AdminNotificationItem {
  final int id;
  final String type;
  final String message;
  final bool isRead;
  final String createdAt;

  AdminNotificationItem({
    required this.id,
    required this.type,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory AdminNotificationItem.fromJson(Map<String, dynamic> json) =>
      AdminNotificationItem(
        id: _asInt(json['id']),
        type: _asStr(json['type']) ?? 'INFO',
        message: _asStr(json['message']) ?? '',
        isRead: _asBool(json['is_read']),
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class EquipmentListing {
  final String id;
  final String title;
  final String? brand;
  final String? category;
  final double price;
  final String status;
  final String? city;
  final String? state;
  final String createdAt;

  EquipmentListing({
    required this.id,
    required this.title,
    this.brand,
    this.category,
    required this.price,
    required this.status,
    this.city,
    this.state,
    required this.createdAt,
  });

  factory EquipmentListing.fromJson(Map<String, dynamic> json) => EquipmentListing(
        id: _asStr(json['id']) ?? '',
        title: _asStr(json['title']) ?? '',
        brand: _asStr(json['brand']),
        category: _asStr(json['category']),
        price: _asDouble(json['price']),
        status: _asStr(json['status']) ?? 'Active',
        city: _asStr(json['city']),
        state: _asStr(json['state']),
        createdAt: _asStr(json['created_at']) ?? '',
      );
}

class EquipmentCategory {
  final int id;
  final String name;
  final String? description;
  final bool isActive;

  EquipmentCategory({
    required this.id,
    required this.name,
    this.description,
    required this.isActive,
  });

  factory EquipmentCategory.fromJson(Map<String, dynamic> json) =>
      EquipmentCategory(
        id: _asInt(json['id']),
        name: _asStr(json['name']) ?? '',
        description: _asStr(json['description']),
        isActive: _asBool(json['is_active'], true),
      );
}
