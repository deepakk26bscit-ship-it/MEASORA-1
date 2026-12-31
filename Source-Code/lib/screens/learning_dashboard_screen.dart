import 'package:material_ui/material_ui.dart';

import '../models/indian_unit_system.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../widgets/metric_tile.dart';
import '../widgets/progress_charts.dart';
import '../widgets/section_card.dart';

/// Personal learning dashboard displaying progress charts and unlocked achievements.
class LearningDashboardScreen extends StatelessWidget {
  const LearningDashboardScreen({
    super.key,
    required this.controller,
  });

  final MeasoraController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Learning Dashboard')),
      body: ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final bookmarks = controller.bookmarks;
          final collections = controller.collections;
          final records = controller.records;
          final savedCategories = controller.savedCategories;

          final hasTamilUnit = bookmarks.any(
            (id) => const ['Ground', 'Cent', 'Padi / Nali', 'Kalam', 'Marakkal']
                .contains(id),
          );

          final achievements = [
            (
              icon: Icons.rocket_launch_outlined,
              title: 'First Step',
              subtitle: 'Completed the MEASORA onboarding tour',
              unlocked: controller.hasCompletedOnboarding,
            ),
            (
              icon: Icons.bookmark_rounded,
              title: 'Curator',
              subtitle: 'Bookmarked 2 or more traditional units',
              unlocked: bookmarks.length >= 2,
            ),
            (
              icon: Icons.folder_special_rounded,
              title: 'Collector',
              subtitle: 'Organized discoveries into a collection',
              unlocked: collections.isNotEmpty,
            ),
            (
              icon: Icons.temple_hindu_outlined,
              title: 'Tamil Heritage Fan',
              subtitle: 'Saved a classic Tamil Nadu unit',
              unlocked: hasTamilUnit,
            ),
            (
              icon: Icons.straighten_rounded,
              title: 'Active Measurer',
              subtitle: 'Logged at least 1 saved measurement',
              unlocked: records.isNotEmpty,
            ),
            (
              icon: Icons.explore_rounded,
              title: 'Explorer Pro',
              subtitle: 'Pinned 3 or more saved categories',
              unlocked: savedCategories.length >= 3,
            ),
          ];

          final unlockedCount =
              achievements.where((item) => item.unlocked).length;
          final overallProgress = unlockedCount / achievements.length;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              // Hero progress ring banner
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: BrandIdentity.heroGradient,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: BrandIdentity.burnishedGold.withValues(alpha: 0.5),
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    OverallProgressRing(
                      progress: overallProgress,
                      label: 'Mastery',
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'YOUR JOURNEY',
                            style: textTheme.labelMedium?.copyWith(
                              color: BrandIdentity.champagneGold,
                              letterSpacing: 1.4,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '$unlockedCount of ${achievements.length} Badges',
                            style: textTheme.titleLarge?.copyWith(
                              color: BrandIdentity.warmCream,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Keep exploring Indian units, logging measurements, and taking quizzes to unlock every milestone.',
                            style: textTheme.bodySmall?.copyWith(
                              color: BrandIdentity.softCream
                                  .withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Quick Stats Grid
              Row(
                children: [
                  Expanded(
                    child: MetricTile(
                      icon: Icons.bookmark_rounded,
                      label: 'Bookmarked units',
                      value: '${bookmarks.length}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MetricTile(
                      icon: Icons.folder_special_outlined,
                      label: 'Collections',
                      value: '${collections.length}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: MetricTile(
                      icon: Icons.straighten_rounded,
                      label: 'Saved records',
                      value: '${records.length}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: MetricTile(
                      icon: Icons.label_important_outline,
                      label: 'Pinned categories',
                      value: '${savedCategories.length}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Category Mastery Progress Bars
              SectionCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'EXPLORATION PROGRESS',
                      style: textTheme.labelMedium?.copyWith(
                        color: colors.secondary,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Mastery by Discipline',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ...IndianUnitCategory.values.map((category) {
                      final totalInCat = IndianUnitLibrary.units
                          .where((u) => u.category == category)
                          .length;
                      final bookmarkedInCat = IndianUnitLibrary.units
                          .where(
                            (u) =>
                                u.category == category &&
                                bookmarks.contains(u.name),
                          )
                          .length;
                      final pinnedBoost =
                          savedCategories.contains(category.label) ? 0.25 : 0.0;
                      final ratio = ((bookmarkedInCat /
                                  (totalInCat == 0 ? 1 : totalInCat)) +
                              pinnedBoost)
                          .clamp(0.0, 1.0);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: CategoryProgressBar(
                          label: category.label,
                          valueText: '$bookmarkedInCat/$totalInCat saved',
                          progress: ratio,
                        ),
                      );
                    }),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Achievements Section
              Text(
                'Achievements',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              ...achievements.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: AchievementBadgeCard(
                    icon: item.icon,
                    title: item.title,
                    subtitle: item.subtitle,
                    unlocked: item.unlocked,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
