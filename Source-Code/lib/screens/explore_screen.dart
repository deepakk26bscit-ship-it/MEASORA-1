import 'package:material_ui/material_ui.dart';

import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';

/// Browse measurement categories, tools, and quick-start presets.
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({
    super.key,
    required this.controller,
    required this.onStartMeasure,
  });

  final MeasoraController controller;
  final VoidCallback onStartMeasure;

  static const List<_ExploreCategory> _categories = [
    _ExploreCategory(
      icon: Icons.straighten,
      title: 'Length & Distance',
      subtitle: 'Meters, feet, inches, centimeters',
      tag: 'Core',
    ),
    _ExploreCategory(
      icon: Icons.crop_square_outlined,
      title: 'Area & Floor Plans',
      subtitle: 'Square meters, square feet, acres',
      tag: 'Popular',
    ),
    _ExploreCategory(
      icon: Icons.local_drink_outlined,
      title: 'Volume & Capacity',
      subtitle: 'Liters, gallons, cubic meters',
      tag: 'Liquid',
    ),
    _ExploreCategory(
      icon: Icons.scale_outlined,
      title: 'Weight & Mass',
      subtitle: 'Kilograms, pounds, grams, ounces',
      tag: 'Utility',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Explore')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Text(
            'Measurement categories',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Choose a domain to launch a calibrated measurement entry.',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          ..._categories.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                onTap: onStartMeasure,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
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
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: colors.secondary.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.tag,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.secondary,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FilledButton.icon(
            onPressed: onStartMeasure,
            icon: const Icon(Icons.add),
            label: const Text('Start new measurement'),
          ),
        ],
      ),
    );
  }
}

class _ExploreCategory {
  const _ExploreCategory({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.tag,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String tag;
}
