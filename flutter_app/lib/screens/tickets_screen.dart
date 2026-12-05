import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({super.key});

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  String _filterStatus = 'Open';
  List<SupportTicket> _tickets = [];
  bool _loading = true;
  String? _error;
  final Set<int> _expanded = {};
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
      final data = await context
          .read<AuthProvider>()
          .api
          .getTickets(status: _filterStatus.isEmpty ? null : _filterStatus);
      if (mounted) setState(() => _tickets = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateTicket(int id, {String? status, String? priority}) async {
    setState(() => _busyIds.add(id));
    try {
      await context
          .read<AuthProvider>()
          .api
          .updateTicket(id: id, status: status, priority: priority);
      if (mounted) {
        showAppSnack(context, 'Ticket #$id updated');
        await _load();
        if (mounted) context.read<AuthProvider>().refreshDashboardBadges();
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(id));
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
                    Text('Support Tickets',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text(
                      'Manage user support issues and bug reports',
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
            options: const [
              (value: 'Open', label: 'Open'),
              (value: 'In Progress', label: 'In Progress'),
              (value: 'Resolved', label: 'Resolved'),
              (value: 'Closed', label: 'Closed'),
              (value: '', label: 'All'),
            ],
            onSelected: (v) {
              setState(() => _filterStatus = v);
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
          else if (_tickets.isEmpty)
            const EmptyStateCard(
              icon: Icons.support_agent,
              title: 'No support tickets found',
              subtitle: 'All clear for the selected filter.',
            )
          else
            ..._tickets.map((t) {
              final isExpanded = _expanded.contains(t.id);
              final busy = _busyIds.contains(t.id);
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
                          StatusPill.forStatus(t.status),
                          StatusPill.forStatus(t.priority),
                          Text('#${t.id}',
                              style: const TextStyle(
                                  fontSize: 12, color: AppColors.textMuted)),
                          Text(formatDateTime(t.createdAt),
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.textMuted)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(t.subject,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 15)),
                      const SizedBox(height: 6),
                      Text(
                        'Raised by: ${t.userEmail} (${t.userRole}) · Category: ${t.category}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      TextButton.icon(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () {
                          setState(() {
                            if (isExpanded) {
                              _expanded.remove(t.id);
                            } else {
                              _expanded.add(t.id);
                            }
                          });
                        },
                        icon: Icon(
                            isExpanded ? Icons.visibility_off : Icons.visibility,
                            size: 16),
                        label:
                            Text(isExpanded ? 'Hide Description' : 'View Description'),
                      ),
                      if (isExpanded)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: AppColors.bg950,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: AppColors.border800),
                          ),
                          child: Text(t.description, style: const TextStyle(fontSize: 13)),
                        ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: t.status,
                              decoration: const InputDecoration(
                                labelText: 'Status',
                                isDense: true,
                              ),
                              items: const ['Open', 'In Progress', 'Resolved', 'Closed']
                                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                                  .toList(),
                              onChanged: busy
                                  ? null
                                  : (v) {
                                      if (v != null && v != t.status) {
                                        _updateTicket(t.id, status: v);
                                      }
                                    },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: t.priority,
                              decoration: const InputDecoration(
                                labelText: 'Priority',
                                isDense: true,
                              ),
                              items: const ['Low', 'Medium', 'High']
                                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                                  .toList(),
                              onChanged: busy
                                  ? null
                                  : (v) {
                                      if (v != null && v != t.priority) {
                                        _updateTicket(t.id, priority: v);
                                      }
                                    },
                            ),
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
