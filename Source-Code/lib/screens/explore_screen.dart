import 'package:material_ui/material_ui.dart';

import '../models/indian_unit_system.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_card.dart';
import 'regional_explorer_screen.dart';
import 'unit_detail_screen.dart';

/// Organized, searchable library of traditional Indian measurement systems.
class ExploreScreen extends StatefulWidget {
  const ExploreScreen({
    super.key,
    required this.controller,
    required this.onStartMeasure,
  });

  final MeasoraController controller;
  final VoidCallback onStartMeasure;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  IndianUnitCategory? _selectedCategory;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<IndianUnit> get _filteredUnits {
    final query = _searchController.text.trim().toLowerCase();
    return IndianUnitLibrary.units.where((unit) {
      final matchesCategory =
          _selectedCategory == null || unit.category == _selectedCategory;
      final matchesQuery = query.isEmpty ||
          unit.name.toLowerCase().contains(query) ||
          unit.localName.toLowerCase().contains(query) ||
          unit.region.toLowerCase().contains(query) ||
          unit.summary.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList(growable: false);
  }

  IconData _iconFor(IndianUnitCategory category) {
    return switch (category) {
      IndianUnitCategory.length => Icons.straighten,
      IndianUnitCategory.area => Icons.crop_square_outlined,
      IndianUnitCategory.volume => Icons.local_drink_outlined,
      IndianUnitCategory.weight => Icons.scale_outlined,
      IndianUnitCategory.time => Icons.schedule_outlined,
    };
  }

  void _openUnitDetail(BuildContext context, IndianUnit unit) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UnitDetailScreen(
          unit: unit,
          controller: widget.controller,
          onLogMeasurement: widget.onStartMeasure,
        ),
      ),
    );
  }

  void _openRegionalExplorer(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RegionalExplorerScreen(
          onLogMeasurement: widget.onStartMeasure,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final units = _filteredUnits;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore'),
        actions: [
          IconButton(
            tooltip: 'Regional Explorer',
            onPressed: () => _openRegionalExplorer(context),
            icon: const Icon(Icons.map_outlined),
          ),
          IconButton(
            tooltip: 'New measurement',
            onPressed: widget.onStartMeasure,
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        children: [
          // Regional Explorer quick banner
          SectionCard(
            onTap: () => _openRegionalExplorer(context),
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
                    Icons.temple_hindu_outlined,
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
                        'Regional Explorer',
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        'Tamil Nadu & pan-India heritage units',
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
          Text(
            'Indian Measurement Library',
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tap any of the ${IndianUnitLibrary.units.length} traditional units for origins, uses, history, and examples.',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),

          // Search bar
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search units, regions, or scripts…',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _searchController.text.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                    ),
            ),
          ),
          const SizedBox(height: 12),

          // Category filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All'),
                    selected: _selectedCategory == null,
                    onSelected: (_) =>
                        setState(() => _selectedCategory = null),
                  ),
                ),
                ...IndianUnitCategory.values.map(
                  (category) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(category.label),
                      selected: _selectedCategory == category,
                      onSelected: (_) =>
                          setState(() => _selectedCategory = category),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          if (units.isEmpty)
            const EmptyStateView(
              icon: Icons.search_off_rounded,
              title: 'No matching units',
              message: 'Try a different keyword or select another category.',
            )
          else
            ...units.map(
              (unit) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SectionCard(
                  onTap: () => _openUnitDetail(context, unit),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          gradient: BrandIdentity.heroGradient,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          _iconFor(unit.category),
                          color: BrandIdentity.champagneGold,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    unit.name,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 9,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colors.secondary
                                        .withValues(alpha: 0.14),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Text(
                                    unit.category.label,
                                    style: textTheme.labelMedium?.copyWith(
                                      fontSize: 10,
                                      color: colors.secondary,
                                      letterSpacing: 0.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              unit.localName,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    unit.equivalent,
                                    style: textTheme.titleSmall?.copyWith(
                                      color: colors.primary,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Icon(
                                  Icons.chevron_right_rounded,
                                  size: 20,
                                  color: colors.onSurfaceVariant,
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              unit.summary,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall,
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
