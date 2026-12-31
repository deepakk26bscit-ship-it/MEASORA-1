import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/content_entry.dart';
import '../models/cultural_story.dart';
import '../models/discovery_item.dart';
import '../models/indian_unit_system.dart';

/// Offline structured content management service for creating, editing,
/// versioning, and exporting MEASORA educational materials.
class ContentManagerService {
  ContentManagerService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  static const String _overridesKey = 'measora_content_overrides_v1';

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  /// Generates the baseline published entries from bundled offline catalogs.
  static List<ContentEntry> baselineEntries() {
    final baselineDate = DateTime(2026, 12, 31);
    final entries = <ContentEntry>[];

    for (final unit in IndianUnitLibrary.units) {
      entries.add(
        ContentEntry(
          id: 'unit_${unit.name.toLowerCase().replaceAll(' ', '_')}',
          type: ContentType.unit,
          title: unit.name,
          subtitle: '${unit.equivalent} · ${unit.region}',
          category: unit.category.label,
          body: unit.summary,
          status: ContentStatus.published,
          version: 1,
          updatedAt: baselineDate,
        ),
      );
    }

    for (final story in CulturalStoryCatalog.stories) {
      entries.add(
        ContentEntry(
          id: 'story_${story.id}',
          type: ContentType.story,
          title: story.title,
          subtitle: '${story.region} · ${story.era}',
          category: 'Heritage',
          body: story.subtitle,
          status: ContentStatus.published,
          version: 1,
          updatedAt: baselineDate,
        ),
      );
    }

    for (var i = 0; i < DiscoveryCatalog.interestingFacts.length; i++) {
      final fact = DiscoveryCatalog.interestingFacts[i];
      entries.add(
        ContentEntry(
          id: 'fact_$i',
          type: ContentType.fact,
          title: fact.headline,
          subtitle: fact.category,
          category: fact.category,
          body: fact.body,
          status: ContentStatus.published,
          version: 1,
          updatedAt: baselineDate,
        ),
      );
    }

    return entries;
  }

  Future<List<ContentEntry>> loadEntries() async {
    final prefs = await _instance();
    final raw = prefs.getString(_overridesKey);
    final base = baselineEntries();

    if (raw == null || raw.isEmpty) {
      return base;
    }

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final overrides = decoded
          .whereType<Map<String, dynamic>>()
          .map(ContentEntry.fromJson)
          .toList(growable: false);

      final overrideMap = {for (final item in overrides) item.id: item};
      final merged = <ContentEntry>[];

      for (final item in base) {
        merged.add(overrideMap.remove(item.id) ?? item);
      }
      merged.insertAll(0, overrideMap.values);
      return merged;
    } catch (_) {
      return base;
    }
  }

  Future<List<ContentEntry>> saveEntry(ContentEntry entry) async {
    final prefs = await _instance();
    final raw = prefs.getString(_overridesKey);
    final overrides = <ContentEntry>[];

    if (raw != null && raw.isNotEmpty) {
      try {
        final decoded = jsonDecode(raw) as List<dynamic>;
        overrides.addAll(
          decoded
              .whereType<Map<String, dynamic>>()
              .map(ContentEntry.fromJson),
        );
      } catch (_) {}
    }

    final idx = overrides.indexWhere((e) => e.id == entry.id);
    if (idx >= 0) {
      overrides[idx] = entry;
    } else {
      overrides.add(entry);
    }

    await prefs.setString(
      _overridesKey,
      jsonEncode(overrides.map((e) => e.toJson()).toList()),
    );
    return loadEntries();
  }

  Future<List<ContentEntry>> deleteCustomEntry(String id) async {
    final prefs = await _instance();
    final raw = prefs.getString(_overridesKey);
    if (raw == null || raw.isEmpty) return loadEntries();

    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      final remaining = decoded
          .whereType<Map<String, dynamic>>()
          .map(ContentEntry.fromJson)
          .where((e) => e.id != id)
          .toList(growable: false);
      await prefs.setString(
        _overridesKey,
        jsonEncode(remaining.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}
    return loadEntries();
  }

  Future<List<ContentEntry>> resetToDefaults() async {
    final prefs = await _instance();
    await prefs.remove(_overridesKey);
    return baselineEntries();
  }

  String exportJsonBundle(List<ContentEntry> entries) {
    final payload = {
      'schemaVersion': '1.0',
      'exportedAt': DateTime.now().toIso8601String(),
      'totalEntries': entries.length,
      'entries': entries.map((e) => e.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }
}
