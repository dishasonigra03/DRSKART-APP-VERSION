import 'package:flutter/material.dart';

import '../services/service_request_service.dart';
import '../services/session_manager.dart';

class ServiceBookingScreen extends StatefulWidget {
  const ServiceBookingScreen({super.key});

  @override
  State<ServiceBookingScreen> createState() => _ServiceBookingScreenState();
}

class _ServiceBookingScreenState extends State<ServiceBookingScreen> {
  List<ServiceRequestModel> _requests = [];
  bool _isLoading = true;
  bool _isSubmitting = false;

  String _equipmentType = 'MRI Machine';
  final TextEditingController _customEquipmentController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _issueController = TextEditingController();
  late final TextEditingController _contactNameController;
  late final TextEditingController _contactPhoneController;

  String? _successMsg;
  String? _errorMsg;

  static const List<String> _equipmentOptions = [
    'MRI Machine',
    'CT Scanner',
    'Ultrasound Machine',
    'X-Ray Machine',
    'Patient Monitor',
    'Ventilator',
    'Infusion Pump',
    'Other Medical Equipment',
  ];

  @override
  void initState() {
    super.initState();
    final user = SessionManager.currentUser;
    _contactNameController = TextEditingController(text: user?.displayName ?? '');
    _contactPhoneController = TextEditingController(text: user?.phone ?? '');
    _cityController.text = user?.location ?? '';
    _fetchRequests();
  }

  @override
  void dispose() {
    _customEquipmentController.dispose();
    _cityController.dispose();
    _issueController.dispose();
    _contactNameController.dispose();
    _contactPhoneController.dispose();
    super.dispose();
  }

  Future<void> _fetchRequests() async {
    final list = await ServiceRequestService.getMyServiceRequests();
    if (mounted) {
      setState(() {
        _requests = list;
        _isLoading = false;
      });
    }
  }

  Future<void> _submitRequest() async {
    if (_equipmentType == 'Other Medical Equipment' && _customEquipmentController.text.trim().isEmpty) {
      setState(() => _errorMsg = 'Please specify the name of your equipment.');
      return;
    }

    if (_issueController.text.trim().isEmpty) {
      setState(() => _errorMsg = 'Please describe the issue or service needed.');
      return;
    }

    setState(() {
      _errorMsg = null;
      _successMsg = null;
      _isSubmitting = true;
    });

    final eqType = _equipmentType == 'Other Medical Equipment'
        ? 'Other (${_customEquipmentController.text.trim()})'
        : _equipmentType;

    try {
      await ServiceRequestService.createServiceRequest(
        equipmentType: eqType,
        issueDescription: _issueController.text.trim(),
        contactName: _contactNameController.text.trim().isNotEmpty ? _contactNameController.text.trim() : null,
        contactPhone: _contactPhoneController.text.trim().isNotEmpty ? _contactPhoneController.text.trim() : null,
        city: _cityController.text.trim().isNotEmpty ? _cityController.text.trim() : null,
      );

      if (mounted) {
        setState(() {
          _successMsg = 'Service request booked successfully! Our team will contact you.';
          _isSubmitting = false;
          _issueController.clear();
          _customEquipmentController.clear();
        });
        _fetchRequests();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMsg = e.toString().replaceFirst('Exception: ', '');
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Request Equipment Service',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header Info ──────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFECFDF5),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.build_circle_outlined, size: 28, color: Color(0xFF059669)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Certified Biomedical Engineering Support',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF065F46)),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Book certified engineers for repair, calibration, preventive maintenance, or equipment inspections.',
                          style: TextStyle(fontSize: 10.5, color: Color(0xFF047857), height: 1.3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ─── Service Form ─────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Service Details', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                  const SizedBox(height: 14),

                  // Equipment Type
                  const Text('Equipment Type', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                  const SizedBox(height: 4),
                  DropdownButtonFormField<String>(
                    value: _equipmentType,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                    decoration: _inputDecoration(),
                    items: _equipmentOptions
                        .map((opt) => DropdownMenuItem(value: opt, child: Text(opt)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) setState(() => _equipmentType = val);
                    },
                  ),

                  if (_equipmentType == 'Other Medical Equipment') ...[
                    const SizedBox(height: 12),
                    const Text('Specify Equipment Name *', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _customEquipmentController,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                      decoration: _inputDecoration(hint: 'e.g. Dental OPG, Autoclave, Dialysis Unit'),
                    ),
                  ],

                  const SizedBox(height: 12),

                  // City
                  const Text('City / Hospital Location', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                  const SizedBox(height: 4),
                  TextField(
                    controller: _cityController,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                    decoration: _inputDecoration(hint: 'Enter your city'),
                  ),

                  const SizedBox(height: 12),

                  // Issue Description
                  const Text('Describe the Issue *', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                  const SizedBox(height: 4),
                  TextField(
                    controller: _issueController,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                    decoration: _inputDecoration(hint: 'Describe what repair, error code, or service is required in detail...'),
                  ),

                  const SizedBox(height: 12),

                  // Contact Details
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Contact Person', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                            const SizedBox(height: 4),
                            TextField(
                              controller: _contactNameController,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                              decoration: _inputDecoration(hint: 'Full Name'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Contact Phone', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                            const SizedBox(height: 4),
                            TextField(
                              controller: _contactPhoneController,
                              keyboardType: TextInputType.phone,
                              style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                              decoration: _inputDecoration(hint: 'Mobile Number'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  if (_successMsg != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFFECFDF5), borderRadius: BorderRadius.circular(8)),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle, size: 16, color: Color(0xFF059669)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(_successMsg!, style: const TextStyle(fontSize: 11, color: Color(0xFF065F46)))),
                        ],
                      ),
                    ),
                  ],

                  if (_errorMsg != null) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: const Color(0xFFFEF2F2), borderRadius: BorderRadius.circular(8)),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, size: 16, color: Color(0xFFDC2626)),
                          const SizedBox(width: 8),
                          Expanded(child: Text(_errorMsg!, style: const TextStyle(fontSize: 11, color: Color(0xFFB91C1C)))),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 18),

                  SizedBox(
                    width: double.infinity,
                    height: 42,
                    child: ElevatedButton(
                      onPressed: _isSubmitting ? null : _submitRequest,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: _isSubmitting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                            )
                          : const Text('Book Service Request', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ─── Service Request History ──────────────────────────────────
            const Text('Request History', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
            const SizedBox(height: 10),

            if (_isLoading)
              const Center(child: Padding(padding: EdgeInsets.symmetric(vertical: 24), child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)))))
            else if (_requests.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.history, size: 36, color: Color(0xFF94A3B8)),
                    SizedBox(height: 8),
                    Text('No service requests yet', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                    Text('Your booked equipment service requests will appear here.', style: TextStyle(fontSize: 10.5, color: Color(0xFF64748B))),
                  ],
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _requests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final req = _requests[index];
                  return _buildHistoryCard(req);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryCard(ServiceRequestModel req) {
    Color statusColor;
    Color statusBg;

    switch (req.status.toLowerCase()) {
      case 'completed':
        statusColor = const Color(0xFF059669);
        statusBg = const Color(0xFFECFDF5);
        break;
      case 'in progress':
        statusColor = const Color(0xFF2563EB);
        statusBg = const Color(0xFFEFF6FF);
        break;
      case 'rejected':
        statusColor = const Color(0xFFDC2626);
        statusBg = const Color(0xFFFEF2F2);
        break;
      default:
        statusColor = const Color(0xFFD97706);
        statusBg = const Color(0xFFFFFBEB);
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                req.equipmentType,
                style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(6)),
                child: Text(
                  req.status,
                  style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: statusColor),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            req.issueDescription,
            style: const TextStyle(fontSize: 11, color: Color(0xFF475569), height: 1.3),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              if (req.city != null && req.city!.isNotEmpty) ...[
                const Icon(Icons.location_on, size: 12, color: Color(0xFF94A3B8)),
                const SizedBox(width: 2),
                Text(req.city!, style: const TextStyle(fontSize: 10, color: Color(0xFF64748B))),
                const SizedBox(width: 10),
              ],
              const Icon(Icons.calendar_today, size: 11, color: Color(0xFF94A3B8)),
              const SizedBox(width: 4),
              Text(
                req.createdAt.length >= 10 ? req.createdAt.substring(0, 10) : req.createdAt,
                style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
    );
  }
}
