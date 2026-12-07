import 'package:flutter/material.dart';

import '../services/ticket_service.dart';

class SupportTicketsScreen extends StatefulWidget {
  const SupportTicketsScreen({super.key});

  @override
  State<SupportTicketsScreen> createState() => _SupportTicketsScreenState();
}

class _SupportTicketsScreenState extends State<SupportTicketsScreen> {
  List<SupportTicketModel> _tickets = [];
  bool _isLoading = true;
  bool _isSubmitting = false;

  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _category = 'Technical';
  String _priority = 'Medium';

  int? _expandedTicketId;
  String? _successMsg;
  String? _errorMsg;

  static const List<String> _categories = [
    'Technical',
    'Billing',
    'KYC',
    'General',
    'Feedback',
  ];

  static const List<String> _priorities = [
    'Low',
    'Medium',
    'High',
  ];

  @override
  void initState() {
    super.initState();
    _fetchTickets();
  }

  @override
  void dispose() {
    _subjectController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _fetchTickets() async {
    final list = await TicketService.getMyTickets();
    if (mounted) {
      setState(() {
        _tickets = list;
        _isLoading = false;
      });
    }
  }

  void _showRaiseTicketModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 18,
                bottom: MediaQuery.of(context).viewInsets.bottom + 18,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Raise Support Ticket',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 20),
                          onPressed: () => Navigator.pop(ctx),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Category & Priority
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Category', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              DropdownButtonFormField<String>(
                                value: _category,
                                decoration: _inputDeco(),
                                style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                                items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                                onChanged: (val) {
                                  if (val != null) setModalState(() => _category = val);
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Priority', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 4),
                              DropdownButtonFormField<String>(
                                value: _priority,
                                decoration: _inputDeco(),
                                style: const TextStyle(fontSize: 12, color: Color(0xFF0F172A)),
                                items: _priorities.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                                onChanged: (val) {
                                  if (val != null) setModalState(() => _priority = val);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Subject
                    const Text('Subject', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _subjectController,
                      style: const TextStyle(fontSize: 12),
                      decoration: _inputDeco(hint: 'e.g. Cannot edit equipment price'),
                    ),

                    const SizedBox(height: 12),

                    // Description
                    const Text('Detailed Description', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _descriptionController,
                      maxLines: 4,
                      style: const TextStyle(fontSize: 12),
                      decoration: _inputDeco(hint: 'Describe your issue or query in detail so our support team can assist you...'),
                    ),

                    if (_errorMsg != null) ...[
                      const SizedBox(height: 10),
                      Text(_errorMsg!, style: const TextStyle(fontSize: 11, color: Color(0xFFDC2626))),
                    ],

                    const SizedBox(height: 18),

                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: ElevatedButton(
                        onPressed: _isSubmitting
                            ? null
                            : () async {
                                if (_subjectController.text.trim().isEmpty || _descriptionController.text.trim().isEmpty) {
                                  setModalState(() => _errorMsg = 'Please enter both subject and description.');
                                  return;
                                }

                                setModalState(() {
                                  _isSubmitting = true;
                                  _errorMsg = null;
                                });

                                try {
                                  await TicketService.createTicket(
                                    subject: _subjectController.text.trim(),
                                    description: _descriptionController.text.trim(),
                                    category: _category,
                                    priority: _priority,
                                  );

                                  if (mounted) {
                                    Navigator.pop(ctx);
                                    _subjectController.clear();
                                    _descriptionController.clear();
                                    setState(() {
                                      _isSubmitting = false;
                                      _successMsg = 'Support ticket raised successfully!';
                                    });
                                    _fetchTickets();
                                  }
                                } catch (e) {
                                  setModalState(() {
                                    _errorMsg = e.toString().replaceFirst('Exception: ', '');
                                    _isSubmitting = false;
                                  });
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF059669),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: _isSubmitting
                            ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
                            : const Text('Submit Ticket', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Support Tickets',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 16, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showRaiseTicketModal,
        backgroundColor: const Color(0xFF059669),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Raise Ticket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header Strip ─────────────────────────────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.support_agent, size: 28, color: Color(0xFF059669)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dr\'s Kart Help Desk',
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: Color(0xFF0F172A)),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Raise a ticket for billing, technical queries, or seller account assistance.',
                          style: TextStyle(fontSize: 10.5, color: Color(0xFF64748B)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (_successMsg != null) ...[
              const SizedBox(height: 12),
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

            const SizedBox(height: 20),

            const Text('Your Tickets', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
            const SizedBox(height: 10),

            if (_isLoading)
              const Center(child: Padding(padding: EdgeInsets.symmetric(vertical: 32), child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF059669)))))
            else if (_tickets.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.mark_chat_read_outlined, size: 40, color: Color(0xFF94A3B8)),
                    SizedBox(height: 8),
                    Text('No support tickets', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A))),
                    SizedBox(height: 4),
                    Text('If you have any questions or issues, tap "Raise Ticket" below.', style: TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                  ],
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _tickets.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final t = _tickets[index];
                  final isExpanded = _expandedTicketId == t.id;
                  return _buildTicketCard(t, isExpanded);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTicketCard(SupportTicketModel t, bool isExpanded) {
    Color statusColor;
    Color statusBg;

    switch (t.status.toLowerCase()) {
      case 'resolved':
      case 'closed':
        statusColor = const Color(0xFF059669);
        statusBg = const Color(0xFFECFDF5);
        break;
      case 'in progress':
        statusColor = const Color(0xFFD97706);
        statusBg = const Color(0xFFFFFBEB);
        break;
      default:
        statusColor = const Color(0xFF2563EB);
        statusBg = const Color(0xFFEFF6FF);
    }

    return InkWell(
      onTap: () {
        setState(() {
          _expandedTicketId = isExpanded ? null : t.id;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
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
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(6)),
                  child: Text(t.status, style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: statusColor)),
                ),
                const SizedBox(width: 8),
                Text(
                  '#${t.id} • ${t.category}',
                  style: const TextStyle(fontSize: 10, color: Color(0xFF64748B), fontWeight: FontWeight.w600),
                ),
                const Spacer(),
                Icon(isExpanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, size: 18, color: const Color(0xFF94A3B8)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              t.subject,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF0F172A)),
            ),
            if (isExpanded) ...[
              const SizedBox(height: 8),
              const Divider(color: Color(0xFFE2E8F0)),
              const SizedBox(height: 6),
              Text(
                t.description,
                style: const TextStyle(fontSize: 11.5, color: Color(0xFF475569), height: 1.4),
              ),
              const SizedBox(height: 8),
              Text(
                'Created: ${t.createdAt.length >= 10 ? t.createdAt.substring(0, 10) : t.createdAt}',
                style: const TextStyle(fontSize: 9.5, color: Color(0xFF94A3B8)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDeco({String? hint}) {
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
