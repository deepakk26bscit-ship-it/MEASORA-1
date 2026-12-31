import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/measora_logo.dart';
import '../widgets/metric_tile.dart';
import '../widgets/section_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.controller,
    required this.onStartMeasure,
    required this.onOpenSaved,
    this.onOpenSettings,
  });

  final MeasoraController controller;
  final VoidCallback onStartMeasure;
  final VoidCallback onOpenSaved;
  final VoidCallback? onOpenSettings;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final records = controller.records;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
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
                      BrandIdentity.tagline,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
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
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.45),
                width: 1.1,
              ),
              boxShadow: [
                BoxShadow(
                  color: BrandIdentity.deepIndigo.withValues(alpha: 0.22),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PRECISION WORKSPACE',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Capture and organize measurements offline',
                  style: textTheme.titleLarge?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: onStartMeasure,
                  style: FilledButton.styleFrom(
                    backgroundColor: BrandIdentity.burnishedGold,
                    foregroundColor: BrandIdentity.midnightIndigo,
                  ),
                  icon: const Icon(Icons.straighten),
                  label: const Text('New measurement'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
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
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Recent activity',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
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
                  Icon(Icons.add_chart, color: colors.primary),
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
