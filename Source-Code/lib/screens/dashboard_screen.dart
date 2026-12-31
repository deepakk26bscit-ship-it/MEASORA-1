import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../core/l10n/app_strings.dart';
import '../models/discovery_item.dart';
import '../models/measurement_record.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/measora_logo.dart';
import '../widgets/metric_tile.dart';
import '../widgets/section_card.dart';
import 'daily_discoveries_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
    required this.onStartMeasure,
    required this.onOpenSaved,
    this.onOpenSearch,
    this.onOpenSettings,
  });

  final MeasoraController controller;
  final VoidCallback onStartMeasure;
  final VoidCallback onOpenSaved;
  final VoidCallback? onOpenSearch;
  final VoidCallback? onOpenSettings;

  void _showDiscoverySheet(BuildContext context, DailyDiscovery item) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 4, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: BrandIdentity.heroGradient,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    item.icon,
                    color: BrandIdentity.champagneGold,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.category.toUpperCase(),
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      item.title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              item.value,
              style: textTheme.displaySmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.detail,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Got it'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final records = controller.records;
    final isMetric = controller.unitSystem == UnitSystem.metric;
    final s = AppStrings.of(controller.languageCode);
    const featured = DiscoveryCatalog.featured;
    const discoveries = DiscoveryCatalog.dailyDiscoveries;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          // Branded header
          Row(
            children: [
              const MeasoraLogo(size: 46),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    Text(
                      s.appTagline,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (onOpenSearch != null)
                IconButton(
                  tooltip: 'Global Search',
                  onPressed: onOpenSearch,
                  icon: const Icon(Icons.search_rounded),
                ),
              if (onOpenSettings != null)
                IconButton(
                  tooltip: 'Settings',
                  onPressed: onOpenSettings,
                  icon: const Icon(Icons.settings_outlined),
                ),
            ],
          ),
          const SizedBox(height: 20),

          // Featured Measurement Spotlight Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.5),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: BrandIdentity.deepIndigo.withValues(alpha: 0.24),
                  blurRadius: 22,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: BrandIdentity.burnishedGold.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: BrandIdentity.champagneGold.withValues(alpha: 0.45),
                    ),
                  ),
                  child: Text(
                    s.featuredMeasurement,
                    style: textTheme.labelMedium?.copyWith(
                      color: BrandIdentity.champagneGold,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            featured.title,
                            style: textTheme.titleLarge?.copyWith(
                              color: BrandIdentity.warmCream,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            featured.subtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: BrandIdentity.softCream
                                  .withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isMetric ? featured.metricValue : featured.imperialValue,
                      style: textTheme.headlineMedium?.copyWith(
                        color: BrandIdentity.champagneGold,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onStartMeasure,
                  style: FilledButton.styleFrom(
                    backgroundColor: BrandIdentity.burnishedGold,
                    foregroundColor: BrandIdentity.midnightIndigo,
                  ),
                  icon: const Icon(Icons.straighten, size: 18),
                  label: Text(s.newMeasurement),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Quick Metrics Row
          Row(
            children: [
              Expanded(
                child: MetricTile(
                  icon: Icons.inventory_2_outlined,
                  label: 'Saved records',
                  value: '${records.length}',
                  onTap: onOpenSaved,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MetricTile(
                  icon: Icons.public_outlined,
                  label: 'Unit system',
                  value: controller.unitSystem.label,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Daily Discoveries Section
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                s.dailyDiscoveries,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const DailyDiscoveriesScreen(),
                  ),
                ),
                child: Text(s.seeAll),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 164,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: discoveries.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final item = discoveries[index];
                return SizedBox(
                  width: 196,
                  child: SectionCard(
                    padding: const EdgeInsets.all(16),
                    onTap: () => _showDiscoverySheet(context, item),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: colors.secondary.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                item.icon,
                                size: 18,
                                color: colors.secondary,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              item.category.toUpperCase(),
                              style: textTheme.labelMedium?.copyWith(
                                fontSize: 10,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          item.value,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 22),

          // Recent Activity
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent activity',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (records.isNotEmpty)
                TextButton(
                  onPressed: onOpenSaved,
                  child: const Text('View all'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (records.isEmpty)
            SectionCard(
              onTap: onStartMeasure,
              child: Row(
                children: [
                  Icon(Icons.add_chart, color: colors.secondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No measurements saved yet. Tap to record your first entry.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            ...records.take(3).map(
                  (record) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SectionCard(
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: colors.primaryContainer,
                            foregroundColor: colors.onPrimaryContainer,
                            child: const Icon(Icons.straighten, size: 20),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  record.title,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  '${record.category} • ${Formatters.shortDate(record.createdAt)}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${Formatters.number(record.primaryValue)} ${record.primaryUnit}',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: colors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
