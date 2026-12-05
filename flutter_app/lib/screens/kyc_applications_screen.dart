import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class KycApplicationsScreen extends StatefulWidget {
  const KycApplicationsScreen({super.key});

  @override
  State<KycApplicationsScreen> createState() => _KycApplicationsScreenState();
}

class _KycApplicationsScreenState extends State<KycApplicationsScreen> {
  String _statusFilter = 'all';
  final _searchCtrl = TextEditingController();
  List<KycApplication> _apps = [];
  bool _loading = true;
  String? _error;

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
      final data = await context.read<AuthProvider>().api.getKycApplications(
            status: _statusFilter,
            search: _searchCtrl.text.trim(),
          );
      if (mounted) setState(() => _apps = data);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openDetail(KycApplication app) async {
    final changed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => _KycDetailSheet(app: app),
    );
    if (changed == true) {
      await _load();
      if (mounted) context.read<AuthProvider>().refreshDashboardBadges();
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
                child: Text(
                  'KYC Applications',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Text('${_apps.length} results',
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
              hintText: 'Search by name, email, phone, company...',
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed: _load,
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilterChipBar(
            selected: _statusFilter,
            options: const [
              (value: 'all', label: 'All'),
              (value: 'Pending', label: 'Pending'),
              (value: 'Approved', label: 'Approved'),
              (value: 'Rejected', label: 'Rejected'),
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
          else if (_apps.isEmpty)
            const EmptyStateCard(
              icon: Icons.description_outlined,
              title: 'No applications found',
              subtitle: 'Try a different filter or search query.',
            )
          else
            ..._apps.map((app) {
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () => _openDetail(app),
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                app.displayName,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                app.email ?? app.phone ?? 'No contact',
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.textSecondary),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.bg800,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      app.documentType.replaceAll('_', ' '),
                                      style: const TextStyle(
                                          fontSize: 11, color: AppColors.textSecondary),
                                    ),
                                  ),
                                  Text(
                                    formatDate(app.submittedAt),
                                    style: const TextStyle(
                                        fontSize: 11, color: AppColors.textMuted),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            StatusPill.forStatus(app.kycStatus),
                            const SizedBox(height: 8),
                            const Icon(Icons.visibility_outlined,
                                size: 18, color: AppColors.textMuted),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}

class _KycDetailSheet extends StatefulWidget {
  final KycApplication app;

  const _KycDetailSheet({required this.app});

  @override
  State<_KycDetailSheet> createState() => _KycDetailSheetState();
}

class _KycDetailSheetState extends State<_KycDetailSheet> {
  bool _busy = false;

  Future<void> _approve() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Approve Seller Application',
      message:
          'Approving ${widget.app.displayName} will promote their role to Seller, unlock equipment listings, send a notification, and log this action.',
      confirmLabel: 'Approve & Grant Seller Access',
      confirmColor: AppColors.emerald,
    );
    if (!ok || !mounted) return;

    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().api.approveKyc(widget.app.userId);
      if (mounted) {
        showAppSnack(context, '${widget.app.displayName} approved as seller!');
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _reject() async {
    final reasonCtrl = TextEditingController();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('Reject KYC Application',
              style: TextStyle(color: AppColors.red, fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Rejecting application for ${widget.app.displayName}. Minimum 10 characters required.',
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: reasonCtrl,
                maxLines: 3,
                onChanged: (_) => setState(() {}),
                decoration: const InputDecoration(
                  hintText: 'e.g. Document image is unclear, please re-upload...',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: reasonCtrl.text.trim().length < 10
                  ? null
                  : () => Navigator.of(ctx).pop(reasonCtrl.text.trim()),
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.red),
              child: const Text('Reject', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
    reasonCtrl.dispose();
    if (reason == null || !mounted) return;

    setState(() => _busy = true);
    try {
      await context.read<AuthProvider>().api.rejectKyc(widget.app.userId, reason);
      if (mounted) {
        showAppSnack(context, 'KYC application rejected');
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final app = widget.app;
    final api = context.read<AuthProvider>().api;
    final fileUrl = app.documentFileUrl != null
        ? api.resolveMedia(app.documentFileUrl)
        : '';

    return SafeArea(
      child: DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scrollController) => Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(app.displayName,
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const Text('KYC Application Review',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  StatusPill.forStatus(app.kycStatus),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.all(20),
                children: [
                  _InfoBlock(
                    title: 'APPLICANT INFORMATION',
                    rows: [
                      ('Name', app.displayName),
                      if (app.email != null) ('Email', app.email!),
                      if (app.phone != null) ('Phone', app.phone!),
                      if (app.companyName != null) ('Company', app.companyName!),
                      ('Registered', formatDateTime(app.userCreatedAt)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _InfoBlock(
                    title: 'DOCUMENT DETAILS',
                    rows: [
                      ('Type', app.documentType.replaceAll('_', ' ')),
                      ('Submitted', formatDateTime(app.submittedAt)),
                      if (app.reviewedAt != null)
                        ('Reviewed', formatDateTime(app.reviewedAt)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'DOCUMENT PREVIEW',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textMuted,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (fileUrl.isNotEmpty)
                    fileUrl.toLowerCase().endsWith('.pdf')
                        ? Card(
                            child: ListTile(
                              leading: const Icon(Icons.picture_as_pdf,
                                  color: AppColors.red, size: 32),
                              title: const Text('PDF Document'),
                              subtitle: Text(fileUrl,
                                  maxLines: 1, overflow: TextOverflow.ellipsis),
                              trailing: TextButton(
                                onPressed: () => launchUrl(Uri.parse(fileUrl)),
                                child: const Text('Open PDF'),
                              ),
                            ),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              color: AppColors.bg950,
                              constraints: const BoxConstraints(maxHeight: 280),
                              child: Image.network(
                                fileUrl,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => const Padding(
                                  padding: EdgeInsets.all(24),
                                  child: Center(
                                    child: Text('Unable to load document image',
                                        style: TextStyle(color: AppColors.textMuted)),
                                  ),
                                ),
                              ),
                            ),
                          )
                  else if (app.documentUrl != null && app.documentUrl!.isNotEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: SelectableText(
                          app.documentUrl!,
                          style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
                        ),
                      ),
                    )
                  else
                    const EmptyStateCard(
                      icon: Icons.description_outlined,
                      title: 'No document uploaded',
                    ),
                  if (app.rejectionReason != null &&
                      app.rejectionReason!.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.red.withValues(alpha: 0.35)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'PREVIOUS REJECTION REASON',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.red,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(app.rejectionReason!),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (app.kycStatus == 'Pending')
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.bg900,
                  border: Border(top: BorderSide(color: AppColors.border800)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _busy ? null : _reject,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.red),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.cancel_outlined, color: AppColors.red),
                        label: const Text('Reject',
                            style: TextStyle(color: AppColors.red)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: _busy ? null : _approve,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.emerald,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        icon: const Icon(Icons.check_circle_outline,
                            color: Colors.white),
                        label: const Text('Approve Seller',
                            style: TextStyle(
                                color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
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

class _InfoBlock extends StatelessWidget {
  final String title;
  final List<(String, String)> rows;

  const _InfoBlock({required this.title, required this.rows});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bg800.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border800),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.textMuted,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 10),
          ...rows.map((r) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(r.$1,
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.textSecondary)),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        r.$2,
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
