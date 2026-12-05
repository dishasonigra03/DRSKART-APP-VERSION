import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final _searchCtrl = TextEditingController();
  final _ipCtrl = TextEditingController();
  final _reasonCtrl = TextEditingController();

  List<LoginHistoryRecord> _history = [];
  List<IpBlacklistRecord> _blacklist = [];
  List<AuditLogRecord> _auditLogs = [];
  bool _loading = true;
  bool _addingIp = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 3, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    _ipCtrl.dispose();
    _reasonCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = context.read<AuthProvider>().api;
      final res = await Future.wait([
        api.getLoginHistory(search: _searchCtrl.text.trim()),
        api.getIpBlacklist(),
        api.getAuditLogs(),
      ]);
      if (mounted) {
        setState(() {
          _history = res[0] as List<LoginHistoryRecord>;
          _blacklist = res[1] as List<IpBlacklistRecord>;
          _auditLogs = res[2] as List<AuditLogRecord>;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addIp() async {
    final ip = _ipCtrl.text.trim();
    if (ip.isEmpty) {
      showAppSnack(context, 'Enter an IP address', isError: true);
      return;
    }
    setState(() => _addingIp = true);
    try {
      await context
          .read<AuthProvider>()
          .api
          .addIpToBlacklist(ip, _reasonCtrl.text);
      _ipCtrl.clear();
      _reasonCtrl.clear();
      if (mounted) showAppSnack(context, 'IP $ip blacklisted');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _addingIp = false);
    }
  }

  Future<void> _removeIp(String ip) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Unblock IP Address',
      message: 'Remove $ip from the blacklist?',
      confirmLabel: 'Unblock',
      confirmColor: AppColors.emerald,
    );
    if (!ok || !mounted) return;
    try {
      await context.read<AuthProvider>().api.removeIpFromBlacklist(ip);
      if (mounted) showAppSnack(context, 'IP $ip unblocked');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Security, IPs & Audit Logs',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text(
                      'Monitor logins, block suspicious IPs, and inspect audit trail',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        TabBar(
          controller: _tabCtrl,
          tabs: [
            Tab(text: 'Login History (${_history.length})'),
            Tab(text: 'IP Blacklist (${_blacklist.length})'),
            Tab(text: 'Audit Logs (${_auditLogs.length})'),
          ],
        ),
        Expanded(
          child: _loading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: ErrorStateCard(message: _error!, onRetry: _load),
                    )
                  : TabBarView(
                      controller: _tabCtrl,
                      children: [
                        // 1. Login History
                        RefreshIndicator(
                          onRefresh: _load,
                          child: ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              TextField(
                                controller: _searchCtrl,
                                onSubmitted: (_) => _load(),
                                decoration: InputDecoration(
                                  prefixIcon: const Icon(Icons.search),
                                  hintText: 'Search by Email, Phone, or IP...',
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.arrow_forward),
                                    onPressed: _load,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (_history.isEmpty)
                                const EmptyStateCard(
                                  icon: Icons.history,
                                  title: 'No login history found',
                                )
                              else
                                ..._history.map((h) => Card(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        title: Text(
                                          h.email ?? h.phone ?? 'User #${h.userId}',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold),
                                        ),
                                        subtitle: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const SizedBox(height: 4),
                                            Text(
                                              'IP: ${h.ipAddress} · ${h.role.toUpperCase()}',
                                              style: const TextStyle(
                                                  fontFamily: 'monospace',
                                                  fontSize: 12,
                                                  color: AppColors.cyan),
                                            ),
                                            Text(
                                              h.userAgent,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontSize: 11,
                                                  color: AppColors.textSecondary),
                                            ),
                                            Text(
                                              formatDateTime(h.createdAt),
                                              style: const TextStyle(
                                                  fontSize: 11,
                                                  color: AppColors.textMuted),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )),
                            ],
                          ),
                        ),

                        // 2. IP Blacklist
                        RefreshIndicator(
                          onRefresh: _load,
                          child: ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.stretch,
                                    children: [
                                      const Text(
                                        'Block New IP Address',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold, fontSize: 15),
                                      ),
                                      const SizedBox(height: 12),
                                      TextField(
                                        controller: _ipCtrl,
                                        decoration: const InputDecoration(
                                          labelText: 'IP Address *',
                                          hintText: 'e.g. 192.168.1.10',
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      TextField(
                                        controller: _reasonCtrl,
                                        decoration: const InputDecoration(
                                          labelText: 'Reason (Optional)',
                                          hintText: 'Why is this blocked?',
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      ElevatedButton.icon(
                                        onPressed: _addingIp ? null : _addIp,
                                        style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.red),
                                        icon: const Icon(Icons.block,
                                            color: Colors.white, size: 18),
                                        label: const Text('Block IP',
                                            style: TextStyle(color: Colors.white)),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),
                              if (_blacklist.isEmpty)
                                const EmptyStateCard(
                                  icon: Icons.verified_user_outlined,
                                  title: 'No IP addresses are currently blocked',
                                )
                              else
                                ..._blacklist.map((b) => Card(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        leading: const Icon(Icons.block,
                                            color: AppColors.red),
                                        title: Text(
                                          b.ipAddress,
                                          style: const TextStyle(
                                            fontFamily: 'monospace',
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.red,
                                          ),
                                        ),
                                        subtitle: Text(
                                          '${b.reason ?? 'No reason'} · ${formatDate(b.createdAt)}',
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors.textSecondary),
                                        ),
                                        trailing: TextButton(
                                          onPressed: () => _removeIp(b.ipAddress),
                                          child: const Text('Unblock',
                                              style:
                                                  TextStyle(color: AppColors.emerald)),
                                        ),
                                      ),
                                    )),
                            ],
                          ),
                        ),

                        // 3. Audit Logs
                        RefreshIndicator(
                          onRefresh: _load,
                          child: _auditLogs.isEmpty
                              ? ListView(
                                  padding: const EdgeInsets.all(16),
                                  children: const [
                                    EmptyStateCard(
                                      icon: Icons.receipt_long,
                                      title: 'No audit logs recorded yet',
                                    ),
                                  ],
                                )
                              : ListView.builder(
                                  padding: const EdgeInsets.all(16),
                                  itemCount: _auditLogs.length,
                                  itemBuilder: (ctx, i) {
                                    final a = _auditLogs[i];
                                    return Card(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        title: Row(
                                          children: [
                                            StatusPill(
                                              label: a.action,
                                              color: AppColors.violetLight,
                                            ),
                                            const SizedBox(width: 8),
                                            if (a.entityType != null)
                                              Text(
                                                '${a.entityType}${a.entityId != null ? ' #${a.entityId}' : ''}',
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: AppColors.textSecondary),
                                              ),
                                          ],
                                        ),
                                        subtitle: Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Text(
                                            '${a.userEmail ?? 'Admin'} · IP: ${a.ipAddress ?? '—'} · ${formatDateTime(a.createdAt)}',
                                            style: const TextStyle(
                                                fontSize: 11,
                                                color: AppColors.textMuted),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                        ),
                      ],
                    ),
        ),
      ],
    );
  }
}
