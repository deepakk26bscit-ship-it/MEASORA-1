import 'package:shared_preferences/shared_preferences.dart';

/// Describes a self-contained offline educational pack bundled inside MEASORA.
class OfflinePack {
  const OfflinePack({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.sizeKb,
    required this.itemCountLabel,
  });

  final String id;
  final String title;
  final String subtitle;
  final int sizeKb;
  final String itemCountLabel;
}

/// Offline snapshot status for MEASORA educational materials and vector artwork.
class OfflinePackSnapshot {
  const OfflinePackSnapshot({
    required this.enabledPackIds,
    required this.lastSyncedAt,
  });

  final Set<String> enabledPackIds;
  final DateTime? lastSyncedAt;

  int get totalCachedKb => OfflinePackService.catalog
      .where((p) => enabledPackIds.contains(p.id))
      .fold<int>(0, (sum, p) => sum + p.sizeKb);

  bool get allEnabled =>
      enabledPackIds.length >= OfflinePackService.catalog.length;
}

/// Persists user preferences for offline access to educational materials
/// and vector illustrations using [SharedPreferences].
class OfflinePackService {
  OfflinePackService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  static const String _enabledPacksKey = 'measora_offline_packs_v1';
  static const String _lastSyncedKey = 'measora_offline_last_synced_v1';

  static const List<OfflinePack> catalog = [
    OfflinePack(
      id: 'units_library',
      title: 'Indian Measurement Library',
      subtitle: 'All 19 traditional units with origins, uses, history & examples.',
      sizeKb: 142,
      itemCountLabel: '19 units',
    ),
    OfflinePack(
      id: 'cultural_stories',
      title: 'Cultural Stories & Artwork',
      subtitle: 'Heritage short reads paired with custom vector illustrations.',
      sizeKb: 218,
      itemCountLabel: '4 illustrated stories',
    ),
    OfflinePack(
      id: 'visual_infographics',
      title: 'Infographics & Diagrams',
      subtitle: 'Scale ladder, land area proportions, and 24-hour Prahara wheel.',
      sizeKb: 164,
      itemCountLabel: '3 animated diagrams',
    ),
    OfflinePack(
      id: 'instrument_lab',
      title: 'Historical Instrument Models',
      subtitle: 'Ghatika-Yantra water clock, Angula caliper & Tulā balance.',
      sizeKb: 196,
      itemCountLabel: '3 simulations',
    ),
  ];

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  Future<OfflinePackSnapshot> loadSnapshot() async {
    final prefs = await _instance();
    final saved = prefs.getStringList(_enabledPacksKey);
    final ids = saved == null
        ? catalog.map((p) => p.id).toSet()
        : saved.toSet();
    final syncedRaw = prefs.getString(_lastSyncedKey);
    return OfflinePackSnapshot(
      enabledPackIds: ids,
      lastSyncedAt:
          syncedRaw == null ? DateTime.now() : DateTime.tryParse(syncedRaw),
    );
  }

  Future<OfflinePackSnapshot> setPackEnabled(String id, bool enabled) async {
    final snapshot = await loadSnapshot();
    final updated = Set<String>.from(snapshot.enabledPackIds);
    if (enabled) {
      updated.add(id);
    } else {
      updated.remove(id);
    }
    return _save(updated);
  }

  Future<OfflinePackSnapshot> syncAllPacks() async {
    final allIds = catalog.map((p) => p.id).toSet();
    return _save(allIds);
  }

  Future<OfflinePackSnapshot> _save(Set<String> ids) async {
    final prefs = await _instance();
    final now = DateTime.now();
    await prefs.setStringList(_enabledPacksKey, ids.toList(growable: false));
    await prefs.setString(_lastSyncedKey, now.toIso8601String());
    return OfflinePackSnapshot(enabledPackIds: ids, lastSyncedAt: now);
  }
}
