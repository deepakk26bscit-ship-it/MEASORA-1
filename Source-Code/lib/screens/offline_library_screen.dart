import 'package:material_ui/material_ui.dart';

import '../services/offline_pack_service.dart';
import '../theme/brand_identity.dart';
import '../utils/formatters.dart';
import '../widgets/section_card.dart';

/// Manage offline access to bundled educational materials and vector illustrations.
class OfflineLibraryScreen extends StatefulWidget {
  const OfflineLibraryScreen({super.key, this.service});

  final OfflinePackService? service;

  @override
  State<OfflineLibraryScreen> createState() => _OfflineLibraryScreenState();
}

class _OfflineLibraryScreenState extends State<OfflineLibraryScreen> {
  late final OfflinePackService _service;
  OfflinePackSnapshot _snapshot = OfflinePackSnapshot(
    enabledPackIds: OfflinePackService.catalog.map((p) => p.id).toSet(),
    lastSyncedAt: DateTime.now(),
  );
  bool _isSyncing = false;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? OfflinePackService();
    _load();
  }

  Future<void> _load() async {
    final snap = await _service.loadSnapshot();
    if (!mounted) return;
    setState(() => _snapshot = snap);
  }

  Future<void> _togglePack(String id, bool enabled) async {
    final snap = await _service.setPackEnabled(id, enabled);
    if (!mounted) return;
    setState(() => _snapshot = snap);
  }

  Future<void> _syncAll() async {
    setState(() => _isSyncing = true);
    final snap = await _service.syncAllPacks();
    if (!mounted) return;
    setState(() {
      _snapshot = snap;
      _isSyncing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All educational materials & illustrations verified offline.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    final syncedDate = _snapshot.lastSyncedAt;

    return Scaffold(
      appBar: AppBar(title: const Text('Offline Library')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // Offline Readiness Hero Card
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: BrandIdentity.burnishedGold
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.offline_pin_rounded,
                        color: BrandIdentity.champagneGold,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '100% OFFLINE READY',
                            style: textTheme.labelMedium?.copyWith(
                              color: BrandIdentity.champagneGold,
                              letterSpacing: 1.3,
                            ),
                          ),
                          Text(
                            '${_snapshot.enabledPackIds.length} of ${OfflinePackService.catalog.length} packs cached',
                            style: textTheme.titleMedium?.copyWith(
                              color: BrandIdentity.warmCream,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  '${_snapshot.totalCachedKb} KB local vector & knowledge cache',
                  style: textTheme.bodyMedium?.copyWith(
                    color: BrandIdentity.softCream.withValues(alpha: 0.88),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (syncedDate != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Last verified: ${Formatters.shortDate(syncedDate)}',
                    style: textTheme.bodySmall?.copyWith(
                      color: BrandIdentity.softCream.withValues(alpha: 0.7),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _isSyncing ? null : _syncAll,
                  style: FilledButton.styleFrom(
                    backgroundColor: BrandIdentity.burnishedGold,
                    foregroundColor: BrandIdentity.midnightIndigo,
                  ),
                  icon: Icon(
                    _isSyncing
                        ? Icons.sync_rounded
                        : Icons.download_done_rounded,
                    size: 18,
                  ),
                  label: Text(
                    _snapshot.allEnabled
                        ? 'Verify all offline packs'
                        : 'Cache all packs offline',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'OFFLINE PACKS',
            style: textTheme.labelMedium?.copyWith(
              color: colors.secondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 10),

          ...OfflinePackService.catalog.map((pack) {
            final enabled = _snapshot.enabledPackIds.contains(pack.id);
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SectionCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: enabled
                            ? colors.secondary.withValues(alpha: 0.16)
                            : colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        enabled
                            ? Icons.check_circle_rounded
                            : Icons.cloud_download_outlined,
                        color: enabled
                            ? BrandIdentity.burnishedGold
                            : colors.onSurfaceVariant,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pack.title,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            pack.subtitle,
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${pack.itemCountLabel} · ${pack.sizeKb} KB',
                            style: textTheme.labelMedium?.copyWith(
                              fontSize: 10.5,
                              color: colors.secondary,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: enabled,
                      onChanged: (val) => _togglePack(pack.id, val),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          Text(
            'All MEASORA illustrations are crisp procedural vector graphics compiled directly into the app, so every story, diagram, and instrument works reliably without an internet connection.',
            style: textTheme.bodySmall?.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
