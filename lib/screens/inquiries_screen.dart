import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../chat_negotiation/chat_window_screen.dart';
import '../core/api_constants.dart';
import '../services/inquiry_service.dart';
import '../services/session_manager.dart';

class InquiriesScreen extends StatefulWidget {
  const InquiriesScreen({super.key});

  @override
  State<InquiriesScreen> createState() => _InquiriesScreenState();
}

class _InquiriesScreenState extends State<InquiriesScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<Map<String, dynamic>> _sellerInquiries = [];
  List<Map<String, dynamic>> _buyerInquiries = [];

  bool _isLoadingSeller = true;
  bool _isLoadingBuyer = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _fetchSellerInquiries();
    _fetchBuyerInquiries();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _fetchSellerInquiries() async {
    try {
      final list = await InquiryService.getSellerInquiries();
      if (mounted) {
        setState(() {
          _sellerInquiries = list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
          _isLoadingSeller = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingSeller = false);
    }
  }

  Future<void> _fetchBuyerInquiries() async {
    try {
      final list = await InquiryService.getBuyerInquiries();
      if (mounted) {
        setState(() {
          _buyerInquiries = list.map((e) => Map<String, dynamic>.from(e as Map)).toList();
          _isLoadingBuyer = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoadingBuyer = false);
    }
  }

  Future<void> _updateStatus(int inquiryId, String newStatus) async {
    final token = SessionManager.token;
    if (token == null) return;

    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/inquiries/$inquiryId/status');
      final res = await http.patch(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'status': newStatus}),
      );

      if (res.statusCode == 200) {
        _fetchSellerInquiries();
        _fetchBuyerInquiries();
      }
    } catch (_) {}
  }

  Future<void> _startChat(int inquiryId, String equipmentName) async {
    final token = SessionManager.token;
    if (token == null) return;

    int? roomId;
    try {
      final url = Uri.parse('${ApiConstants.baseUrl}/chat/rooms');
      final res = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({'inquiry_id': inquiryId}),
      );

      if (res.statusCode == 200 || res.statusCode == 201) {
        final decoded = jsonDecode(res.body);
        roomId = decoded['room']?['id'] ?? decoded['id'];
      }
    } catch (_) {}

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatWindowScreen(
          companyName: equipmentName,
          initial: equipmentName.isNotEmpty ? equipmentName[0].toUpperCase() : 'E',
          online: true,
          roomId: roomId,
          inquiryId: inquiryId,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Inquiries',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: const Color(0xFF059669),
          unselectedLabelColor: const Color(0xFF64748B),
          indicatorColor: const Color(0xFF059669),
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          tabs: [
            Tab(text: 'Received (Seller) (${_sellerInquiries.length})'),
            Tab(text: 'Sent (Buyer) (${_buyerInquiries.length})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // ─── Received (Seller) Tab
          _buildInquiriesList(
            inquiries: _sellerInquiries,
            isLoading: _isLoadingSeller,
            isSellerView: true,
            onRefresh: _fetchSellerInquiries,
          ),

          // ─── Sent (Buyer) Tab
          _buildInquiriesList(
            inquiries: _buyerInquiries,
            isLoading: _isLoadingBuyer,
            isSellerView: false,
            onRefresh: _fetchBuyerInquiries,
          ),
        ],
      ),
    );
  }

  Widget _buildInquiriesList({
    required List<Map<String, dynamic>> inquiries,
    required bool isLoading,
    required bool isSellerView,
    required Future<void> Function() onRefresh,
  }) {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)),
        ),
      );
    }

    if (inquiries.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        color: const Color(0xFF059669),
        child: ListView(
          padding: const EdgeInsets.all(32),
          children: [
            const SizedBox(height: 60),
            Icon(
              isSellerView ? Icons.inbox_outlined : Icons.outbox_outlined,
              size: 48,
              color: const Color(0xFF94A3B8),
            ),
            const SizedBox(height: 12),
            Text(
              isSellerView ? 'No inquiries received yet' : 'No inquiries sent yet',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
            ),
            const SizedBox(height: 4),
            Text(
              isSellerView
                  ? 'Incoming buyer leads for your equipment will appear here.'
                  : 'Quotations and requests you submit will appear here.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: const Color(0xFF059669),
      child: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: inquiries.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final item = inquiries[index];
          return _buildInquiryCard(item, isSellerView);
        },
      ),
    );
  }

  Widget _buildInquiryCard(Map<String, dynamic> item, bool isSellerView) {
    final id = int.tryParse(item['id']?.toString() ?? '0') ?? 0;
    final eqName = (item['equipment_name'] ?? item['title'] ?? 'Medical Equipment').toString();
    final status = (item['status'] ?? 'Pending').toString();
    final message = (item['message'] ?? '').toString();
    final buyerEmail = (item['buyer_email'] ?? '').toString();

    Color statusColor;
    Color statusBg;

    switch (status.toLowerCase()) {
      case 'contacted':
        statusColor = const Color(0xFF2563EB);
        statusBg = const Color(0xFFEFF6FF);
        break;
      case 'closed_won':
      case 'deal locked':
        statusColor = const Color(0xFF059669);
        statusBg = const Color(0xFFECFDF5);
        break;
      case 'closed_lost':
      case 'rejected':
        statusColor = const Color(0xFFDC2626);
        statusBg = const Color(0xFFFEF2F2);
        break;
      default:
        statusColor = const Color(0xFFD97706);
        statusBg = const Color(0xFFFFFBEB);
    }

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Inquiry #$id',
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF64748B)),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(6)),
                child: Text(
                  status.replaceAll('_', ' '),
                  style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            eqName,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          if (buyerEmail.isNotEmpty && isSellerView) ...[
            const SizedBox(height: 2),
            Text(
              'Buyer: $buyerEmail',
              style: const TextStyle(fontSize: 10.5, color: Color(0xFF64748B)),
            ),
          ],
          if (message.isNotEmpty) ...[
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(6)),
              child: Text(
                message,
                style: const TextStyle(fontSize: 11, color: Color(0xFF475569), height: 1.3),
              ),
            ),
          ],
          const SizedBox(height: 12),

          // Actions
          Row(
            children: [
              if (isSellerView && status == 'Pending') ...[
                ElevatedButton.icon(
                  onPressed: () => _updateStatus(id, 'Contacted'),
                  icon: const Icon(Icons.check, size: 14),
                  label: const Text('Accept', style: TextStyle(fontSize: 11)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF059669),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () => _updateStatus(id, 'Closed_Lost'),
                  icon: const Icon(Icons.close, size: 14),
                  label: const Text('Reject', style: TextStyle(fontSize: 11)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFDC2626),
                    side: const BorderSide(color: Color(0xFFFCA5A5)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                ),
              ],
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _startChat(id, eqName),
                icon: const Icon(Icons.chat_bubble_outline, size: 14),
                label: const Text('Open Chat', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F172A),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
