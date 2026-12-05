import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final _searchCtrl = TextEditingController();
  String _roleFilter = '';
  String _statusFilter = '';
  List<PlatformUser> _users = [];
  bool _loading = true;
  String? _error;
  final Set<int> _busyIds = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await context.read<AuthProvider>().api.getUsers(
            search: _searchCtrl.text.trim(),
            role: _roleFilter,
            status: _statusFilter,
          );
      if (mounted) setState(() => _users = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleSuspend(PlatformUser u) async {
    final isSuspended = u.status == 'Suspended';
    final ok = await showConfirmDialog(
      context,
      title: isSuspended ? 'Reactivate User Account' : 'Suspend User Account',
      message: isSuspended
          ? 'Reactivate ${u.displayName} (${u.email ?? u.phone})?'
          : 'Suspend ${u.displayName}? They will lose platform access.',
      confirmLabel: isSuspended ? 'Reactivate' : 'Suspend',
      confirmColor: isSuspended ? AppColors.emerald : AppColors.red,
    );
    if (!ok || !mounted) return;

    setState(() => _busyIds.add(u.id));
    try {
      final api = context.read<AuthProvider>().api;
      if (isSuspended) {
        await api.reactivateUser(u.id);
      } else {
        await api.suspendUser(u.id);
      }
      if (mounted) {
        showAppSnack(
            context, isSuspended ? 'User reactivated' : 'User suspended');
      }
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(u.id));
    }
  }

  Future<void> _togglePaidPromo(PlatformUser u) async {
    setState(() => _busyIds.add(u.id));
    try {
      await context
          .read<AuthProvider>()
          .api
          .togglePaidPromotionsAccess(u.id, !u.paidPromotionsEnabled);
      if (mounted) {
        showAppSnack(
          context,
          'Paid promotions ${!u.paidPromotionsEnabled ? 'allowed' : 'revoked'}',
        );
      }
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busyIds.remove(u.id));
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
                child: Text('User Management',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              Text('${_users.length} users',
                  style: const TextStyle(fontSize: 12, color: AppColors.textMuted)),
              IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _searchCtrl,
            onSubmitted: (_) => _load(),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.search),
              hintText: 'Search by name, email, phone...',
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _load,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _roleFilter,
                  decoration: const InputDecoration(labelText: 'Role', isDense: true),
                  items: const [
                    DropdownMenuItem(value: '', child: Text('All Roles')),
                    DropdownMenuItem(value: 'user', child: Text('Buyer')),
                    DropdownMenuItem(value: 'buyer', child: Text('Buyer (legacy)')),
                    DropdownMenuItem(value: 'seller', child: Text('Seller')),
                    DropdownMenuItem(value: 'admin', child: Text('Admin')),
                  ],
                  onChanged: (v) {
                    setState(() => _roleFilter = v ?? '');
                    _load();
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _statusFilter,
                  decoration: const InputDecoration(labelText: 'Status', isDense: true),
                  items: const [
                    DropdownMenuItem(value: '', child: Text('All Statuses')),
                    DropdownMenuItem(value: 'Active', child: Text('Active')),
                    DropdownMenuItem(value: 'Suspended', child: Text('Suspended')),
                    DropdownMenuItem(value: 'Blocked', child: Text('Blocked')),
                  ],
                  onChanged: (v) {
                    setState(() => _statusFilter = v ?? '');
                    _load();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            ErrorStateCard(message: _error!, onRetry: _load)
          else if (_users.isEmpty)
            const EmptyStateCard(icon: Icons.people_outline, title: 'No users found')
          else
            ..._users.map((u) {
              final busy = _busyIds.contains(u.id);
              final initial =
                  (u.firstName?.isNotEmpty == true ? u.firstName![0] : (u.email?.isNotEmpty == true ? u.email![0] : 'U'))
                      .toUpperCase();
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: AppColors.bg800,
                            child: Text(initial,
                                style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(u.displayName,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold, fontSize: 15)),
                                Text(
                                  [u.email, u.phone]
                                      .where((s) => s != null && s.isNotEmpty)
                                      .join(' · '),
                                  style: const TextStyle(
                                      fontSize: 12, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          StatusPill.forStatus(u.status),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          StatusPill(
                            label: u.role.toUpperCase(),
                            color: u.role == 'admin'
                                ? AppColors.violetLight
                                : u.role == 'seller'
                                    ? AppColors.emerald
                                    : AppColors.blue,
                          ),
                          if (u.kycStatus != null)
                            StatusPill(
                              label: 'KYC: ${u.kycStatus}',
                              color: u.kycStatus == 'Approved'
                                  ? AppColors.emerald
                                  : u.kycStatus == 'Rejected'
                                      ? AppColors.red
                                      : AppColors.amber,
                            ),
                          Text('Joined ${formatDate(u.createdAt)}',
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.textMuted)),
                        ],
                      ),
                      if (u.role == 'seller' || u.role != 'admin') ...[
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (u.role == 'seller')
                              TextButton.icon(
                                onPressed: busy ? null : () => _togglePaidPromo(u),
                                icon: Icon(
                                  u.paidPromotionsEnabled
                                      ? Icons.star
                                      : Icons.star_border,
                                  size: 16,
                                  color: u.paidPromotionsEnabled
                                      ? AppColors.amber
                                      : AppColors.textMuted,
                                ),
                                label: Text(
                                  u.paidPromotionsEnabled
                                      ? 'Promo: Allowed'
                                      : 'Promo: Denied',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: u.paidPromotionsEnabled
                                        ? AppColors.amber
                                        : AppColors.textSecondary,
                                  ),
                                ),
                              ),
                            if (u.role != 'admin')
                              TextButton.icon(
                                onPressed: busy ? null : () => _toggleSuspend(u),
                                icon: Icon(
                                  u.status == 'Suspended'
                                      ? Icons.verified_user_outlined
                                      : Icons.block,
                                  size: 16,
                                  color: u.status == 'Suspended'
                                      ? AppColors.emerald
                                      : AppColors.red,
                                ),
                                label: Text(
                                  u.status == 'Suspended' ? 'Reactivate' : 'Suspend',
                                  style: TextStyle(
                                    color: u.status == 'Suspended'
                                        ? AppColors.emerald
                                        : AppColors.red,
                                  ),
                                ),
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
