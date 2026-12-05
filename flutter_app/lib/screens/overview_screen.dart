import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class OverviewScreen extends StatefulWidget {
  final ValueChanged<int> onNavigateTab;

  const OverviewScreen({super.key, required this.onNavigateTab});

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  AdminDashboardStats? _stats;
  bool _loading = true;
  String? _error;
  String? _exportingType;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final auth = context.read<AuthProvider>();
      final stats = await auth.api.getDashboardStats();
      auth.setCachedStats(stats);
      if (mounted) setState(() => _stats = stats);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _exportCsv(String type) async {
    setState(() => _exportingType = type);
    try {
      final res = await context.read<AuthProvider>().api.downloadReportCsv(type);
      if (mounted) {
        await showCsvPreviewDialog(
          context,
          filename: res.filename,
          csvContent: res.csv,
        );
      }
    } catch (e) {
      if (mounted) showAppSnack(context, 'Failed to download CSV: $e', isError: true);
    } finally {
      if (mounted) setState(() => _exportingType = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: ErrorStateCard(message: _error!, onRetry: _loadStats),
      );
    }

    final stats = _stats!;
    final professions = stats.professions.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final totalProf = professions.fold<int>(0, (acc, e) => acc + e.value);

    return RefreshIndicator(
      onRefresh: _loadStats,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Actionable Alert Pills
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              if (stats.pendingKyc > 0)
                _AlertChip(
                  color: AppColors.amber,
                  label:
                      '${stats.pendingKyc} KYC application${stats.pendingKyc > 1 ? 's' : ''} pending review',
                  onTap: () => widget.onNavigateTab(3),
                ),
              if (stats.pendingPromotions > 0)
                _AlertChip(
                  color: AppColors.violetLight,
                  label:
                      '${stats.pendingPromotions} Promotion request${stats.pendingPromotions > 1 ? 's' : ''} pending',
                  onTap: () => widget.onNavigateTab(2),
                ),
              if (stats.openTickets > 0)
                _AlertChip(
                  color: AppColors.sky,
                  label:
                      '${stats.openTickets} Support ticket${stats.openTickets > 1 ? 's' : ''} pending',
                  onTap: () => widget.onNavigateTab(4),
                ),
            ],
          ),
          if (stats.pendingKyc > 0 ||
              stats.pendingPromotions > 0 ||
              stats.openTickets > 0)
            const SizedBox(height: 16),

          // KPI Grid
          LayoutBuilder(
            builder: (ctx, constraints) {
              final cols = constraints.maxWidth >= 900
                  ? 4
                  : constraints.maxWidth >= 560
                      ? 2
                      : 2;
              return GridView.count(
                crossAxisCount: cols,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: constraints.maxWidth >= 560 ? 1.5 : 1.15,
                children: [
                  _KpiCard(
                    label: 'Total Buyers',
                    value: '${stats.totalUsers}',
                    sub: 'Registered user accounts',
                    icon: Icons.people_outline,
                    color: AppColors.blue,
                  ),
                  _KpiCard(
                    label: 'Active Sellers',
                    value: '${stats.totalSellers}',
                    sub: 'Approved seller accounts',
                    icon: Icons.trending_up,
                    color: AppColors.emerald,
                  ),
                  _KpiCard(
                    label: 'Pending KYC',
                    value: '${stats.pendingKyc}',
                    sub: 'Awaiting admin review',
                    icon: Icons.schedule,
                    color: AppColors.amber,
                    onTap: () => widget.onNavigateTab(3),
                  ),
                  _KpiCard(
                    label: 'Total Listings',
                    value: '${stats.totalListings}',
                    sub: 'Equipment posts',
                    icon: Icons.inventory_2_outlined,
                    color: AppColors.violetLight,
                    onTap: () => widget.onNavigateTab(10),
                  ),
                  _KpiCard(
                    label: 'Active Inquiries',
                    value: '${stats.activeInquiries}',
                    sub: 'Open conversations',
                    icon: Icons.chat_bubble_outline,
                    color: AppColors.pink,
                    onTap: () => widget.onNavigateTab(7),
                  ),
                  _KpiCard(
                    label: 'Approved KYC',
                    value: '${stats.approvedKyc}',
                    sub: 'Verified sellers',
                    icon: Icons.check_circle_outline,
                    color: AppColors.cyan,
                  ),
                  _KpiCard(
                    label: 'Pending Promos',
                    value: '${stats.pendingPromotions}',
                    sub: 'Awaiting approval',
                    icon: Icons.auto_awesome,
                    color: AppColors.indigo,
                    onTap: () => widget.onNavigateTab(2),
                  ),
                  _KpiCard(
                    label: 'Open Tickets',
                    value: '${stats.openTickets}',
                    sub: 'Awaiting resolution',
                    icon: Icons.support_agent,
                    color: AppColors.sky,
                    onTap: () => widget.onNavigateTab(4),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 24),

          // Demographics
          if (professions.isNotEmpty) ...[
            const Text(
              'User Demographics',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: professions.map((entry) {
                    final pct = totalProf > 0
                        ? ((entry.value / totalProf) * 100).round()
                        : 0;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  entry.key,
                                  style: const TextStyle(
                                      color: AppColors.textPrimary, fontSize: 13),
                                ),
                              ),
                              Text(
                                '${entry.value} ($pct%)',
                                style: const TextStyle(
                                  fontFamily: 'monospace',
                                  color: AppColors.textSecondary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(999),
                            child: LinearProgressIndicator(
                              value: totalProf > 0 ? entry.value / totalProf : 0,
                              minHeight: 8,
                              backgroundColor: AppColors.bg950,
                              valueColor: const AlwaysStoppedAnimation(AppColors.violet),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],

          // Quick Actions
          const Text(
            'Quick Actions',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _QuickActionTile(
                icon: Icons.verified_user_outlined,
                color: AppColors.amber,
                title: 'Review KYC',
                subtitle: 'Approve or reject sellers',
                onTap: () => widget.onNavigateTab(3),
              ),
              _QuickActionTile(
                icon: Icons.auto_awesome,
                color: AppColors.violetLight,
                title: 'Promotions',
                subtitle: 'Sponsored & carousel',
                onTap: () => widget.onNavigateTab(2),
              ),
              _QuickActionTile(
                icon: Icons.people_outline,
                color: AppColors.blue,
                title: 'Manage Users',
                subtitle: 'Suspend or reactivate',
                onTap: () => widget.onNavigateTab(8),
              ),
              _QuickActionTile(
                icon: Icons.security,
                color: AppColors.red,
                title: 'Security & IPs',
                subtitle: 'Logins, bans, audit logs',
                onTap: () => widget.onNavigateTab(9),
              ),
              _QuickActionTile(
                icon: Icons.support_agent,
                color: AppColors.sky,
                title: 'Review Tickets',
                subtitle: 'Resolve user support',
                onTap: () => widget.onNavigateTab(4),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Reports & CSV Exports
          const Text(
            'Reports & CSV Exports',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _CsvExportButton(
                label: 'Dashboard Stats',
                type: 'summary',
                color: AppColors.blue,
                loading: _exportingType == 'summary',
                onTap: () => _exportCsv('summary'),
              ),
              _CsvExportButton(
                label: 'Buyers List',
                type: 'buyers',
                color: AppColors.emerald,
                loading: _exportingType == 'buyers',
                onTap: () => _exportCsv('buyers'),
              ),
              _CsvExportButton(
                label: 'Sellers List',
                type: 'sellers',
                color: AppColors.violetLight,
                loading: _exportingType == 'sellers',
                onTap: () => _exportCsv('sellers'),
              ),
              _CsvExportButton(
                label: 'KYC Apps',
                type: 'kyc',
                color: AppColors.amber,
                loading: _exportingType == 'kyc',
                onTap: () => _exportCsv('kyc'),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _AlertChip extends StatelessWidget {
  final Color color;
  final String label;
  final VoidCallback onTap;

  const _AlertChip({required this.color, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.info_outline, size: 16, color: color),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.arrow_forward, size: 14, color: color),
          ],
        ),
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;
  final VoidCallback? onTap;

  const _KpiCard({
    required this.label,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.bg900,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border800),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                if (onTap != null)
                  const Icon(Icons.chevron_right, size: 16, color: AppColors.textMuted),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 210,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.bg900,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border800),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CsvExportButton extends StatelessWidget {
  final String label;
  final String type;
  final Color color;
  final bool loading;
  final VoidCallback onTap;

  const _CsvExportButton({
    required this.label,
    required this.type,
    required this.color,
    required this.loading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: loading ? null : onTap,
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.bg900,
        side: const BorderSide(color: AppColors.border700),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: loading
          ? const SizedBox(
              width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
          : Icon(Icons.download_rounded, color: color, size: 18),
      label: Text(label, style: const TextStyle(color: Colors.white)),
    );
  }
}
