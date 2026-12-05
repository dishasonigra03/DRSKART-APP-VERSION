import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class PromotionsScreen extends StatefulWidget {
  const PromotionsScreen({super.key});

  @override
  State<PromotionsScreen> createState() => _PromotionsScreenState();
}

class _PromotionsScreenState extends State<PromotionsScreen> {
  String _statusFilter = 'Pending';
  List<PromotionItem> _promotions = [];
  bool _paidPromotionsEnabled = false;
  bool _loading = true;
  bool _togglingFlag = false;
  String? _error;
  final Map<int, TextEditingController> _noteControllers = {};
  final Set<int> _busyIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    for (final c in _noteControllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _noteFor(int id) =>
      _noteControllers.putIfAbsent(id, () => TextEditingController());

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = context.read<AuthProvider>().api;
      final results = await Future.wait([
        api.getPromotions(status: _statusFilter.isEmpty ? null : _statusFilter),
        api.getFeatureFlags(),
      ]);
      if (mounted) {
        setState(() {
          _promotions = results[0] as List<PromotionItem>;
          final flags = results[1] as Map<String, bool>;
          _paidPromotionsEnabled = flags['enable_paid_promotions'] ?? false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleFlag() async {
    setState(() => _togglingFlag = true);
    try {
      final next = !_paidPromotionsEnabled;
      await context
          .read<AuthProvider>()
          .api
          .updateFeatureFlag('enable_paid_promotions', next);
      setState(() => _paidPromotionsEnabled = next);
      if (mounted) {
        showAppSnack(context, 'Paid promotions ${next ? 'enabled' : 'disabled'} globally');
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _togglingFlag = false);
    }
  }

  Future<void> _updatePromo(PromotionItem item, String status) async {
    setState(() => _busyIds.add(item.id));
    try {
      final note = _noteFor(item.id).text.trim();
      await context.read<AuthProvider>().api.updatePromotionStatus(
            id: item.id,
            status: status,
            adminNote: note.isEmpty ? null : note,
          );
      if (mounted) {
        showAppSnack(context, 'Promotion #${item.id} marked $status');
      }
      await _load();
      if (mounted) context.read<AuthProvider>().refreshDashboardBadges();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(item.id));
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    Text('Promotion Requests',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text(
                      'Approve or reject seller promotion requests',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
            ],
          ),
          const SizedBox(height: 12),

          // Feature flag card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (_paidPromotionsEnabled ? AppColors.emerald : AppColors.red)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.campaign_outlined,
                      color: _paidPromotionsEnabled ? AppColors.emerald : AppColors.red,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Paid Promotions Feature',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        Text(
                          _paidPromotionsEnabled
                              ? 'Globally Enabled'
                              : 'Globally Disabled',
                          style: TextStyle(
                            fontSize: 12,
                            color: _paidPromotionsEnabled
                                ? AppColors.emerald
                                : AppColors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _togglingFlag
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : Switch(
                          value: _paidPromotionsEnabled,
                          activeThumbColor: AppColors.emerald,
                          onChanged: (_) => _toggleFlag(),
                        ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          FilterChipBar(
            selected: _statusFilter,
            options: const [
              (value: 'Pending', label: 'Pending'),
              (value: 'Active', label: 'Active'),
              (value: 'Rejected', label: 'Rejected'),
              (value: 'Expired', label: 'Expired'),
              (value: '', label: 'All'),
            ],
            onSelected: (v) {
              setState(() => _statusFilter = v);
              _load();
            },
          ),
          const SizedBox(height: 14),

          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            ErrorStateCard(message: _error!, onRetry: _load)
          else if (_promotions.isEmpty)
            const EmptyStateCard(
              icon: Icons.filter_list_off,
              title: 'No promotion requests found',
              subtitle: 'Try selecting a different status tab.',
            )
          else
            ..._promotions.map((p) {
              final busy = _busyIds.contains(p.id);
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
                          StatusPill.forStatus(p.status),
                          StatusPill(
                            label: p.type == 'sponsored'
                                ? 'Sponsored Listing'
                                : 'Hero Carousel',
                            color: p.type == 'sponsored'
                                ? AppColors.amber
                                : AppColors.emerald,
                          ),
                          Text('#${p.id}',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        p.equipmentTitle,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Seller: ${p.sellerEmail}${p.sellerCompany != null ? ' (${p.sellerCompany})' : ''}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Plan: ${p.planName} · ${formatInr(p.planPrice)} · ${p.durationDays} days · ${p.equipmentCategory}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      Text(
                        'Ref: ${p.paymentReference ?? 'N/A'} · Requested: ${formatDateTime(p.createdAt)}',
                        style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      if (p.expiresAt != null && p.status == 'Active')
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            'Expires: ${formatDateTime(p.expiresAt)}',
                            style:
                                const TextStyle(fontSize: 12, color: AppColors.emerald),
                          ),
                        ),
                      if (p.adminNote != null && p.adminNote!.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text('Admin note: ${p.adminNote}',
                              style: const TextStyle(fontSize: 12)),
                        ),
                      if (p.status == 'Pending') ...[
                        const SizedBox(height: 12),
                        TextField(
                          controller: _noteFor(p.id),
                          decoration: const InputDecoration(
                            hintText: 'Optional admin note...',
                            isDense: true,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: busy ? null : () => _updatePromo(p, 'Active'),
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.emerald),
                                icon: const Icon(Icons.check_circle_outline,
                                    size: 16, color: Colors.white),
                                label: const Text('Approve & Activate',
                                    style: TextStyle(color: Colors.white)),
                              ),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton.icon(
                              onPressed: busy ? null : () => _updatePromo(p, 'Rejected'),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: AppColors.red),
                              ),
                              icon: const Icon(Icons.cancel_outlined,
                                  size: 16, color: AppColors.red),
                              label: const Text('Reject',
                                  style: TextStyle(color: AppColors.red)),
                            ),
                          ],
                        ),
                      ],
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
