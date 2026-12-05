import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ListingsCategoriesScreen extends StatefulWidget {
  const ListingsCategoriesScreen({super.key});

  @override
  State<ListingsCategoriesScreen> createState() =>
      _ListingsCategoriesScreenState();
}

class _ListingsCategoriesScreenState extends State<ListingsCategoriesScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  List<EquipmentListing> _listings = [];
  List<EquipmentCategory> _categories = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = context.read<AuthProvider>().api;
      final res = await Future.wait([api.getListings(), api.getCategories()]);
      if (mounted) {
        setState(() {
          _listings = res[0] as List<EquipmentListing>;
          _categories = res[1] as List<EquipmentCategory>;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateListingStatus(String id, String status) async {
    try {
      await context.read<AuthProvider>().api.updateListingStatus(id, status);
      if (mounted) showAppSnack(context, 'Listing status updated to $status');
      await _load();
    } catch (e) {
      if (mounted) showAppSnack(context, e.toString(), isError: true);
    }
  }

  Future<void> _openCategoryDialog([EquipmentCategory? existing]) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    bool isActive = existing?.isActive ?? true;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: Text(existing == null ? 'New Category' : 'Edit Category'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Category Name *'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Description'),
              ),
              if (existing != null) ...[
                const SizedBox(height: 8),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: isActive,
                  onChanged: (v) => setState(() => isActive = v),
                ),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (nameCtrl.text.trim().isEmpty) return;
                try {
                  final api = context.read<AuthProvider>().api;
                  if (existing == null) {
                    await api.createCategory(nameCtrl.text, descCtrl.text);
                  } else {
                    await api.updateCategory(
                      id: existing.id,
                      name: nameCtrl.text,
                      description: descCtrl.text,
                      isActive: isActive,
                    );
                  }
                  if (ctx.mounted) Navigator.of(ctx).pop(true);
                } catch (e) {
                  if (ctx.mounted) showAppSnack(ctx, e.toString(), isError: true);
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.violet),
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
    nameCtrl.dispose();
    descCtrl.dispose();
    if (saved == true) await _load();
  }

  Future<void> _deleteCategory(EquipmentCategory cat) async {
    final ok = await showConfirmDialog(
      context,
      title: 'Delete Category',
      message: 'Delete "${cat.name}"?',
      confirmLabel: 'Delete',
    );
    if (!ok || !mounted) return;
    try {
      await context.read<AuthProvider>().api.deleteCategory(cat.id);
      if (mounted) showAppSnack(context, 'Category deleted');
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
                child: Text(
                  'Listings & Categories',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              IconButton(onPressed: _load, icon: const Icon(Icons.refresh)),
            ],
          ),
        ),
        TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: 'Listings (${_listings.length})'),
            Tab(text: 'Categories (${_categories.length})'),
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
                      controller: _tabController,
                      children: [
                        // Listings
                        _listings.isEmpty
                            ? const Padding(
                                padding: EdgeInsets.all(16),
                                child: EmptyStateCard(
                                  icon: Icons.inventory_2_outlined,
                                  title: 'No equipment listings found',
                                ),
                              )
                            : RefreshIndicator(
                                onRefresh: _load,
                                child: ListView.builder(
                                  padding: const EdgeInsets.all(16),
                                  itemCount: _listings.length,
                                  itemBuilder: (ctx, i) {
                                    final item = _listings[i];
                                    return Card(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        title: Text(item.title,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.bold)),
                                        subtitle: Text(
                                          '${item.category ?? 'Uncategorized'} · ${formatInr(item.price)}'
                                          '${item.city != null ? ' · ${item.city}' : ''}',
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: AppColors.textSecondary),
                                        ),
                                        trailing: DropdownButton<String>(
                                          value: ['Active', 'Sold', 'Archived', 'Pending']
                                                  .contains(item.status)
                                              ? item.status
                                              : 'Active',
                                          underline: const SizedBox(),
                                          items: const [
                                            DropdownMenuItem(
                                                value: 'Active', child: Text('Active')),
                                            DropdownMenuItem(
                                                value: 'Pending', child: Text('Pending')),
                                            DropdownMenuItem(
                                                value: 'Sold', child: Text('Sold')),
                                            DropdownMenuItem(
                                                value: 'Archived',
                                                child: Text('Archived')),
                                          ],
                                          onChanged: (v) {
                                            if (v != null && v != item.status) {
                                              _updateListingStatus(item.id, v);
                                            }
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                        // Categories
                        RefreshIndicator(
                          onRefresh: _load,
                          child: ListView(
                            padding: const EdgeInsets.all(16),
                            children: [
                              Align(
                                alignment: Alignment.centerRight,
                                child: ElevatedButton.icon(
                                  onPressed: () => _openCategoryDialog(),
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.violet),
                                  icon: const Icon(Icons.add,
                                      size: 18, color: Colors.white),
                                  label: const Text('Add Category',
                                      style: TextStyle(color: Colors.white)),
                                ),
                              ),
                              const SizedBox(height: 12),
                              if (_categories.isEmpty)
                                const EmptyStateCard(
                                  icon: Icons.category_outlined,
                                  title: 'No categories defined',
                                )
                              else
                                ..._categories.map((cat) => Card(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      child: ListTile(
                                        title: Row(
                                          children: [
                                            Text(cat.name,
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.bold)),
                                            const SizedBox(width: 8),
                                            StatusPill.forStatus(cat.isActive
                                                ? 'Active'
                                                : 'Inactive'),
                                          ],
                                        ),
                                        subtitle: cat.description != null &&
                                                cat.description!.isNotEmpty
                                            ? Text(cat.description!,
                                                style: const TextStyle(
                                                    fontSize: 12,
                                                    color: AppColors.textSecondary))
                                            : null,
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              icon: const Icon(Icons.edit_outlined),
                                              onPressed: () =>
                                                  _openCategoryDialog(cat),
                                            ),
                                            IconButton(
                                              icon: const Icon(Icons.delete_outline,
                                                  color: AppColors.red),
                                              onPressed: () => _deleteCategory(cat),
                                            ),
                                          ],
                                        ),
                                      ),
                                    )),
                            ],
                          ),
                        ),
                      ],
                    ),
        ),
      ],
    );
  }
}
