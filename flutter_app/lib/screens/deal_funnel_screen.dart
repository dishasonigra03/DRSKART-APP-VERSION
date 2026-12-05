import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/admin_models.dart';
import '../providers/auth_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DealFunnelScreen extends StatefulWidget {
  const DealFunnelScreen({super.key});

  @override
  State<DealFunnelScreen> createState() => _DealFunnelScreenState();
}

class _DealFunnelScreenState extends State<DealFunnelScreen> {
  int _period = 30;
  DealFunnelStats? _deals;
  AnalyticsFunnel? _analyticsFunnel;
  List<TrendingEquipmentItem> _trending = [];
  DemandReportsData? _demand;
  GeographicAnalyticsData? _geo;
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
      final results = await Future.wait([
        api.getDealFunnelStats(_period),
        api.getAnalyticsFunnel(),
        api.getTrendingEquipment(),
        api.getDemandReports(),
        api.getGeographicAnalytics(),
      ]);
      if (mounted) {
        setState(() {
          _deals = results[0] as DealFunnelStats;
          _analyticsFunnel = results[1] as AnalyticsFunnel;
          _trending = results[2] as List<TrendingEquipmentItem>;
          _demand = results[3] as DemandReportsData;
          _geo = results[4] as GeographicAnalyticsData;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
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
                    Text('Inquiry -> Deal Funnel',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 2),
                    Text(
                      'Conversion & marketplace analytics',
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
            selected: '$_period',
            options: const [
              (value: '7', label: '7 days'),
              (value: '30', label: '30 days'),
              (value: '90', label: '90 days'),
            ],
            onSelected: (v) {
              setState(() => _period = int.parse(v));
              _load();
            },
          ),
          const SizedBox(height: 16),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_error != null)
            ErrorStateCard(message: _error!, onRetry: _load)
          else ...[
            if (_deals != null) ...[
              GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 700 ? 4 : 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
                children: [
                  _FunnelKpiCard(
                    label: 'Total Inquiries',
                    value: '${_deals!.totalInquiries}',
                    sub: 'Last $_period days (${_deals!.pending} pending)',
                    color: AppColors.violetLight,
                  ),
                  _FunnelKpiCard(
                    label: 'In Conversation',
                    value: '${_deals!.inProgress}',
                    sub: 'Active chat negotiations',
                    color: AppColors.blue,
                  ),
                  _FunnelKpiCard(
                    label: 'Deals Locked',
                    value: '${_deals!.dealLocked}',
                    sub: 'Confirmed deals',
                    color: AppColors.amber,
                  ),
                  _FunnelKpiCard(
                    label: 'Conversion Rate',
                    value: '${_deals!.conversionRate.toStringAsFixed(1)}%',
                    sub: '${_deals!.closed} closed inquiries',
                    color: AppColors.emerald,
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
            if (_analyticsFunnel != null) ...[
              const Text('Platform Funnel Stages',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _StageBar(
                          label: 'Searches',
                          count: _analyticsFunnel!.search,
                          max: _analyticsFunnel!.search,
                          color: AppColors.violetLight),
                      _StageBar(
                          label: 'Equipment Views',
                          count: _analyticsFunnel!.view,
                          max: _analyticsFunnel!.search,
                          color: AppColors.blue),
                      _StageBar(
                          label: 'Inquiries',
                          count: _analyticsFunnel!.inquiry,
                          max: _analyticsFunnel!.search,
                          color: AppColors.amber),
                      _StageBar(
                          label: 'Deals',
                          count: _analyticsFunnel!.deal,
                          max: _analyticsFunnel!.search,
                          color: AppColors.emerald),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
            const Text('Trending Equipment',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            if (_trending.isEmpty)
              const EmptyStateCard(
                icon: Icons.trending_up,
                title: 'No trending equipment data yet',
              )
            else
              Card(
                child: Column(
                  children: _trending.map((eq) {
                    return ListTile(
                      title: Text(eq.title,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text(
                        '${eq.category ?? 'Equipment'} · ${formatInr(eq.price)}',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${eq.inquiryCount} inquiries',
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12)),
                          Text('${eq.viewCount} views · ${eq.saveCount} saves',
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.textMuted)),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            const SizedBox(height: 20),
            if (_demand != null && _demand!.mostSearched.isNotEmpty) ...[
              const Text('Top Search Queries',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _demand!.mostSearched.map((item) {
                      return Chip(
                        label: Text(
                          '${item['search_query']} (${item['search_count']})',
                          style: const TextStyle(fontSize: 12),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
            if (_geo != null &&
                (_geo!.demandByCity.isNotEmpty || _geo!.demandByState.isNotEmpty)) ...[
              const Text('Geographic Demand',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Card(
                child: Column(
                  children: _geo!.demandByCity.take(10).map((c) {
                    return ListTile(
                      leading: const Icon(Icons.location_on_outlined,
                          color: AppColors.cyan),
                      title: Text(c['city']?.toString() ?? 'Unknown'),
                      trailing: StatusPill(
                        label: '${c['demand_count']} events',
                        color: AppColors.cyan,
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}

class _FunnelKpiCard extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final Color color;

  const _FunnelKpiCard({
    required this.label,
    required this.value,
    required this.sub,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(value,
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.w900, color: color)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.bold, color: color)),
              Text(sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _StageBar extends StatelessWidget {
  final String label;
  final int count;
  final int max;
  final Color color;

  const _StageBar({
    required this.label,
    required this.count,
    required this.max,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final denom = max > 0 ? max : (count > 0 ? count : 1);
    final pct = (count / denom).clamp(0.0, 1.0);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 13)),
              Text('$count',
                  style: TextStyle(fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: AppColors.bg950,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ],
      ),
    );
  }
}
