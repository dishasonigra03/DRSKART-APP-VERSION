import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HeroBannersScreen extends StatefulWidget {
  const HeroBannersScreen({super.key});

  @override
  State<HeroBannersScreen> createState() => _HeroBannersScreenState();
}

class _HeroBannersScreenState extends State<HeroBannersScreen> {
  List<HeroBanner> _banners = [];
  bool _carouselEnabled = true;
  bool _loading = true;
  bool _updatingFlag = false;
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
      final results = await Future.wait([api.getBanners(), api.getFeatureFlags()]);
      final banners = results[0] as List<HeroBanner>;
      final flags = results[1] as Map<String, bool>;
      if (mounted) {
        setState(() {
          _banners = banners;
          _carouselEnabled = flags['enable_hero_carousel'] ?? true;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleCarouselFlag() async {
    setState(() => _updatingFlag = true);
    try {
      final next = !_carouselEnabled;
      await context
          .read<AuthProvider>()
          .api
          .updateFeatureFlag('enable_hero_carousel', next);
      setState(() => _carouselEnabled = next);
      if (mounted) {
        showAppSnack(
          context,
          'Hero Carousel is now ${next ? 'ENABLED' : 'DISABLED'} on landing page!',
        );
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _updatingFlag = false);
    }
  }

  Future<void> _toggleBannerActive(HeroBanner banner) async {
    try {
      await context
          .read<AuthProvider>()
          .api
          .toggleBannerActive(banner.id, !banner.isActive);
      await _load();
      if (mounted) {
        showAppSnack(
            context, 'Banner marked ${!banner.isActive ? 'Active' : 'Inactive'}');
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  Future<void> _moveOrder(int index, int delta) async {
    final target = index + delta;
    if (target < 0 || target >= _banners.length) return;
    final reordered = List<HeroBanner>.from(_banners);
    final item = reordered.removeAt(index);
    reordered.insert(target, item);
    setState(() => _banners = reordered);
    try {
      await context
          .read<AuthProvider>()
          .api
          .reorderBanners(reordered.map((b) => b.id).toList());
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  Future<void> _deleteBanner(HeroBanner banner) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Hero Banner',
      message: 'Are you sure you want to delete "${banner.title}"?',
      confirmLabel: 'Delete',
    );
    if (!ok || !mounted) return;
    try {
      await context.read<AuthProvider>().api.deleteBanner(banner.id);
      await _load();
      if (mounted) showAppSnack(context, 'Banner deleted successfully');
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  Future<void> _openEditor([HeroBanner? existing]) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => _BannerEditorDialog(
        existing: existing,
        suggestedOrder: _banners.length + 1,
      ),
    );
    if (saved == true) {
      await _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final api = context.read<AuthProvider>().api;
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
                    Text(
                      'Landing Page Hero Carousel',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Manage sliding banners & carousel visibility',
                      style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: () => _openEditor(),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
                icon: const Icon(Icons.add, size: 18, color: Colors.white),
                label: const Text('Add Slide', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Feature flag card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (_carouselEnabled ? AppColors.emerald : AppColors.textMuted)
                          .withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.auto_awesome,
                      color: _carouselEnabled ? AppColors.emerald : AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hero Carousel Feature Flag',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _carouselEnabled
                              ? 'ACTIVE (Sliding Carousel)'
                              : 'DISABLED (Static Hero)',
                          style: TextStyle(
                            fontSize: 12,
                            color: _carouselEnabled
                                ? AppColors.emerald
                                : AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _updatingFlag
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Switch(
                          value: _carouselEnabled,
                          activeThumbColor: AppColors.emerald,
                          onChanged: (_) => _toggleCarouselFlag(),
                        ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            ErrorStateCard(message: _error!, onRetry: _load)
          else if (_banners.isEmpty)
            EmptyStateCard(
              icon: Icons.image_outlined,
              title: 'No custom banner slides yet',
              subtitle: 'Add a hero slide to showcase equipment on the homepage.',
              action: ElevatedButton.icon(
                onPressed: () => _openEditor(),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
                icon: const Icon(Icons.upload, color: Colors.white),
                label: const Text('Upload First Slide',
                    style: TextStyle(color: Colors.white)),
              ),
            )
          else
            ...List.generate(_banners.length, (index) {
              final b = _banners[index];
              final imgUrl = api.resolveMedia(b.imageUrl);
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Reorder
                          Column(
                            children: [
                              IconButton(
                                iconSize: 18,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                                onPressed: index == 0 ? null : () => _moveOrder(index, -1),
                                icon: const Icon(Icons.keyboard_arrow_up),
                              ),
                              Text('#${b.displayOrder}',
                                  style: const TextStyle(
                                      fontSize: 11, color: AppColors.textMuted)),
                              IconButton(
                                iconSize: 18,
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                                onPressed: index == _banners.length - 1
                                    ? null
                                    : () => _moveOrder(index, 1),
                                icon: const Icon(Icons.keyboard_arrow_down),
                              ),
                            ],
                          ),
                          const SizedBox(width: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              width: 96,
                              height: 68,
                              color: AppColors.bg950,
                              child: imgUrl.isEmpty
                                  ? const Icon(Icons.image, color: AppColors.textMuted)
                                  : Image.network(
                                      imgUrl,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) => const Icon(
                                          Icons.broken_image_outlined,
                                          color: AppColors.textMuted),
                                    ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  children: [
                                    StatusPill(
                                        label: b.badgeText, color: AppColors.violetLight),
                                    StatusPill.forStatus(
                                        b.isActive ? 'Active' : 'Inactive'),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  b.title,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold, fontSize: 15),
                                ),
                                if (b.subtitle.isNotEmpty)
                                  Text(
                                    b.subtitle,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontSize: 12, color: AppColors.textSecondary),
                                  ),
                                const SizedBox(height: 4),
                                Text(
                                  '${b.linkUrl} (${b.buttonText}) · ${b.viewsCount} views · ${b.clicksCount} clicks',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: AppColors.textMuted,
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () => _toggleBannerActive(b),
                            icon: Icon(
                              b.isActive ? Icons.visibility_off : Icons.visibility,
                              size: 16,
                            ),
                            label: Text(b.isActive ? 'Deactivate' : 'Activate'),
                          ),
                          TextButton.icon(
                            onPressed: () => _openEditor(b),
                            icon: const Icon(Icons.edit_outlined, size: 16),
                            label: const Text('Edit'),
                          ),
                          IconButton(
                            onPressed: () => _deleteBanner(b),
                            icon: const Icon(Icons.delete_outline, color: AppColors.red),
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

class _BannerEditorDialog extends StatefulWidget {
  final HeroBanner? existing;
  final int suggestedOrder;

  const _BannerEditorDialog({this.existing, required this.suggestedOrder});

  @override
  State<_BannerEditorDialog> createState() => _BannerEditorDialogState();
}

class _BannerEditorDialogState extends State<_BannerEditorDialog> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _subtitleCtrl;
  late final TextEditingController _badgeCtrl;
  late final TextEditingController _orderCtrl;
  late final TextEditingController _buttonCtrl;
  late final TextEditingController _linkCtrl;
  late final TextEditingController _imageUrlCtrl;
  late bool _isActive;

  Uint8List? _pickedBytes;
  String? _pickedName;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _titleCtrl = TextEditingController(text: e?.title ?? '');
    _subtitleCtrl = TextEditingController(text: e?.subtitle ?? '');
    _badgeCtrl = TextEditingController(text: e?.badgeText ?? 'Featured Equipment');
    _orderCtrl =
        TextEditingController(text: '${e?.displayOrder ?? widget.suggestedOrder}');
    _buttonCtrl = TextEditingController(text: e?.buttonText ?? 'Explore Equipment');
    _linkCtrl = TextEditingController(text: e?.linkUrl ?? '/search');
    _imageUrlCtrl = TextEditingController(
      text: (e != null && e.imageUrl.startsWith('http')) ? e.imageUrl : '',
    );
    _isActive = e?.isActive ?? true;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _subtitleCtrl.dispose();
    _badgeCtrl.dispose();
    _orderCtrl.dispose();
    _buttonCtrl.dispose();
    _linkCtrl.dispose();
    _imageUrlCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery, imageQuality: 90);
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      _pickedBytes = bytes;
      _pickedName = file.name;
      _imageUrlCtrl.clear();
    });
  }

  Future<void> _save() async {
    if (_titleCtrl.text.trim().isEmpty) {
      showAppSnack(context, 'Slide title is required', isError: true);
      return;
    }
    if (_pickedBytes == null &&
        _imageUrlCtrl.text.trim().isEmpty &&
        widget.existing == null) {
      showAppSnack(context, 'Please upload an image or enter an image URL',
          isError: true);
      return;
    }

    setState(() => _saving = true);
    try {
      await context.read<AuthProvider>().api.saveBanner(
            id: widget.existing?.id,
            title: _titleCtrl.text,
            subtitle: _subtitleCtrl.text,
            badgeText: _badgeCtrl.text,
            linkUrl: _linkCtrl.text,
            buttonText: _buttonCtrl.text,
            displayOrder: int.tryParse(_orderCtrl.text) ?? 0,
            isActive: _isActive,
            imageUrl: _imageUrlCtrl.text,
            imageBytes: _pickedBytes,
            imageFileName: _pickedName,
          );
      if (mounted) {
        Navigator.of(context).pop(true);
        showAppSnack(
          context,
          widget.existing == null ? 'Banner created!' : 'Banner updated!',
        );
      }
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.existing == null ? 'Upload New Hero Banner' : 'Edit Carousel Slide',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'Slide Title *'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _subtitleCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Subtitle / Description'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _badgeCtrl,
                      decoration: const InputDecoration(labelText: 'Badge Text'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: 110,
                    child: TextField(
                      controller: _orderCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Order'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _buttonCtrl,
                      decoration: const InputDecoration(labelText: 'Button Text'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _linkCtrl,
                      decoration: const InputDecoration(labelText: 'Destination Path/URL'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _pickImage,
                icon: const Icon(Icons.upload_file),
                label: Text(_pickedName ?? 'Pick Image File from Device'),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _imageUrlCtrl,
                onChanged: (_) {
                  if (_pickedBytes != null) {
                    setState(() {
                      _pickedBytes = null;
                      _pickedName = null;
                    });
                  }
                },
                decoration: const InputDecoration(
                  labelText: 'Or Direct Image URL (https://...)',
                ),
              ),
              const SizedBox(height: 10),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Active on landing page', style: TextStyle(fontSize: 14)),
                value: _isActive,
                onChanged: (v) => setState(() => _isActive = v),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(false),
          child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
        ),
        ElevatedButton(
          onPressed: _saving ? null : _save,
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
              : Text(
                  widget.existing == null ? 'Save Slide' : 'Update Slide',
                  style: const TextStyle(color: Colors.white),
                ),
        ),
      ],
    );
  }
}
