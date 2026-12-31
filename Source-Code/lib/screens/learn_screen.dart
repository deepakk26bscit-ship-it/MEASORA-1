import 'package:material_ui/material_ui.dart';

import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../widgets/section_card.dart';
import '../widgets/visual_diagrams.dart';
import 'cultural_stories_screen.dart';
import 'instrument_lab_screen.dart';
import 'learning_dashboard_screen.dart';
import 'quiz_screen.dart';

/// Interactive visual learning hub with animated infographics, diagrams,
/// and practical measurement guides.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key, this.controller});

  final MeasoraController? controller;

  static const List<_GuideItem> _guides = [
    _GuideItem(
      icon: Icons.straighten,
      title: 'Metric vs. Imperial conversions',
      body:
          '1 meter equals 3.2808 feet. 1 liter equals 0.2642 US gallons. 1 kilogram equals 2.2046 pounds.',
    ),
    _GuideItem(
      icon: Icons.precision_manufacturing_outlined,
      title: 'Eliminating parallax errors',
      body:
          'Read tape marks or scales straight-on at eye level and repeat critical measurements twice before saving.',
    ),
    _GuideItem(
      icon: Icons.crop_square_outlined,
      title: 'Estimating room & surface area',
      body:
          'Break irregular shapes into simple rectangles, multiply length by width for each, and add the totals together.',
    ),
    _GuideItem(
      icon: Icons.note_alt_outlined,
      title: 'Recording useful notes',
      body:
          'Tag each entry with reference edges, temperature, or surface condition so comparisons remain reliable later.',
    ),
  ];

  void _openInstrumentLab(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const InstrumentLabScreen(),
      ),
    );
  }

  void _openQuiz(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const QuizScreen(),
      ),
    );
  }

  void _openStories(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const CulturalStoriesScreen(),
      ),
    );
  }

  void _openDashboard(BuildContext context) {
    final ctrl = controller;
    if (ctrl == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LearningDashboardScreen(controller: ctrl),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn'),
        actions: [
          if (controller != null)
            IconButton(
              tooltip: 'Learning Dashboard',
              onPressed: () => _openDashboard(context),
              icon: const Icon(Icons.insights_rounded),
            ),
          IconButton(
            tooltip: 'Cultural Stories',
            onPressed: () => _openStories(context),
            icon: const Icon(Icons.auto_stories_outlined),
          ),
          IconButton(
            tooltip: 'Knowledge Quiz',
            onPressed: () => _openQuiz(context),
            icon: const Icon(Icons.quiz_outlined),
          ),
          IconButton(
            tooltip: 'Instrument Lab',
            onPressed: () => _openInstrumentLab(context),
            icon: const Icon(Icons.science_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          // Intro banner
          Container(
            padding: const EdgeInsets.all(20),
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
                  'VISUAL LEARNING HUB',
                  style: textTheme.labelMedium?.copyWith(
                    color: BrandIdentity.champagneGold,
                    letterSpacing: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Explore animated diagrams & infographics',
                  style: textTheme.titleLarge?.copyWith(
                    color: BrandIdentity.warmCream,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Understand classical Indian scales, land area ratios, and solar timekeeping at a glance.',
                  style: textTheme.bodySmall?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          if (controller != null) ...[
            SectionCard(
              onTap: () => _openDashboard(context),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      gradient: BrandIdentity.heroGradient,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.insights_rounded,
                      color: BrandIdentity.champagneGold,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Learning Dashboard',
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Progress charts, mastery bars & badges',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],

          // Instrument Lab entry card
          SectionCard(
            onTap: () => _openInstrumentLab(context),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: BrandIdentity.goldGradient,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.science_outlined,
                    color: BrandIdentity.midnightIndigo,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Historical Instrument Lab',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Try water clock, caliper & Tulā balance simulations',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Knowledge Quiz entry card
          SectionCard(
            onTap: () => _openQuiz(context),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: BrandIdentity.heroGradient,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.quiz_outlined,
                    color: BrandIdentity.champagneGold,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Knowledge Quiz',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        '3 levels with scores & instant feedback',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Cultural Stories entry card
          SectionCard(
            onTap: () => _openStories(context),
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: BrandIdentity.goldGradient,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.auto_stories_outlined,
                    color: BrandIdentity.midnightIndigo,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cultural Stories',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Illustrated reads on heritage practices',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right_rounded),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Infographic 1: Scale Ladder
          SectionCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'SCALE PROGRESSION',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.secondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'From Angula to Yojana',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                const BodyScaleDiagram(),
                const SizedBox(height: 8),
                Text(
                  'Classical Indian length units scale cleanly from human proportion (finger-width) to regional travel distances.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Infographic 2: Land Area Comparison
          SectionCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AREA INFOGRAPHIC',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.secondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Comparing Traditional Land Units',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                const LandAreaDiagram(),
                const SizedBox(height: 6),
                Text(
                  '100 Cents = 1 Acre · 40 Gunthas = 1 Acre · 1 Ground = 2,400 sq ft.',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Infographic 3: Solar Day Wheel
          SectionCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TIMEKEEPING DIAGRAM',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.secondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The 24-Hour Prahara & Ghati Wheel',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                const Center(child: DayWheelDiagram()),
                const SizedBox(height: 8),
                Text(
                  'Gold segments represent 4 daytime praharas (~12h); purple & indigo represent 4 nighttime watches.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Quick reference guides',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ..._guides.map(
            (guide) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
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
              ),
            ),
          ),
        ],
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
