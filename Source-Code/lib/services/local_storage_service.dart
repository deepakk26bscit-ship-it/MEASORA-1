import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../core/result/app_result.dart';
import '../models/measurement_record.dart';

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
}
