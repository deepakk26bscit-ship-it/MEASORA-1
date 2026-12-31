import 'package:material_ui/material_ui.dart';

import '../models/indian_unit_system.dart';
import '../models/saved_collection.dart';
import '../providers/measora_controller.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_card.dart';
import 'unit_detail_screen.dart';

enum _SavedSection { records, bookmarks, collections }

/// Unified Saved tab with Records, Bookmarks, and personalized Collections.
class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
    required this.controller,
    required this.onStartMeasure,
  });

  final MeasoraController controller;
  final VoidCallback onStartMeasure;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  _SavedSection _section = _SavedSection.records;

  void _openUnit(BuildContext context, IndianUnit unit) {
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

  Future<void> _showCreateCollectionDialog(BuildContext context) async {
    final nameController = TextEditingController();
    final descController = TextEditingController();

    final created = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('New Collection'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Collection name',
                hintText: 'e.g. Temple Measures',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Description (optional)',
                hintText: 'Short note about this collection',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Create'),
          ),
        ],
      ),
    );

    if (created == true && nameController.text.trim().isNotEmpty) {
      await widget.controller.createCollection(
        nameController.text,
        descController.text,
      );
    }
    nameController.dispose();
    descController.dispose();
  }

  void _showCollectionItems(BuildContext context, SavedCollection collection) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final matchedUnits = IndianUnitLibrary.units
        .where((u) => collection.itemIds.contains(u.name))
        .toList(growable: false);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              collection.name,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            if (collection.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                collection.description,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 14),
            if (matchedUnits.isEmpty)
              Text(
                'No discoveries added yet. Open any unit and tap + to collect it.',
                style: textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              )
            else
              ...matchedUnits.map(
                (unit) => ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: colors.secondary.withValues(alpha: 0.16),
                    foregroundColor: colors.secondary,
                    child: const Icon(Icons.straighten_rounded, size: 18),
                  ),
                  title: Text(
                    unit.name,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text('${unit.equivalent} · ${unit.category.label}'),
                  trailing: IconButton(
                    tooltip: 'Remove',
                    icon: const Icon(Icons.close_rounded, size: 18),
                    onPressed: () {
                      widget.controller
                          .toggleItemInCollection(collection.id, unit.name);
                      Navigator.pop(ctx);
                    },
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    _openUnit(context, unit);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = widget.controller;
    final records = controller.records;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved'),
        actions: [
          if (_section == _SavedSection.collections)
            IconButton(
              tooltip: 'New collection',
              icon: const Icon(Icons.create_new_folder_outlined),
              onPressed: () => _showCreateCollectionDialog(context),
            ),
          if (_section == _SavedSection.records && records.isNotEmpty)
            IconButton(
              tooltip: 'Clear all',
              icon: const Icon(Icons.delete_sweep_outlined),
              onPressed: () async {
                final confirmed = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('Clear all records?'),
                    content: const Text(
                      'This removes all locally saved measurements from this device.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Cancel'),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('Clear'),
                      ),
                    ],
                  ),
                );
                if (confirmed == true) {
                  await controller.clearRecords();
                }
              },
            ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: SegmentedButton<_SavedSection>(
              segments: const [
                ButtonSegment(
                  value: _SavedSection.records,
                  label: Text('Records'),
                ),
                ButtonSegment(
                  value: _SavedSection.bookmarks,
                  label: Text('Bookmarks'),
                ),
                ButtonSegment(
                  value: _SavedSection.collections,
                  label: Text('Collections'),
                ),
              ],
              selected: {_section},
              onSelectionChanged: (sel) => setState(() => _section = sel.first),
            ),
          ),
          Expanded(
            child: switch (_section) {
              _SavedSection.records => _buildRecordsList(context),
              _SavedSection.bookmarks => _buildBookmarksList(context),
              _SavedSection.collections => _buildCollectionsList(context),
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRecordsList(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final records = widget.controller.records;

    if (records.isEmpty) {
      return EmptyStateView(
        icon: Icons.history_outlined,
        title: 'No saved measurements',
        message: 'Your recorded measurements will appear here offline.',
        actionLabel: 'Add measurement',
        onAction: widget.onStartMeasure,
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      itemCount: records.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final record = records[index];
        return SectionCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: colors.secondaryContainer,
                foregroundColor: colors.onSecondaryContainer,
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
                    const SizedBox(height: 2),
                    Text(
                      '${record.category} • ${Formatters.shortDate(record.createdAt)}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    if (record.notes.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(record.notes, style: textTheme.bodySmall),
                    ],
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${Formatters.number(record.primaryValue)} ${record.primaryUnit}',
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.primary,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Delete',
                    iconSize: 20,
                    onPressed: () => widget.controller.deleteRecord(record.id),
                    icon: const Icon(Icons.delete_outline),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBookmarksList(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final bookmarkedUnits = IndianUnitLibrary.units
        .where((u) => widget.controller.isBookmarked(u.name))
        .toList(growable: false);

    if (bookmarkedUnits.isEmpty) {
      return const EmptyStateView(
        icon: Icons.bookmark_border_rounded,
        title: 'No bookmarks yet',
        message: 'Tap the bookmark icon on any unit detail page to pin it here.',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      itemCount: bookmarkedUnits.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final unit = bookmarkedUnits[index];
        return SectionCard(
          onTap: () => _openUnit(context, unit),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  gradient: BrandIdentity.heroGradient,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.bookmark_rounded,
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
                      unit.name,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${unit.equivalent} · ${unit.category.label}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Remove bookmark',
                icon: const Icon(
                  Icons.bookmark_remove_outlined,
                  color: BrandIdentity.mutedGold,
                ),
                onPressed: () => widget.controller.toggleBookmark(unit.name),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCollectionsList(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final collections = widget.controller.collections;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
      children: [
        if (collections.isEmpty)
          EmptyStateView(
            icon: Icons.folder_open_outlined,
            title: 'No collections yet',
            message: 'Group favorite units and discoveries into custom collections.',
            actionLabel: 'Create collection',
            onAction: () => _showCreateCollectionDialog(context),
          )
        else
          ...collections.map(
            (collection) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                onTap: () => _showCollectionItems(context, collection),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        gradient: BrandIdentity.goldGradient,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.folder_special_rounded,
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
                            collection.name,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          if (collection.description.isNotEmpty)
                            Text(
                              collection.description,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          const SizedBox(height: 2),
                          Text(
                            '${collection.itemIds.length} discoveries',
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 10.5,
                              color: colors.secondary,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Delete collection',
                      icon: const Icon(Icons.delete_outline, size: 20),
                      onPressed: () =>
                          widget.controller.deleteCollection(collection.id),
                    ),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 6),
        FilledButton.icon(
          onPressed: () => _showCreateCollectionDialog(context),
          icon: const Icon(Icons.add),
          label: const Text('New collection'),
        ),
      ],
    );
  }
}
