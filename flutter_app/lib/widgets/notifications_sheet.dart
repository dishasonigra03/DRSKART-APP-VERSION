import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import 'common_widgets.dart';

class NotificationsSheet extends StatefulWidget {
  final VoidCallback? onChanged;

  const NotificationsSheet({super.key, this.onChanged});

  @override
  State<NotificationsSheet> createState() => _NotificationsSheetState();
}

class _NotificationsSheetState extends State<NotificationsSheet> {
  List<AdminNotificationItem> _items = [];
  bool _loading = true;
  String? _error;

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
      final api = context.read<AuthProvider>().api;
      final data = await api.getNotifications();
      if (mounted) setState(() => _items = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _markRead(int id) async {
    try {
      await context.read<AuthProvider>().api.markNotificationRead(id);
      setState(() {
        _items = _items
            .map((n) => n.id == id
                ? AdminNotificationItem(
                    id: n.id,
                    type: n.type,
                    message: n.message,
                    isRead: true,
                    createdAt: n.createdAt,
                  )
                : n)
            .toList();
      });
      widget.onChanged?.call();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final unread = _items.where((n) => !n.isRead).length;
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.7,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Row(
                children: [
                  const Icon(Icons.notifications_active_outlined,
                      color: AppColors.violetLight),
                  const SizedBox(width: 10),
                  const Text(
                    'Admin Notifications',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  if (unread > 0)
                    StatusPill(label: '$unread unread', color: AppColors.amber),
                  const Spacer(),
                  IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? Padding(
                          padding: const EdgeInsets.all(16),
                          child: ErrorStateCard(message: _error!, onRetry: _load),
                        )
                      : _items.isEmpty
                          ? const Center(
                              child: Text(
                                'No notifications yet',
                                style: TextStyle(color: AppColors.textSecondary),
                              ),
                            )
                          : ListView.separated(
                              itemCount: _items.length,
                              separatorBuilder: (_, _) => const Divider(height: 1),
                              itemBuilder: (ctx, index) {
                                final n = _items[index];
                                return ListTile(
                                  tileColor: n.isRead
                                      ? null
                                      : AppColors.violet.withValues(alpha: 0.08),
                                  title: Text(
                                    n.message,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: n.isRead
                                          ? FontWeight.normal
                                          : FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: Text(
                                      '${n.type} · ${formatDateTime(n.createdAt)}',
                                      style: const TextStyle(
                                          fontSize: 11, color: AppColors.textMuted),
                                    ),
                                  ),
                                  trailing: n.isRead
                                      ? const Icon(Icons.done_all,
                                          size: 16, color: AppColors.textMuted)
                                      : IconButton(
                                          tooltip: 'Mark as read',
                                          icon: const Icon(Icons.check_circle_outline,
                                              color: AppColors.emerald),
                                          onPressed: () => _markRead(n.id),
                                        ),
                                );
                              },
                            ),
            ),
          ],
        ),
      ),
    );
  }
}
