import 'package:material_ui/material_ui.dart';

import '../widgets/section_card.dart';

/// Practical reference guides and precision measurement tips.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  static const List<_GuideItem> _guides = [
    _GuideItem(
      icon: Icons.straighten,
      title: 'Metric vs. Imperial conversions',
      body: '1 meter equals 3.2808 feet. 1 liter equals 0.2642 US gallons. 1 kilogram equals 2.2046 pounds.',
    ),
    _GuideItem(
      icon: Icons.precision_manufacturing_outlined,
      title: 'Eliminating parallax errors',
      body: 'Read tape marks or scales straight-on at eye level and repeat critical measurements twice before saving.',
    ),
    _GuideItem(
      icon: Icons.crop_square_outlined,
      title: 'Estimating room & surface area',
      body: 'Break irregular shapes into simple rectangles, multiply length by width for each, and add the totals together.',
    ),
    _GuideItem(
      icon: Icons.note_alt_outlined,
      title: 'Recording useful notes',
      body: 'Tag each entry with reference edges, temperature, or surface condition so comparisons remain reliable later.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Learn')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        itemCount: _guides.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final guide = _guides[index];
          return SectionCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.secondary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(guide.icon, color: colors.secondary, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        guide.title,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        guide.body,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GuideItem {
  const _GuideItem({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;
}
