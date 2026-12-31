import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../core/result/app_result.dart';
import '../models/measurement_record.dart';
import '../models/saved_collection.dart';
import '../services/local_storage_service.dart';

/// Central application state controller using [ChangeNotifier].
///
/// Manages saved measurement records, unit system preference, and theme mode
/// with offline-first persistence via [LocalStorageService].
class MeasoraController extends ChangeNotifier {
  MeasoraController({LocalStorageService? storage})
      : _storage = storage ?? SharedPreferencesStorageService();

  final LocalStorageService _storage;

  List<MeasurementRecord> _records = const [];
  UnitSystem _unitSystem = UnitSystem.metric;
  ThemeMode _themeMode = ThemeMode.system;
  bool _hasCompletedOnboarding = false;
  Set<String> _savedCategories = const {'Area', 'Length'};
  List<String> _recentSearches = const [];
  Set<String> _bookmarks = const {'Angula', 'Ground'};
  List<SavedCollection> _collections = const [];
  String _displayName = 'MEASORA Explorer';
  String _learnerRole = 'Heritage & Precision Learner';
  String _accentThemeId = 'royal_gold';
  String _languageCode = 'en';
  bool _isLoading = false;
  String? _errorMessage;

  List<MeasurementRecord> get records => List.unmodifiable(_records);
  UnitSystem get unitSystem => _unitSystem;
  ThemeMode get themeMode => _themeMode;
  bool get hasCompletedOnboarding => _hasCompletedOnboarding;
  Set<String> get savedCategories => Set.unmodifiable(_savedCategories);
  List<String> get recentSearches => List.unmodifiable(_recentSearches);
  Set<String> get bookmarks => Set.unmodifiable(_bookmarks);
  List<SavedCollection> get collections => List.unmodifiable(_collections);
  String get displayName => _displayName;
  String get learnerRole => _learnerRole;
  String get accentThemeId => _accentThemeId;
  String get languageCode => _languageCode;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> initialize() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final savedTheme = await _storage.loadThemeMode();
    _themeMode = switch (savedTheme) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    _unitSystem = await _storage.loadUnitSystem();
    _hasCompletedOnboarding = await _storage.loadOnboardingCompleted();
    _savedCategories = await _storage.loadSavedCategories();
    _recentSearches = await _storage.loadRecentSearches();
    _bookmarks = await _storage.loadBookmarks();
    _collections = await _storage.loadCollections();
    _displayName = await _storage.loadDisplayName();
    _learnerRole = await _storage.loadLearnerRole();
    _accentThemeId = await _storage.loadAccentTheme();
    _languageCode = await _storage.loadLanguageCode();

    final result = await _storage.loadRecords();
    switch (result) {
      case AppSuccess(:final data):
        _records = data;
      case AppFailure(:final message):
        _errorMessage = message;
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addRecord(MeasurementRecord record) async {
    final updated = [record, ..._records];
    final result = await _storage.saveRecords(updated);
    if (result case AppFailure(:final message)) {
      _errorMessage = message;
      notifyListeners();
      return;
    }
    _records = updated;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> deleteRecord(String id) async {
    final updated = _records.where((r) => r.id != id).toList(growable: false);
    final result = await _storage.saveRecords(updated);
    if (result case AppFailure(:final message)) {
      _errorMessage = message;
      notifyListeners();
      return;
    }
    _records = updated;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> clearRecords() async {
    final result = await _storage.saveRecords(const []);
    if (result case AppFailure(:final message)) {
      _errorMessage = message;
      notifyListeners();
      return;
    }
    _records = const [];
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> setUnitSystem(UnitSystem system) async {
    if (_unitSystem == system) return;
    _unitSystem = system;
    notifyListeners();
    await _storage.saveUnitSystem(system);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
    await _storage.saveThemeMode(mode.name);
  }

  Future<void> completeOnboarding() async {
    if (_hasCompletedOnboarding) return;
    _hasCompletedOnboarding = true;
    notifyListeners();
    await _storage.saveOnboardingCompleted(true);
  }

  Future<void> resetOnboarding() async {
    _hasCompletedOnboarding = false;
    notifyListeners();
    await _storage.saveOnboardingCompleted(false);
  }

  bool isCategorySaved(String category) => _savedCategories.contains(category);

  Future<void> toggleSavedCategory(String category) async {
    final updated = Set<String>.from(_savedCategories);
    if (!updated.remove(category)) {
      updated.add(category);
    }
    _savedCategories = updated;
    notifyListeners();
    await _storage.saveSavedCategories(updated);
  }

  Future<void> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final updated = [
      trimmed,
      ..._recentSearches.where((q) => q.toLowerCase() != trimmed.toLowerCase()),
    ].take(8).toList(growable: false);
    _recentSearches = updated;
    notifyListeners();
    await _storage.saveRecentSearches(updated);
  }

  Future<void> clearRecentSearches() async {
    _recentSearches = const [];
    notifyListeners();
    await _storage.saveRecentSearches(const []);
  }

  bool isBookmarked(String id) => _bookmarks.contains(id);

  Future<void> toggleBookmark(String id) async {
    final updated = Set<String>.from(_bookmarks);
    if (!updated.remove(id)) {
      updated.add(id);
    }
    _bookmarks = updated;
    notifyListeners();
    await _storage.saveBookmarks(updated);
  }

  Future<void> createCollection(String name, String description) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final collection = SavedCollection(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: trimmed,
      description: description.trim(),
      itemIds: const [],
      createdAt: DateTime.now(),
    );
    final updated = [collection, ..._collections];
    _collections = updated;
    notifyListeners();
    await _storage.saveCollections(updated);
  }

  Future<void> deleteCollection(String id) async {
    final updated =
        _collections.where((c) => c.id != id).toList(growable: false);
    _collections = updated;
    notifyListeners();
    await _storage.saveCollections(updated);
  }

  Future<void> toggleItemInCollection(
    String collectionId,
    String itemId,
  ) async {
    final updated = _collections.map((collection) {
      if (collection.id != collectionId) return collection;
      final items = List<String>.from(collection.itemIds);
      if (items.contains(itemId)) {
        items.remove(itemId);
      } else {
        items.add(itemId);
      }
      return collection.copyWith(itemIds: items);
    }).toList(growable: false);
    _collections = updated;
    notifyListeners();
    await _storage.saveCollections(updated);
  }

  Future<void> setDisplayName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _displayName = trimmed;
    notifyListeners();
    await _storage.saveDisplayName(trimmed);
  }

  Future<void> setLearnerRole(String role) async {
    final trimmed = role.trim();
    if (trimmed.isEmpty) return;
    _learnerRole = trimmed;
    notifyListeners();
    await _storage.saveLearnerRole(trimmed);
  }

  Future<void> setAccentTheme(String themeId) async {
    if (_accentThemeId == themeId) return;
    _accentThemeId = themeId;
    notifyListeners();
    await _storage.saveAccentTheme(themeId);
  }

  Future<void> setLanguageCode(String code) async {
    if (_languageCode == code) return;
    _languageCode = code;
    notifyListeners();
    await _storage.saveLanguageCode(code);
  }
}
