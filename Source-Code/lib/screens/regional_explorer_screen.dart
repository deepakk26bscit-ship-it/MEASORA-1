import 'package:material_ui/material_ui.dart';

import '../models/indian_unit_system.dart';
import '../models/regional_showcase.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';
import 'unit_detail_screen.dart';

/// Regional explorer showcasing traditional measurements across Tamil Nadu and India.
class RegionalExplorerScreen extends StatefulWidget {
  const RegionalExplorerScreen({
    super.key,
    this.onLogMeasurement,
  });

  final VoidCallback? onLogMeasurement;

  @override
  State<RegionalExplorerScreen> createState() => _RegionalExplorerScreenState();
}

class _RegionalExplorerScreenState extends State<RegionalExplorerScreen> {
  String? _selectedRegionId;

  List<RegionalProfile> get _visibleProfiles {
    if (_selectedRegionId == null) return RegionalCatalog.profiles;
    return RegionalCatalog.profiles
        .where((p) => p.id == _selectedRegionId)
        .toList(growable: false);
  }

  void _openLibraryUnit(BuildContext context, String? unitName) {
    if (unitName == null) return;
    final match = IndianUnitLibrary.units
        .where((u) => u.name == unitName)
        .firstOrNull;
    if (match == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UnitDetailScreen(
          unit: match,
          onLogMeasurement: widget.onLogMeasurement,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final profiles = _visibleProfiles;

    return Scaffold(
      appBar: AppBar(title: const Text('Regional Explorer')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // Spotlight banner
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TAMIL NADU & INDIA',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Regional Measurement Heritage',
                  style: textTheme.titleLarge?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Discover how temple vessels, royal surveys, and local land units varied across Indian regions.',
                  style: textTheme.bodySmall?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Region filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All Regions'),
                    selected: _selectedRegionId == null,
                    onSelected: (_) =>
                        setState(() => _selectedRegionId = null),
                  ),
                ),
                ...RegionalCatalog.profiles.map(
                  (profile) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(profile.region),
                      selected: _selectedRegionId == profile.id,
                      onSelected: (_) =>
                          setState(() => _selectedRegionId = profile.id),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Regional cards
          ...profiles.map(
            (profile) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: SectionCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            gradient: profile.isFeatured
                                ? BrandIdentity.goldGradient
                                : BrandIdentity.heroGradient,
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: Icon(
                            profile.isFeatured
                                ? Icons.temple_hindu_outlined
                                : Icons.map_outlined,
                            color: profile.isFeatured
                                ? BrandIdentity.midnightIndigo
                                : BrandIdentity.champagneGold,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      profile.region,
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  if (profile.isFeatured)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: colors.secondary
                                            .withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        'SPOTLIGHT',
                                        style: textTheme.labelMedium?.copyWith(
                                          fontSize: 9.5,
                                          color: colors.secondary,
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              Text(
                                '${profile.subtitle} · ${profile.era}',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      profile.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'SIGNATURE UNITS',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        fontSize: 10.5,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...profile.signatureUnits.map(
                      (item) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: item.libraryUnitName != null
                              ? () => _openLibraryUnit(
                                    context,
                                    item.libraryUnitName,
                                  )
                              : null,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: colors.secondary.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: colors.secondary.withValues(alpha: 0.22),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item.name,
                                        style: textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        item.usage,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: colors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  item.equivalent,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: colors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                if (item.libraryUnitName != null) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    Icons.chevron_right_rounded,
                                    size: 18,
                                    color: colors.onSurfaceVariant,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      profile.culturalNote,
                      style: textTheme.bodySmall?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: colors.onSurfaceVariant,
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
