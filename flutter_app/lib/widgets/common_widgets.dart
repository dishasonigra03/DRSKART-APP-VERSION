import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../config/api_config.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';

String formatInr(num amount) {
  return NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  ).format(amount);
}

String formatDateTime(String? raw) {
  if (raw == null || raw.isEmpty) return '—';
  final dt = DateTime.tryParse(raw);
  if (dt == null) return raw;
  return DateFormat('dd MMM yyyy, hh:mm a').format(dt.toLocal());
}

String formatDate(String? raw) {
  if (raw == null || raw.isEmpty) return '—';
  final dt = DateTime.tryParse(raw);
  if (dt == null) return raw;
  return DateFormat('dd MMM yyyy').format(dt.toLocal());
}

void showAppSnack(BuildContext context, String message, {bool isError = false}) {
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [
          Icon(
            isError ? Icons.error_outline : Icons.check_circle_outline,
            color: isError ? AppColors.red : AppColors.emerald,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(message)),
        ],
      ),
      backgroundColor: isError ? const Color(0xFF3F1317) : const Color(0xFF0A2E24),
    ),
  );
}

class StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const StatusPill({
    super.key,
    required this.label,
    required this.color,
    this.icon,
  });

  factory StatusPill.forStatus(String status) {
    switch (status) {
      case 'Active':
      case 'Approved':
      case 'Resolved':
      case 'Completed':
        return StatusPill(
          label: status,
          color: AppColors.emerald,
          icon: Icons.check_circle_outline,
        );
      case 'Pending':
      case 'Open':
        return StatusPill(
          label: status,
          color: AppColors.amber,
          icon: Icons.schedule,
        );
      case 'In Progress':
      case 'Reviewed':
        return StatusPill(
          label: status,
          color: AppColors.blue,
          icon: Icons.autorenew,
        );
      case 'Rejected':
      case 'Suspended':
      case 'Blocked':
      case 'High':
        return StatusPill(
          label: status,
          color: AppColors.red,
          icon: Icons.cancel_outlined,
        );
      case 'Medium':
        return StatusPill(label: status, color: Colors.orange);
      default:
        return StatusPill(label: status, color: AppColors.textSecondary);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class FilterChipBar extends StatelessWidget {
  final List<({String value, String label})> options;
  final String selected;
  final ValueChanged<String> onSelected;
  final Color activeColor;

  const FilterChipBar({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
    this.activeColor = AppColors.violet,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((opt) {
          final isSelected = opt.value == selected;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(opt.label),
              selected: isSelected,
              onSelected: (_) => onSelected(opt.value),
              selectedColor: activeColor.withValues(alpha: 0.25),
              backgroundColor: AppColors.bg800,
              side: BorderSide(
                color: isSelected ? activeColor : AppColors.border700,
              ),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : AppColors.textSecondary,
                fontWeight: FontWeight.w600,
                fontSize: 12,
              ),
              showCheckmark: false,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class EmptyStateCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  const EmptyStateCard({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.bg900,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border800),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 42, color: AppColors.textMuted),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
            textAlign: TextAlign.center,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

class ErrorStateCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorStateCard({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return EmptyStateCard(
      icon: Icons.cloud_off_rounded,
      title: 'Unable to load data',
      subtitle: message,
      action: ElevatedButton.icon(
        onPressed: onRetry,
        style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
        icon: const Icon(Icons.refresh, size: 18, color: Colors.white),
        label: const Text('Retry', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  Color confirmColor = AppColors.red,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      content: Text(message, style: const TextStyle(color: AppColors.textSecondary)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          style: ElevatedButton.styleFrom(backgroundColor: confirmColor),
          child: Text(confirmLabel, style: const TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
  return result == true;
}

Future<void> showCsvPreviewDialog(
  BuildContext context, {
  required String filename,
  required String csvContent,
}) async {
  await showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.table_chart, color: AppColors.violetLight, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              filename,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      content: SizedBox(
        width: 560,
        height: 360,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.bg950,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border800),
          ),
          child: SingleChildScrollView(
            child: SelectableText(
              csvContent.isEmpty ? 'No rows available in this report.' : csvContent,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ),
      ),
      actions: [
        TextButton.icon(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: csvContent));
            if (ctx.mounted) {
              showAppSnack(ctx, 'Copied CSV to clipboard');
            }
          },
          icon: const Icon(Icons.copy, size: 16),
          label: const Text('Copy CSV'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(ctx).pop(),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
          child: const Text('Close', style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}

Future<void> showServerConfigDialog(BuildContext context) async {
  final auth = context.read<AuthProvider>();
  final baseController = TextEditingController(text: auth.baseUrl);
  final marketController = TextEditingController(text: auth.marketplaceUrl);
  HealthCheckResult? checkResult;
  bool testing = false;

  await showDialog(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setState) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.dns_outlined, color: AppColors.violetLight),
            SizedBox(width: 10),
            Text('Backend Connectivity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        content: SizedBox(
          width: 440,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Connects directly to the existing Express Admin API server without modifying backend or web frontend.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),
              const Text('Backend Server URL',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: baseController,
                decoration: const InputDecoration(
                  hintText: 'http://10.0.2.2:5000 or http://localhost:5000',
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  ActionChip(
                    label: const Text('Localhost :5000', style: TextStyle(fontSize: 11)),
                    onPressed: () => baseController.text = 'http://localhost:5000',
                  ),
                  ActionChip(
                    label: const Text('Android Emu 10.0.2.2:5000', style: TextStyle(fontSize: 11)),
                    onPressed: () => baseController.text = 'http://10.0.2.2:5000',
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text('Marketplace URL (Live Site)',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              TextField(
                controller: marketController,
                decoration: const InputDecoration(hintText: 'http://localhost:5173'),
              ),
              if (checkResult != null) ...[
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (checkResult!.ok ? AppColors.emerald : AppColors.red)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: (checkResult!.ok ? AppColors.emerald : AppColors.red)
                          .withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        checkResult!.ok ? Icons.check_circle : Icons.warning_amber_rounded,
                        color: checkResult!.ok ? AppColors.emerald : AppColors.red,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          checkResult!.message,
                          style: TextStyle(
                            fontSize: 12,
                            color: checkResult!.ok ? AppColors.emerald : AppColors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: testing
                ? null
                : () async {
                    setState(() => testing = true);
                    final res = await ApiConfig.checkHealth(baseController.text);
                    setState(() {
                      checkResult = res;
                      testing = false;
                    });
                  },
            child: testing
                ? const SizedBox(
                    width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))
                : const Text('Test /health'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              await auth.updateServerUrls(
                baseUrl: baseController.text,
                marketplaceUrl: marketController.text,
              );
              if (ctx.mounted) {
                Navigator.of(ctx).pop();
                showAppSnack(ctx, 'Server URL updated to ${auth.baseUrl}');
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
            child: const Text('Save', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    ),
  );
}
