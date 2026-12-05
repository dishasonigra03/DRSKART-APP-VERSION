import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  String _filterStatus = 'Pending';
  List<ServiceRequestItem> _requests = [];
  bool _loading = true;
  String? _error;
  final Set<int> _busyIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await context.read<AuthProvider>().api.getServiceRequests();
      if (mounted) setState(() => _requests = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateStatus(int id, String status) async {
    setState(() => _busyIds.add(id));
    try {
      await context.read<AuthProvider>().api.updateServiceRequestStatus(id, status);
      if (mounted) showAppSnack(context, 'Booking #$id marked $status');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _requests.where((r) {
      if (_filterStatus.isEmpty) return true;
      return r.status == _filterStatus;
    }).toList();

    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Service Request Bookings',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text(
                      'Manage repair and inspection bookings',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
            ],
          ),
          const SizedBox(height: 12),
          FilterChipBar(
            selected: _filterStatus,
            activeColor: AppColors.emerald,
            options: const [
              (value: 'Pending', label: 'Pending'),
              (value: 'In Progress', label: 'In Progress'),
              (value: 'Completed', label: 'Completed'),
              (value: 'Rejected', label: 'Rejected'),
              (value: '', label: 'All'),
            ],
            onSelected: (v) => setState(() => _filterStatus = v),
          ),
          const SizedBox(height: 14),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            ErrorStateCard(message: _error!, onRetry: _load)
          else if (filtered.isEmpty)
            const EmptyStateCard(
              icon: Icons.build_outlined,
              title: 'No service bookings found',
            )
          else
            ...filtered.map((req) {
              final busy = _busyIds.contains(req.id);
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          StatusPill.forStatus(req.status),
                          StatusPill(
                            label: req.equipmentType ?? 'General Equipment',
                            color: AppColors.emerald,
                          ),
                          Text('Booking #${req.id}',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.bg950,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border800),
                        ),
                        child: Text(req.issueDescription,
                            style: const TextStyle(fontSize: 13)),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Contact: ${req.contactName ?? 'N/A'} · ${req.contactPhone ?? 'N/A'}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      Text(
                        'City: ${req.city ?? 'N/A'} · Booked: ${formatDateTime(req.createdAt)}',
                        style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (req.status == 'Pending')
                            ElevatedButton(
                              onPressed:
                                  busy ? null : () => _updateStatus(req.id, 'In Progress'),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.blue),
                              child: const Text('Start Service',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          if (req.status == 'In Progress')
                            ElevatedButton(
                              onPressed:
                                  busy ? null : () => _updateStatus(req.id, 'Completed'),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.emerald),
                              child: const Text('Complete Service',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          if (req.status != 'Completed' && req.status != 'Rejected')
                            OutlinedButton(
                              onPressed:
                                  busy ? null : () => _updateStatus(req.id, 'Rejected'),
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.red)),
                              child: const Text('Reject Request',
                                  style: TextStyle(color: AppColors.red)),
                            ),
                          if (req.status == 'Completed' || req.status == 'Rejected')
                            OutlinedButton(
                              onPressed:
                                  busy ? null : () => _updateStatus(req.id, 'Pending'),
                              child: const Text('Re-open Request'),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
