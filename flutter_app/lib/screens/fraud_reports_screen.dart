import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class FraudReportsScreen extends StatefulWidget {
  const FraudReportsScreen({super.key});

  @override
  State<FraudReportsScreen> createState() => _FraudReportsScreenState();
}

class _FraudReportsScreenState extends State<FraudReportsScreen> {
  String _filterStatus = 'Pending';
  List<FraudReport> _reports = [];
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
      final data = await context.read<AuthProvider>().api.getFraudReports();
      if (mounted) setState(() => _reports = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateStatus(FraudReport r, String status) async {
    setState(() => _busyIds.add(r.id));
    try {
      await context.read<AuthProvider>().api.updateFraudReportStatus(r.id, status);
      if (mounted) showAppSnack(context, 'Report #${r.id} marked $status');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(r.id));
    }
  }

  Future<void> _archiveListing(FraudReport r) async {
    if (r.equipmentPostId == null) return;
    final ok = await showConfirmDialog(
      context,
      title: 'Archive Reported Listing',
      message: 'Set listing "${r.equipmentTitle ?? r.equipmentPostId}" to Archived?',
      confirmLabel: 'Archive Listing',
    );
    if (!ok || !mounted) return;
    setState(() => _busyIds.add(r.id));
    try {
      await context
          .read<AuthProvider>()
          .api
          .updateListingStatus(r.equipmentPostId!, 'Archived');
      if (mounted) showAppSnack(context, 'Listing archived');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(r.id));
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _reports.where((r) {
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
                    Text('Fraud & Listing Reports',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text(
                      'Review user complaints against equipment listings',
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
            activeColor: AppColors.red,
            options: const [
              (value: 'Pending', label: 'Pending'),
              (value: 'Reviewed', label: 'Reviewed'),
              (value: 'Resolved', label: 'Resolved'),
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
              icon: Icons.report_gmailerrorred,
              title: 'No reports found matching status',
            )
          else
            ...filtered.map((r) {
              final busy = _busyIds.contains(r.id);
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
                          StatusPill.forStatus(r.status),
                          StatusPill(label: r.reason, color: AppColors.red),
                          Text('#${r.id}',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        r.equipmentTitle ?? 'Deleted Product',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Reporter: ${r.reporterEmail ?? 'Anonymous'} · Seller: ${r.sellerEmail ?? 'N/A'}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      Text(
                        'Reported: ${formatDateTime(r.createdAt)}',
                        style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      if (r.description != null && r.description!.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.bg950,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border800),
                          ),
                          child: Text(r.description!, style: const TextStyle(fontSize: 13)),
                        ),
                      ],
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (r.status == 'Pending')
                            ElevatedButton.icon(
                              onPressed: busy ? null : () => _updateStatus(r, 'Reviewed'),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.blue),
                              icon: const Icon(Icons.visibility,
                                  size: 16, color: Colors.white),
                              label: const Text('Mark Reviewed',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          if (r.status != 'Resolved')
                            ElevatedButton.icon(
                              onPressed: busy ? null : () => _updateStatus(r, 'Resolved'),
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.emerald),
                              icon: const Icon(Icons.check_circle_outline,
                                  size: 16, color: Colors.white),
                              label: const Text('Resolve',
                                  style: TextStyle(color: Colors.white)),
                            ),
                          if (r.equipmentPostId != null &&
                              r.equipmentStatus != 'Archived')
                            OutlinedButton.icon(
                              onPressed: busy ? null : () => _archiveListing(r),
                              style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.red)),
                              icon: const Icon(Icons.archive_outlined,
                                  size: 16, color: AppColors.red),
                              label: const Text('Archive Listing',
                                  style: TextStyle(color: AppColors.red)),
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
