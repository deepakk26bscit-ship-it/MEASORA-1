import 'package:material_ui/material_ui.dart';

import '../models/indian_unit_system.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';

/// Dedicated educational detail page explaining a traditional Indian unit's
/// origin, uses, history, and real-world examples.
class UnitDetailScreen extends StatelessWidget {
  const UnitDetailScreen({
    super.key,
    required this.unit,
    this.onLogMeasurement,
  });

  final IndianUnit unit;
  final VoidCallback? onLogMeasurement;

  IconData _iconFor(IndianUnitCategory category) {
    return switch (category) {
      IndianUnitCategory.length => Icons.straighten,
      IndianUnitCategory.area => Icons.crop_square_outlined,
      IndianUnitCategory.volume => Icons.local_drink_outlined,
      IndianUnitCategory.weight => Icons.scale_outlined,
      IndianUnitCategory.time => Icons.schedule_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text(unit.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // Hero header card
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
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: BrandIdentity.burnishedGold
                            .withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: BrandIdentity.champagneGold
                              .withValues(alpha: 0.45),
                        ),
                      ),
                      child: Icon(
                        _iconFor(unit.category),
                        color: BrandIdentity.champagneGold,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: BrandIdentity.warmCream.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        unit.category.label.toUpperCase(),
                        style: textTheme.labelMedium?.copyWith(
                          color: BrandIdentity.champagneGold,
                          letterSpacing: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  unit.name,
                  style: textTheme.displaySmall?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  unit.localName,
                  style: textTheme.titleSmall?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.82),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'MODERN EQUIVALENT',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold.withValues(alpha: 0.85),
                    fontSize: 10.5,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  unit.equivalent,
                  style: textTheme.headlineSmall?.copyWith(
                    color: BrandIdentity.champagneGold,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Region: ${unit.region}',
                  style: textTheme.bodySmall?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Origin & Etymology
          _DetailSection(
            icon: Icons.auto_stories_outlined,
            title: 'Origin & Etymology',
            child: Text(
              unit.origin,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Uses
          _DetailSection(
            icon: Icons.handyman_outlined,
            title: 'Traditional & Modern Uses',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: unit.uses
                  .map(
                    (use) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: colors.secondary,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              use,
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          const SizedBox(height: 14),

          // History
          _DetailSection(
            icon: Icons.history_edu_outlined,
            title: 'History & Context',
            child: Text(
              unit.history,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 1.55,
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Examples
          _DetailSection(
            icon: Icons.lightbulb_outline_rounded,
            title: 'Examples & Conversions',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: unit.examples
                  .map(
                    (example) => Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: colors.secondary.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: colors.secondary.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Text(
                        example,
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
          if (onLogMeasurement != null) ...[
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
                onLogMeasurement!();
              },
              icon: const Icon(Icons.straighten, size: 18),
              label: const Text('Log a measurement'),
            ),
          ],
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return SectionCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: colors.secondary, size: 20),
              const SizedBox(width: 8),
              Text(
                title,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
