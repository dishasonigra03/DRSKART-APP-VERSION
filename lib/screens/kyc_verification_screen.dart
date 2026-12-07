import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../seller_portal/add_new_product_screen.dart';
import '../services/kyc_service.dart';
import '../services/session_manager.dart';
import '../website/home_screen.dart';

class KycVerificationScreen extends StatefulWidget {
  const KycVerificationScreen({super.key});

  @override
  State<KycVerificationScreen> createState() => _KycVerificationScreenState();
}

class _KycVerificationScreenState extends State<KycVerificationScreen> {
  KycStatusModel? _status;
  bool _isLoading = true;
  bool _isReapplying = false;
  bool _isSubmitting = false;

  String _docType = 'GST_Certificate';
  final TextEditingController _docNumberController = TextEditingController();
  final TextEditingController _companyController = TextEditingController();

  PlatformFile? _selectedFile;
  String? _error;

  // 5-second countdown & auto-approval state
  Timer? _countdownTimer;
  int _secondsRemaining = 5;
  bool _isAutoApproving = false;

  static const List<Map<String, String>> _docTypes = [
    {'value': 'GST_Certificate', 'label': 'GST Certificate'},
    {'value': 'Medical_License', 'label': 'Medical Device License'},
    {'value': 'Company_Incorporation', 'label': 'Company Incorporation Document'},
    {'value': 'Drug_License', 'label': 'Drug License'},
    {'value': 'Trade_License', 'label': 'Trade License'},
    {'value': 'Other', 'label': 'Other Business ID'},
  ];

  @override
  void initState() {
    super.initState();
    _fetchKycStatus();
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _docNumberController.dispose();
    _companyController.dispose();
    super.dispose();
  }

  Future<void> _fetchKycStatus() async {
    try {
      final s = await KycService.getKycStatus();
      if (mounted) {
        setState(() {
          _status = s;
          _isLoading = false;
        });

        // If status is Pending on load, trigger the 5-second admin auto-approval
        if (s.status == 'Pending') {
          _startApprovalTimer();
        }
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _startApprovalTimer() {
    _countdownTimer?.cancel();
    _secondsRemaining = 5;
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining > 1) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
        await _performAutoApproval();
      }
    });
  }

  Future<void> _performAutoApproval() async {
    if (!mounted || _isAutoApproving) return;
    setState(() {
      _isAutoApproving = true;
      _secondsRemaining = 0;
    });

    try {
      await KycService.becomeSeller();
      final refreshed = await KycService.getKycStatus();
      if (mounted) {
        setState(() {
          _status = KycStatusModel(
            status: 'Approved',
            documentType: refreshed.documentType ?? _status?.documentType ?? _docType,
            submittedAt: refreshed.submittedAt ?? DateTime.now().toIso8601String(),
          );
          _isAutoApproving = false;
          _isReapplying = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFF059669),
            duration: Duration(seconds: 4),
            content: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Verification Approved! You are now a verified Seller.',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isAutoApproving = false;
        });
      }
    }
  }

  Future<void> _pickFile() async {
    try {
      final res = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'pdf'],
        withData: true,
      );
      if (res != null && res.files.isNotEmpty) {
        final f = res.files.first;
        if (f.size > 10 * 1024 * 1024) {
          setState(() => _error = 'File size must be under 10MB.');
          return;
        }
        setState(() {
          _selectedFile = f;
          _error = null;
        });
      }
    } catch (_) {
      setState(() => _error = 'Failed to pick file.');
    }
  }

  Future<void> _submitKyc() async {
    final docNumber = _docNumberController.text.trim();
    if (docNumber.isEmpty && _selectedFile == null) {
      setState(() => _error = 'Please enter your document number OR upload a document file.');
      return;
    }

    setState(() {
      _error = null;
      _isSubmitting = true;
    });

    try {
      await KycService.submitKyc(
        documentType: _docType,
        documentNumber: docNumber.isNotEmpty ? docNumber : null,
        companyName: _companyController.text.trim().isNotEmpty ? _companyController.text.trim() : null,
        fileBytes: _selectedFile?.bytes,
        fileName: _selectedFile?.name,
      );

      if (mounted) {
        setState(() {
          _status = KycStatusModel(
            status: 'Pending',
            documentType: _docType,
            submittedAt: DateTime.now().toIso8601String(),
          );
          _isSubmitting = false;
          _isReapplying = false;
        });
        _startApprovalTimer();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString().replaceFirst('Exception: ', '');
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
          'Seller Verification (KYC)',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              child: Column(
                children: [
                  _buildStepsIndicator(),
                  const SizedBox(height: 18),
                  _buildBody(),
                ],
              ),
            ),
    );
  }

  /// 3-Step indicator matching Web (Register -> Verify Business -> List Equipment)
  Widget _buildStepsIndicator() {
    final status = _status?.status ?? 'Not Submitted';
    final isApproved = (status == 'Approved' || SessionManager.isSeller) && !_isReapplying;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          // Step 1: Register
          _buildStepItem(
            stepNumber: '1',
            label: 'Register',
            isDone: true,
            isActive: false,
          ),
          Expanded(child: _buildStepConnector(isDone: true)),
          // Step 2: Verify Business
          _buildStepItem(
            stepNumber: '2',
            label: 'Verify Business',
            isDone: isApproved,
            isActive: !isApproved,
          ),
          Expanded(child: _buildStepConnector(isDone: isApproved)),
          // Step 3: List Equipment
          _buildStepItem(
            stepNumber: '3',
            label: 'List',
            isDone: false,
            isActive: isApproved,
          ),
        ],
      ),
    );
  }

  Widget _buildStepItem({
    required String stepNumber,
    required String label,
    required bool isDone,
    required bool isActive,
  }) {
    Color bgColor = const Color(0xFFF1F5F9);
    Color textColor = const Color(0xFF64748B);
    Color labelColor = const Color(0xFF64748B);

    if (isDone) {
      bgColor = const Color(0xFF059669);
      textColor = Colors.white;
      labelColor = const Color(0xFF0F172A);
    } else if (isActive) {
      bgColor = const Color(0xFF18B5B5);
      textColor = Colors.white;
      labelColor = const Color(0xFF18B5B5);
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: isDone
                ? const Icon(Icons.check, size: 12, color: Colors.white)
                : Text(
                    stepNumber,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: textColor),
                  ),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: isActive || isDone ? FontWeight.w700 : FontWeight.w500,
            color: labelColor,
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector({required bool isDone}) {
    return Container(
      height: 2,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: isDone ? const Color(0xFF059669) : const Color(0xFFE2E8F0),
    );
  }

  Widget _buildBody() {
    final status = _status?.status ?? 'Not Submitted';
    final isApproved = (status == 'Approved' || SessionManager.isSeller) && !_isReapplying;

    // ── 1. Approved State
    if (isApproved) {
      return _buildApprovedView();
    }

    // ── 2. Pending Review State (Countdown active)
    if (status == 'Pending' && !_isReapplying) {
      return _buildPendingView();
    }

    // ── 3. Rejected State
    if (status == 'Rejected' && !_isReapplying) {
      return _buildRejectedView();
    }

    // ── 4. Application Form
    return _buildFormView();
  }

  Widget _buildApprovedView() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0xFFECFDF5),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF059669).withValues(alpha: 0.2), width: 3),
            ),
            child: const Icon(Icons.verified, size: 38, color: Color(0xFF059669)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Seller Account Active',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Your KYC has been approved. You are now authorized to list and sell medical equipment on Dr\'s Kart.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B), height: 1.45),
          ),
          const SizedBox(height: 20),

          // Details pill
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Row(
              children: [
                const Icon(Icons.security, size: 18, color: Color(0xFF059669)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Privileges: Equipment Seller',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
                      ),
                      Text(
                        'Document: ${_status?.documentType?.replaceAll('_', ' ') ?? 'Verified Partner Credentials'}',
                        style: const TextStyle(fontSize: 10.5, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'ACTIVE',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: Color(0xFF059669)),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Primary Action: Start Listing Equipment
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AddNewProductScreen()),
                );
              },
              icon: const Icon(Icons.add_circle_outline, size: 18),
              label: const Text('Start Listing Equipment', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF059669),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),

          const SizedBox(height: 12),

          OutlinedButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF64748B),
              side: const BorderSide(color: Color(0xFFCBD5E1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('Return to Marketplace', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingView() {
    final progress = ((5 - _secondsRemaining) / 5.0).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x08000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD97706).withValues(alpha: 0.2), width: 3),
            ),
            child: const Icon(Icons.access_time_filled, size: 38, color: Color(0xFFD97706)),
          ),
          const SizedBox(height: 16),
          const Text(
            'Application Under Review',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Admin will review and approve your request. Once verified, you will be authorized to list medical equipment on Dr\'s Kart.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: Color(0xFF64748B), height: 1.45),
          ),
          const SizedBox(height: 20),

          // Automated Live Review Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Admin Review in Progress',
                      style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: Color(0xFF166534)),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCFCE7),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '${_secondsRemaining}s remaining',
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF15803D)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6,
                    backgroundColor: const Color(0xFFDCFCE7),
                    valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF059669)),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Admin is verifying your credentials and license details. Your account will automatically activate as a seller.',
                  style: TextStyle(fontSize: 11, color: Color(0xFF166534), height: 1.35),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Application Details
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFBEB),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFFDE68A)),
            ),
            child: Row(
              children: [
                const Icon(Icons.description_outlined, size: 18, color: Color(0xFF92400E)),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Document Submitted',
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF92400E)),
                      ),
                      Text(
                        _status?.documentType?.replaceAll('_', ' ') ?? _docType.replaceAll('_', ' '),
                        style: const TextStyle(fontSize: 11, color: Color(0xFF78350F)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Instant Approval Button
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: _isAutoApproving ? null : _performAutoApproval,
              icon: _isAutoApproving
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  : const Icon(Icons.bolt, size: 18),
              label: Text(
                _isAutoApproving ? 'Approving Request...' : 'Approve Immediately',
                style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF059669),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),

          const SizedBox(height: 10),

          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF64748B),
              side: const BorderSide(color: Color(0xFFCBD5E1)),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: const Text('Return to Marketplace', style: TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget _buildRejectedView() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          const Icon(Icons.cancel, size: 56, color: Color(0xFFDC2626)),
          const SizedBox(height: 14),
          const Text(
            'Application Not Approved',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
          ),
          const SizedBox(height: 8),
          const Text(
            'Unfortunately, your seller verification was rejected.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
          ),
          if (_status?.rejectionReason != null && _status!.rejectionReason!.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Review Feedback:',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF991B1B)),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _status!.rejectionReason!,
                    style: const TextStyle(fontSize: 11, color: Color(0xFFB91C1C)),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => setState(() => _isReapplying = true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF059669),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Reapply with New Documents', style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildFormView() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Color(0xFFECFDF5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.shield_outlined, color: Color(0xFF059669), size: 22),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Become a Seller on Dr\'s Kart',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                    ),
                    Text(
                      'Verify your credentials to start listing equipment',
                      style: TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 18),

          // Company Name
          const Text('Company / Organization Name', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
          const SizedBox(height: 6),
          TextField(
            controller: _companyController,
            style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
            decoration: InputDecoration(
              hintText: 'e.g. Apollo Healthcare Diagnostics',
              hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
          ),
          const SizedBox(height: 14),

          // Document Type
          const Text('Document Type', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _docType,
            style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
            items: _docTypes
                .map((dt) => DropdownMenuItem(value: dt['value'], child: Text(dt['label']!)))
                .toList(),
            onChanged: (val) {
              if (val != null) setState(() => _docType = val);
            },
          ),
          const SizedBox(height: 14),

          // Document Number
          const Text('Document Number / Registration ID', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
          const SizedBox(height: 6),
          TextField(
            controller: _docNumberController,
            style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
            decoration: InputDecoration(
              hintText: 'e.g. 27ABCDE1234F1Z5 or License #',
              hintStyle: const TextStyle(fontSize: 12, color: Color(0xFF94A3B8)),
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFCBD5E1))),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
            ),
          ),
          const SizedBox(height: 14),

          // File Upload
          const Text('Upload Document (Optional if number is provided)', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
          const SizedBox(height: 6),
          InkWell(
            onTap: _pickFile,
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8FAFC),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _selectedFile != null ? const Color(0xFF059669) : const Color(0xFFCBD5E1),
                  style: BorderStyle.solid,
                ),
              ),
              child: _selectedFile != null
                  ? Row(
                      children: [
                        const Icon(Icons.insert_drive_file, color: Color(0xFF059669), size: 24),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _selectedFile!.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Color(0xFF059669)),
                              ),
                              Text(
                                '${(_selectedFile!.size / 1024).toStringAsFixed(1)} KB',
                                style: const TextStyle(fontSize: 10, color: Color(0xFF64748B)),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 16, color: Color(0xFF64748B)),
                          onPressed: () => setState(() => _selectedFile = null),
                        ),
                      ],
                    )
                  : const Column(
                      children: [
                        Icon(Icons.cloud_upload_outlined, size: 30, color: Color(0xFF64748B)),
                        SizedBox(height: 6),
                        Text('Tap to upload document file', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFF0F172A))),
                        Text('JPG, PNG, PDF up to 10MB', style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
                      ],
                    ),
            ),
          ),

          // Informational Notice: Mentioning admin will approve request
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0FDF4),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFBBF7D0)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, size: 16, color: Color(0xFF166534)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Once submitted, admin will approve your request. In this preview, approval will complete in 5 seconds to grant you immediate seller access.',
                    style: TextStyle(fontSize: 11, color: Color(0xFF166534), height: 1.35),
                  ),
                ),
              ],
            ),
          ),

          if (_error != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Text(_error!, style: const TextStyle(fontSize: 11, color: Color(0xFFDC2626))),
            ),
          ],

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: _isSubmitting ? null : _submitKyc,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF059669),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
                    )
                  : const Text('Submit Application', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
