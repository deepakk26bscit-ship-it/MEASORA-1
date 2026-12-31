import 'package:material_ui/material_ui.dart';

import '../models/content_entry.dart';
import '../services/content_manager_service.dart';
import '../theme/brand_identity.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/section_card.dart';

/// Structured management console for reviewing, creating, updating,
/// versioning, and exporting MEASORA educational content.
class ContentManagerScreen extends StatefulWidget {
  const ContentManagerScreen({super.key, this.service});

  final ContentManagerService? service;

  @override
  State<ContentManagerScreen> createState() => _ContentManagerScreenState();
}

class _ContentManagerScreenState extends State<ContentManagerScreen> {
  late final ContentManagerService _service;
  List<ContentEntry> _entries = ContentManagerService.baselineEntries();
  ContentType? _typeFilter;
  ContentStatus? _statusFilter;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? ContentManagerService();
    _load();
  }

  Future<void> _load() async {
    final loaded = await _service.loadEntries();
    if (!mounted) return;
    setState(() => _entries = loaded);
  }

  List<ContentEntry> get _filteredEntries {
    return _entries.where((entry) {
      final matchesType = _typeFilter == null || entry.type == _typeFilter;
      final matchesStatus =
          _statusFilter == null || entry.status == _statusFilter;
      return matchesType && matchesStatus;
    }).toList(growable: false);
  }

  Future<void> _showEntryEditor({ContentEntry? existing}) async {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final subtitleCtrl = TextEditingController(text: existing?.subtitle ?? '');
    final categoryCtrl =
        TextEditingController(text: existing?.category ?? 'Length');
    final bodyCtrl = TextEditingController(text: existing?.body ?? '');
    var selectedType = existing?.type ?? ContentType.fact;
    var selectedStatus = existing?.status ?? ContentStatus.draft;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'New Content Entry' : 'Update Entry'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                DropdownButtonFormField<ContentType>(
                  initialValue: selectedType,
                  decoration: const InputDecoration(labelText: 'Content type'),
                  items: ContentType.values
                      .map(
                        (t) => DropdownMenuItem(value: t, child: Text(t.label)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedType = v);
                  },
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<ContentStatus>(
                  initialValue: selectedStatus,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: ContentStatus.values
                      .map(
                        (s) => DropdownMenuItem(value: s, child: Text(s.label)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => selectedStatus = v);
                  },
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Title'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: subtitleCtrl,
                  decoration: const InputDecoration(labelText: 'Subtitle'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: categoryCtrl,
                  decoration: const InputDecoration(labelText: 'Category'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: bodyCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Body / Summary'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(existing == null ? 'Create' : 'Save v${existing.version + 1}'),
            ),
          ],
        ),
      ),
    );

    if (saved == true && titleCtrl.text.trim().isNotEmpty) {
      final updated = ContentEntry(
        id: existing?.id ??
            'custom_${DateTime.now().microsecondsSinceEpoch}',
        type: selectedType,
        title: titleCtrl.text.trim(),
        subtitle: subtitleCtrl.text.trim(),
        category: categoryCtrl.text.trim().isEmpty
            ? 'General'
            : categoryCtrl.text.trim(),
        body: bodyCtrl.text.trim(),
        status: selectedStatus,
        version: existing == null ? 1 : existing.version + 1,
        updatedAt: DateTime.now(),
        isCustom: existing?.isCustom ?? true,
      );
      final refreshed = await _service.saveEntry(updated);
      if (mounted) {
        setState(() => _entries = refreshed);
      }
    }

    titleCtrl.dispose();
    subtitleCtrl.dispose();
    categoryCtrl.dispose();
    bodyCtrl.dispose();
  }

  void _showExportPreview() {
    final jsonText = _service.exportJsonBundle(_entries);
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Export JSON Bundle'),
        content: SizedBox(
          width: double.maxFinite,
          height: 280,
          child: SingleChildScrollView(
            child: SelectableText(
              jsonText,
              style: const TextStyle(fontFamily: 'monospace', fontSize: 11.5),
            ),
          ),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset to defaults?'),
        content: const Text(
          'This restores the bundled baseline content and clears local drafts and overrides.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      final restored = await _service.resetToDefaults();
      if (mounted) setState(() => _entries = restored);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final filtered = _filteredEntries;

    final publishedCount =
        _entries.where((e) => e.status == ContentStatus.published).length;
    final draftCount =
        _entries.where((e) => e.status == ContentStatus.draft).length;
    final customCount = _entries.where((e) => e.isCustom).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Content Manager'),
        actions: [
          IconButton(
            tooltip: 'Export JSON',
            onPressed: _showExportPreview,
            icon: const Icon(Icons.data_object_rounded),
          ),
          IconButton(
            tooltip: 'Reset defaults',
            onPressed: _confirmReset,
            icon: const Icon(Icons.restore_rounded),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showEntryEditor(),
        backgroundColor: BrandIdentity.burnishedGold,
        foregroundColor: BrandIdentity.midnightIndigo,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Entry'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
        children: [
          // Summary banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: BrandIdentity.heroGradient,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: BrandIdentity.burnishedGold.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                _CmsStat(value: '${_entries.length}', label: 'Total'),
                _CmsStat(value: '$publishedCount', label: 'Published'),
                _CmsStat(value: '$draftCount', label: 'Drafts'),
                _CmsStat(value: '$customCount', label: 'Custom'),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Type filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: const Text('All Types'),
                    selected: _typeFilter == null,
                    onSelected: (_) => setState(() => _typeFilter = null),
                  ),
                ),
                ...ContentType.values.map(
                  (t) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text('${t.label}s'),
                      selected: _typeFilter == t,
                      onSelected: (_) => setState(() => _typeFilter = t),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Status filter chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: const Text('Any Status'),
                    selected: _statusFilter == null,
                    onSelected: (_) => setState(() => _statusFilter = null),
                  ),
                ),
                ...ContentStatus.values.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(s.label),
                      selected: _statusFilter == s,
                      onSelected: (_) => setState(() => _statusFilter = s),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          if (filtered.isEmpty)
            const EmptyStateView(
              icon: Icons.inventory_2_outlined,
              title: 'No matching entries',
              message: 'Adjust filters or tap Add Entry to create content.',
            )
          else
            ...filtered.map(
              (entry) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SectionCard(
                  padding: const EdgeInsets.all(14),
                  onTap: () => _showEntryEditor(existing: entry),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: colors.secondary.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          switch (entry.type) {
                            ContentType.unit => Icons.straighten_rounded,
                            ContentType.story => Icons.auto_stories_outlined,
                            ContentType.fact => Icons.lightbulb_outline_rounded,
                          },
                          color: colors.secondary,
                          size: 18,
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
                                    entry.title,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                Text(
                                  'v${entry.version}',
                                  style: textTheme.labelMedium?.copyWith(
                                    color: colors.primary,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${entry.type.label} · ${entry.category} · ${entry.status.label}',
                              style: textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (entry.body.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                entry.body,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (entry.isCustom)
                        IconButton(
                          tooltip: 'Delete custom entry',
                          icon: const Icon(Icons.delete_outline, size: 19),
                          onPressed: () async {
                            final refreshed =
                                await _service.deleteCustomEntry(entry.id);
                            if (mounted) {
                              setState(() => _entries = refreshed);
                            }
                          },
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

class _CmsStat extends StatelessWidget {
  const _CmsStat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: BrandIdentity.champagneGold,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: BrandIdentity.softCream.withValues(alpha: 0.78),
              fontSize: 10.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
