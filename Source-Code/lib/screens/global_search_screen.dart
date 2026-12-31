import 'package:material_ui/material_ui.dart';

import '../models/cultural_story.dart';
import '../models/indian_unit_system.dart';
import '../models/regional_showcase.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_card.dart';
import 'cultural_stories_screen.dart';
import 'regional_explorer_screen.dart';
import 'unit_detail_screen.dart';

enum SearchScope {
  all('All'),
  units('Units'),
  regions('Regions'),
  stories('Stories'),
  saved('Saved');

  const SearchScope(this.label);
  final String label;
}

/// Unified global search with suggestions, scope filters, and saved categories.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({
    super.key,
    required this.controller,
    this.onLogMeasurement,
  });

  final MeasoraController controller;
  final VoidCallback? onLogMeasurement;

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final _searchController = TextEditingController();
  SearchScope _scope = SearchScope.all;

  static const List<String> _suggestions = [
    'Angula',
    'Ground',
    'Tamil Nadu',
    'Ghati',
    'Tola',
    'Bigha',
    'Thanjavur',
    'Kos',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyQuery(String value) {
    _searchController.text = value;
    _searchController.selection = TextSelection.fromPosition(
      TextPosition(offset: value.length),
    );
    widget.controller.addRecentSearch(value);
    setState(() {});
  }

  List<_SearchResult> _buildResults(String query) {
    final q = query.trim().toLowerCase();
    final results = <_SearchResult>[];

    // 1. Units
    if (_scope == SearchScope.all || _scope == SearchScope.units) {
      for (final unit in IndianUnitLibrary.units) {
        final match = q.isEmpty ||
            unit.name.toLowerCase().contains(q) ||
            unit.localName.toLowerCase().contains(q) ||
            unit.category.label.toLowerCase().contains(q) ||
            unit.region.toLowerCase().contains(q) ||
            unit.summary.toLowerCase().contains(q);
        if (match) {
          results.add(
            _SearchResult(
              icon: Icons.straighten_rounded,
              badge: unit.category.label,
              title: unit.name,
              subtitle: '${unit.equivalent} · ${unit.region}',
              onTap: (ctx) => Navigator.of(ctx).push(
                MaterialPageRoute<void>(
                  builder: (_) => UnitDetailScreen(
                    unit: unit,
                    controller: widget.controller,
                    onLogMeasurement: widget.onLogMeasurement,
                  ),
                ),
              ),
            ),
          );
        }
      }
    }

    // 2. Regions
    if (_scope == SearchScope.all || _scope == SearchScope.regions) {
      for (final profile in RegionalCatalog.profiles) {
        final match = q.isEmpty ||
            profile.region.toLowerCase().contains(q) ||
            profile.subtitle.toLowerCase().contains(q) ||
            profile.description.toLowerCase().contains(q);
        if (match) {
          results.add(
            _SearchResult(
              icon: Icons.map_outlined,
              badge: 'Region',
              title: profile.region,
              subtitle: '${profile.subtitle} · ${profile.era}',
              onTap: (ctx) => Navigator.of(ctx).push(
                MaterialPageRoute<void>(
                  builder: (_) => RegionalExplorerScreen(
                    onLogMeasurement: widget.onLogMeasurement,
                  ),
                ),
              ),
            ),
          );
        }
      }
    }

    // 3. Cultural Stories
    if (_scope == SearchScope.all || _scope == SearchScope.stories) {
      for (final story in CulturalStoryCatalog.stories) {
        final match = q.isEmpty ||
            story.title.toLowerCase().contains(q) ||
            story.subtitle.toLowerCase().contains(q) ||
            story.region.toLowerCase().contains(q);
        if (match) {
          results.add(
            _SearchResult(
              icon: Icons.auto_stories_outlined,
              badge: 'Story',
              title: story.title,
              subtitle: '${story.region} · ${story.readTime}',
              onTap: (ctx) => Navigator.of(ctx).push(
                MaterialPageRoute<void>(
                  builder: (_) => StoryReaderScreen(story: story),
                ),
              ),
            ),
          );
        }
      }
    }

    // 4. Saved Records
    if (_scope == SearchScope.all || _scope == SearchScope.saved) {
      for (final record in widget.controller.records) {
        final match = q.isEmpty ||
            record.title.toLowerCase().contains(q) ||
            record.category.toLowerCase().contains(q) ||
            record.notes.toLowerCase().contains(q);
        if (match) {
          results.add(
            _SearchResult(
              icon: Icons.bookmark_rounded,
              badge: 'Saved',
              title: record.title,
              subtitle:
                  '${Formatters.number(record.primaryValue)} ${record.primaryUnit} · ${record.category}',
              onTap: (_) {},
            ),
          );
        }
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final query = _searchController.text;
    final results = _buildResults(query);
    final recent = widget.controller.recentSearches;

    return Scaffold(
      appBar: AppBar(title: const Text('Global Search')),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
          children: [
            // Search input
            TextField(
              controller: _searchController,
              autofocus: false,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {}),
              onSubmitted: (val) => widget.controller.addRecentSearch(val),
              decoration: InputDecoration(
                hintText: 'Search units, regions, stories, saved…',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: query.isEmpty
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

            // Scope filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: SearchScope.values
                    .map(
                      (scope) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(scope.label),
                          selected: _scope == scope,
                          onSelected: (_) => setState(() => _scope = scope),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Saved Categories (bookmarkable)
            Row(
              children: [
                Text(
                  'SAVED CATEGORIES',
                  style: textTheme.labelMedium?.copyWith(
                    color: colors.secondary,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                Text(
                  'Tap to pin / filter',
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: IndianUnitCategory.values.map((cat) {
                final saved = widget.controller.isCategorySaved(cat.label);
                return FilterChip(
                  avatar: Icon(
                    saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    size: 16,
                    color: saved
                        ? BrandIdentity.midnightIndigo
                        : colors.secondary,
                  ),
                  label: Text(cat.label),
                  selected: saved,
                  selectedColor: BrandIdentity.champagneGold,
                  onSelected: (_) {
                    widget.controller.toggleSavedCategory(cat.label);
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // Suggestions & recent searches when query is empty
            if (query.trim().isEmpty) ...[
              if (recent.isNotEmpty) ...[
                Row(
                  children: [
                    Text(
                      'RECENT SEARCHES',
                      style: textTheme.labelMedium?.copyWith(
                        letterSpacing: 1.2,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: widget.controller.clearRecentSearches,
                      child: const Text('Clear'),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: recent
                      .map(
                        (item) => ActionChip(
                          avatar: const Icon(Icons.history_rounded, size: 16),
                          label: Text(item),
                          onPressed: () => _applyQuery(item),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 14),
              ],
              Text(
                'SUGGESTIONS',
                style: textTheme.labelMedium?.copyWith(letterSpacing: 1.2),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _suggestions
                    .map(
                      (term) => ActionChip(
                        avatar: const Icon(Icons.trending_up_rounded, size: 16),
                        label: Text(term),
                        onPressed: () => _applyQuery(term),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 18),
            ],

            // Results header
            Text(
              query.trim().isEmpty
                  ? 'BROWSE ALL (${results.length})'
                  : 'RESULTS (${results.length})',
              style: textTheme.labelMedium?.copyWith(letterSpacing: 1.2),
            ),
            const SizedBox(height: 10),
            if (results.isEmpty)
              const EmptyStateView(
                icon: Icons.search_off_rounded,
                title: 'No results found',
                message: 'Try a suggestion chip or switch the filter scope.',
              )
            else
              ...results.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: SectionCard(
                    padding: const EdgeInsets.all(14),
                    onTap: () => item.onTap(context),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            gradient: BrandIdentity.heroGradient,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            item.icon,
                            color: BrandIdentity.champagneGold,
                            size: 18,
                          ),
                        ),
                        const SizedBox(width: 12),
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
                              Text(
                                item.subtitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: colors.secondary.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item.badge,
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 10,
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
          ],
        ),
      ),
    );
  }
}

class _SearchResult {
  const _SearchResult({
    required this.icon,
    required this.badge,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String badge;
  final String title;
  final String subtitle;
  final void Function(BuildContext context) onTap;
}
