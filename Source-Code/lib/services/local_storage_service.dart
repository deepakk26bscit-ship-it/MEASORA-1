import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/result/app_result.dart';
import '../models/measurement_record.dart';
import '../models/saved_collection.dart';

/// Abstraction for persisting MEASORA data offline-first.
abstract interface class LocalStorageService {
  Future<AppResult<List<MeasurementRecord>>> loadRecords();
  Future<AppResult<void>> saveRecords(List<MeasurementRecord> records);
  Future<String?> loadThemeMode();
  Future<void> saveThemeMode(String mode);
  Future<UnitSystem> loadUnitSystem();
  Future<void> saveUnitSystem(UnitSystem system);
  Future<bool> loadOnboardingCompleted();
  Future<void> saveOnboardingCompleted(bool completed);
  Future<Set<String>> loadSavedCategories();
  Future<void> saveSavedCategories(Set<String> categories);
  Future<List<String>> loadRecentSearches();
  Future<void> saveRecentSearches(List<String> queries);
  Future<Set<String>> loadBookmarks();
  Future<void> saveBookmarks(Set<String> ids);
  Future<List<SavedCollection>> loadCollections();
  Future<void> saveCollections(List<SavedCollection> collections);
  Future<String> loadDisplayName();
  Future<void> saveDisplayName(String name);
  Future<String> loadLearnerRole();
  Future<void> saveLearnerRole(String role);
  Future<String> loadAccentTheme();
  Future<void> saveAccentTheme(String themeId);
  Future<String> loadLanguageCode();
  Future<void> saveLanguageCode(String code);
}

/// SharedPreferences-backed implementation of [LocalStorageService].
class SharedPreferencesStorageService implements LocalStorageService {
  SharedPreferencesStorageService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<SharedPreferences> _instance() async {
    return _prefs ??= await SharedPreferences.getInstance();
  }

  @override
  Future<AppResult<List<MeasurementRecord>>> loadRecords() async {
    try {
      final prefs = await _instance();
      final raw = prefs.getString(AppConstants.recordsStorageKey);
      if (raw == null || raw.isEmpty) {
        return const AppSuccess([]);
      }
      final decoded = jsonDecode(raw) as List<dynamic>;
      final records = decoded
          .whereType<Map<String, dynamic>>()
          .map(MeasurementRecord.fromJson)
          .toList(growable: false);
      return AppSuccess(records);
    } catch (error) {
      return AppFailure('Unable to load saved measurements.', error);
    }
  }

  @override
  Future<AppResult<void>> saveRecords(List<MeasurementRecord> records) async {
    try {
      final prefs = await _instance();
      final payload = jsonEncode(records.map((r) => r.toJson()).toList());
      await prefs.setString(AppConstants.recordsStorageKey, payload);
      return const AppSuccess(null);
    } catch (error) {
      return AppFailure('Unable to save measurements locally.', error);
    }
  }

  @override
  Future<String?> loadThemeMode() async {
    final prefs = await _instance();
    return prefs.getString(AppConstants.themeModeStorageKey);
  }

  @override
  Future<void> saveThemeMode(String mode) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.themeModeStorageKey, mode);
  }

  @override
  Future<UnitSystem> loadUnitSystem() async {
    final prefs = await _instance();
    final stored = prefs.getString(AppConstants.unitSystemStorageKey);
    return UnitSystem.values.firstWhere(
      (system) => system.name == stored,
      orElse: () => UnitSystem.metric,
    );
  }

  @override
  Future<void> saveUnitSystem(UnitSystem system) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.unitSystemStorageKey, system.name);
  }

  @override
  Future<bool> loadOnboardingCompleted() async {
    final prefs = await _instance();
    return prefs.getBool(AppConstants.onboardingCompletedStorageKey) ?? false;
  }

  @override
  Future<void> saveOnboardingCompleted(bool completed) async {
    final prefs = await _instance();
    await prefs.setBool(AppConstants.onboardingCompletedStorageKey, completed);
  }

  @override
  Future<Set<String>> loadSavedCategories() async {
    final prefs = await _instance();
    final items = prefs.getStringList(AppConstants.savedCategoriesStorageKey);
    return items == null ? <String>{'Area', 'Length'} : items.toSet();
  }

  @override
  Future<void> saveSavedCategories(Set<String> categories) async {
    final prefs = await _instance();
    await prefs.setStringList(
      AppConstants.savedCategoriesStorageKey,
      categories.toList(growable: false),
    );
  }

  @override
  Future<List<String>> loadRecentSearches() async {
    final prefs = await _instance();
    return prefs.getStringList(AppConstants.recentSearchesStorageKey) ??
        const [];
  }

  @override
  Future<void> saveRecentSearches(List<String> queries) async {
    final prefs = await _instance();
    await prefs.setStringList(
      AppConstants.recentSearchesStorageKey,
      queries.take(8).toList(growable: false),
    );
  }

  @override
  Future<Set<String>> loadBookmarks() async {
    final prefs = await _instance();
    final items = prefs.getStringList(AppConstants.bookmarksStorageKey);
    return items == null ? <String>{'Angula', 'Ground'} : items.toSet();
  }

  @override
  Future<void> saveBookmarks(Set<String> ids) async {
    final prefs = await _instance();
    await prefs.setStringList(
      AppConstants.bookmarksStorageKey,
      ids.toList(growable: false),
    );
  }

  @override
  Future<List<SavedCollection>> loadCollections() async {
    final prefs = await _instance();
    final raw = prefs.getString(AppConstants.collectionsStorageKey);
    if (raw == null || raw.isEmpty) {
      return [
        SavedCollection(
          id: 'default_tn',
          name: 'Tamil Nadu Heritage',
          description: 'Essential land & vessel units from South India.',
          itemIds: const ['Ground', 'Cent', 'Padi / Nali', 'Kalam'],
          createdAt: DateTime(2026, 12, 31),
        ),
        SavedCollection(
          id: 'default_favorites',
          name: 'Favorites',
          description: 'Your hand-picked classic discoveries.',
          itemIds: const ['Angula', 'Ghati'],
          createdAt: DateTime(2026, 12, 31),
        ),
      ];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(SavedCollection.fromJson)
          .toList(growable: false);
    } catch (_) {
      return const [];
    }
  }

  @override
  Future<void> saveCollections(List<SavedCollection> collections) async {
    final prefs = await _instance();
    final payload = jsonEncode(collections.map((c) => c.toJson()).toList());
    await prefs.setString(AppConstants.collectionsStorageKey, payload);
  }

  @override
  Future<String> loadDisplayName() async {
    final prefs = await _instance();
    return prefs.getString(AppConstants.displayNameStorageKey) ??
        'MEASORA Explorer';
  }

  @override
  Future<void> saveDisplayName(String name) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.displayNameStorageKey, name);
  }

  @override
  Future<String> loadLearnerRole() async {
    final prefs = await _instance();
    return prefs.getString(AppConstants.learnerRoleStorageKey) ??
        'Heritage & Precision Learner';
  }

  @override
  Future<void> saveLearnerRole(String role) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.learnerRoleStorageKey, role);
  }

  @override
  Future<String> loadAccentTheme() async {
    final prefs = await _instance();
    return prefs.getString(AppConstants.accentThemeStorageKey) ?? 'royal_gold';
  }

  @override
  Future<void> saveAccentTheme(String themeId) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.accentThemeStorageKey, themeId);
  }

  @override
  Future<String> loadLanguageCode() async {
    final prefs = await _instance();
    return prefs.getString(AppConstants.languageCodeStorageKey) ?? 'en';
  }

  @override
  Future<void> saveLanguageCode(String code) async {
    final prefs = await _instance();
    await prefs.setString(AppConstants.languageCodeStorageKey, code);
  }
}
