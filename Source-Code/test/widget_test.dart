import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:measora/app.dart';
import 'package:measora/core/l10n/app_strings.dart';
import 'package:measora/core/result/app_result.dart';
import 'package:measora/models/content_entry.dart';
import 'package:measora/models/conversion_rates.dart';
import 'package:measora/models/discovery_item.dart';
import 'package:measora/models/indian_unit_system.dart';
import 'package:measora/models/measurement_record.dart';
import 'package:measora/models/saved_collection.dart';
import 'package:measora/providers/measora_controller.dart';
import 'package:measora/screens/content_manager_screen.dart';
import 'package:measora/screens/daily_discoveries_screen.dart';
import 'package:measora/screens/offline_library_screen.dart';
import 'package:measora/services/content_manager_service.dart';
import 'package:measora/services/learning_reminder_service.dart';
import 'package:measora/services/local_storage_service.dart';
import 'package:measora/services/offline_pack_service.dart';
import 'package:measora/utils/formatters.dart';
import 'package:measora/widgets/measora_logo.dart';

class _InMemoryStorageService implements LocalStorageService {
  _InMemoryStorageService({this._onboardingCompleted = false});

  List<MeasurementRecord> _records = [];
  String? _themeMode;
  UnitSystem _unitSystem = UnitSystem.metric;
  bool _onboardingCompleted;
  Set<String> _savedCategories = {'Area', 'Length'};
  List<String> _recentSearches = [];
  Set<String> _bookmarks = {'Angula', 'Ground'};
  List<SavedCollection> _collections = [
    SavedCollection(
      id: 'default_tn',
      name: 'Tamil Nadu Heritage',
      description: 'Essential land & vessel units from South India.',
      itemIds: const ['Ground', 'Cent'],
      createdAt: DateTime(2026, 12, 31),
    ),
  ];
  String _displayName = 'MEASORA Explorer';
  String _learnerRole = 'Heritage & Precision Learner';
  String _accentTheme = 'royal_gold';
  String _languageCode = 'en';

  @override
  Future<AppResult<List<MeasurementRecord>>> loadRecords() async =>
      AppSuccess(List.unmodifiable(_records));

  @override
  Future<AppResult<void>> saveRecords(List<MeasurementRecord> records) async {
    _records = List.of(records);
    return const AppSuccess(null);
  }

  @override
  Future<String?> loadThemeMode() async => _themeMode;

  @override
  Future<void> saveThemeMode(String mode) async => _themeMode = mode;

  @override
  Future<UnitSystem> loadUnitSystem() async => _unitSystem;

  @override
  Future<void> saveUnitSystem(UnitSystem system) async => _unitSystem = system;

  @override
  Future<bool> loadOnboardingCompleted() async => _onboardingCompleted;

  @override
  Future<void> saveOnboardingCompleted(bool completed) async =>
      _onboardingCompleted = completed;

  @override
  Future<Set<String>> loadSavedCategories() async =>
      Set.of(_savedCategories);

  @override
  Future<void> saveSavedCategories(Set<String> categories) async =>
      _savedCategories = Set.of(categories);

  @override
  Future<List<String>> loadRecentSearches() async =>
      List.of(_recentSearches);

  @override
  Future<void> saveRecentSearches(List<String> queries) async =>
      _recentSearches = List.of(queries);

  @override
  Future<Set<String>> loadBookmarks() async => Set.of(_bookmarks);

  @override
  Future<void> saveBookmarks(Set<String> ids) async =>
      _bookmarks = Set.of(ids);

  @override
  Future<List<SavedCollection>> loadCollections() async =>
      List.of(_collections);

  @override
  Future<void> saveCollections(List<SavedCollection> collections) async =>
      _collections = List.of(collections);

  @override
  Future<String> loadDisplayName() async => _displayName;

  @override
  Future<void> saveDisplayName(String name) async => _displayName = name;

  @override
  Future<String> loadLearnerRole() async => _learnerRole;

  @override
  Future<void> saveLearnerRole(String role) async => _learnerRole = role;

  @override
  Future<String> loadAccentTheme() async => _accentTheme;

  @override
  Future<void> saveAccentTheme(String themeId) async => _accentTheme = themeId;

  @override
  Future<String> loadLanguageCode() async => _languageCode;

  @override
  Future<void> saveLanguageCode(String code) async => _languageCode = code;
}

void main() {
  testWidgets('MEASORA app shell renders 5-tab bottom navigation',
      (tester) async {
    final controller = MeasoraController(
      storage: _InMemoryStorageService(onboardingCompleted: true),
    );
    await tester.pumpWidget(
      MeasoraApp(
        controller: controller,
        showSplash: false,
        showOnboarding: false,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('MEASORA'), findsOneWidget);
    expect(find.byType(MeasoraLogo), findsOneWidget);
    expect(find.text('FEATURED MEASUREMENT'), findsOneWidget);
    expect(find.text('Daily discoveries'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.byTooltip('Global Search'));
    await tester.pumpAndSettle();
    expect(find.text('SAVED CATEGORIES'), findsOneWidget);
    expect(find.text('SUGGESTIONS'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Profile & Settings'), findsOneWidget);
    expect(find.text('Accent Theme'), findsOneWidget);
    expect(find.text('Royal & Gold'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Compare'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Saved'), findsOneWidget);

    await tester.tap(find.text('Explore'));
    await tester.pumpAndSettle();
    expect(find.text('Indian Measurement Library'), findsOneWidget);
    expect(find.text('Regional Explorer'), findsOneWidget);
    expect(find.text('Angula'), findsOneWidget);

    await tester.tap(find.text('Regional Explorer'));
    await tester.pumpAndSettle();
    expect(find.text('TAMIL NADU & INDIA'), findsOneWidget);
    expect(find.text('Regional Measurement Heritage'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Angula'));
    await tester.pumpAndSettle();
    expect(find.text('Origin & Etymology'), findsOneWidget);
    expect(find.text('Traditional & Modern Uses'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('History & Context'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('History & Context'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Examples & Conversions'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Examples & Conversions'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Compare'));
    await tester.pumpAndSettle();
    expect(find.text('CONVERTED RESULT'), findsOneWidget);
    expect(find.text('Traditional → Modern'), findsOneWidget);

    await tester.tap(find.text('Compare').first);
    await tester.pumpAndSettle();
    expect(find.text('COMPARISON SUMMARY'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Live visual scale'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Live visual scale'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('VISUAL BENCHMARKS'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('VISUAL BENCHMARKS'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('VISUAL LEARNING HUB'), findsOneWidget);
    expect(find.text('Learning Dashboard'), findsOneWidget);
    expect(find.text('Historical Instrument Lab'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -350));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('From Angula to Yojana'), findsOneWidget);

    await tester.drag(find.byType(ListView).last, const Offset(0, 350));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Learning Dashboard'));
    await tester.pumpAndSettle();
    expect(find.text('YOUR JOURNEY'), findsOneWidget);
    expect(find.text('Mastery by Discipline'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -500));
    await tester.pumpAndSettle();
    expect(find.text('Achievements'), findsOneWidget);
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Historical Instrument Lab'));
    await tester.pumpAndSettle();
    expect(find.text('INTERACTIVE SIMULATIONS'), findsOneWidget);
    expect(find.text('Ghatika-Yantra (Sinking Bowl)'), findsOneWidget);
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Knowledge Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('INTERACTIVE QUIZ'), findsOneWidget);
    await tester.tap(find.text('Beginner'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 4'), findsOneWidget);
    await tester.tap(find.text('Angula'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Cultural Stories'));
    await tester.pumpAndSettle();
    expect(find.text('HERITAGE ANTHOLOGY'), findsOneWidget);
    await tester.tap(find.text('The Temple Granary of Thanjavur'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('KEY TAKEAWAY'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('KEY TAKEAWAY'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();
    expect(find.text('No saved measurements'), findsOneWidget);
    expect(find.text('Bookmarks'), findsOneWidget);
    expect(find.text('Collections'), findsOneWidget);

    await tester.tap(find.text('Bookmarks'));
    await tester.pumpAndSettle();
    expect(find.text('Angula'), findsOneWidget);

    await tester.tap(find.text('Collections'));
    await tester.pumpAndSettle();
    expect(find.text('Tamil Nadu Heritage'), findsOneWidget);
  });

  testWidgets('Onboarding displays animated slides and transitions to shell',
      (tester) async {
    final controller = MeasoraController(
      storage: _InMemoryStorageService(onboardingCompleted: false),
    );
    await tester.pumpWidget(
      MeasoraApp(controller: controller, showSplash: false),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('PRECISION FIRST'), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('SMART INSIGHTS'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('OFFLINE LIBRARY'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('Splash screen displays branding and transitions to shell',
      (tester) async {
    final controller = MeasoraController(
      storage: _InMemoryStorageService(onboardingCompleted: true),
    );
    await tester.pumpWidget(MeasoraApp(controller: controller));

    expect(find.text('MEASORA'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1700));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
  });

  test('MeasoraController adds, deletes, and updates preferences', () async {
    final controller = MeasoraController(storage: _InMemoryStorageService());
    await controller.initialize();

    final record = MeasurementRecord(
      id: '1',
      title: 'Room width',
      category: 'Length',
      primaryValue: 4.5,
      primaryUnit: 'm',
      createdAt: DateTime(2026, 12, 31),
    );

    await controller.addRecord(record);
    expect(controller.records.length, 1);

    await controller.setUnitSystem(UnitSystem.imperial);
    expect(controller.unitSystem, UnitSystem.imperial);

    await controller.setThemeMode(ThemeMode.dark);
    expect(controller.themeMode, ThemeMode.dark);

    await controller.completeOnboarding();
    expect(controller.hasCompletedOnboarding, isTrue);

    await controller.toggleBookmark('Kalam');
    expect(controller.isBookmarked('Kalam'), isTrue);

    await controller.createCollection('My Study List', 'Saved for review');
    expect(controller.collections.any((c) => c.name == 'My Study List'), isTrue);

    await controller.setDisplayName('Deepak');
    expect(controller.displayName, 'Deepak');

    await controller.setAccentTheme('emerald');
    expect(controller.accentThemeId, 'emerald');

    await controller.setLanguageCode('ta');
    expect(controller.languageCode, 'ta');
    expect(AppStrings.of('ta').navHome, 'முகப்பு');
    expect(AppStrings.of('en').navHome, 'Home');

    await controller.deleteRecord('1');
    expect(controller.records, isEmpty);
  });

  test('Formatters validates positive numbers and formats cleanly', () {
    expect(Formatters.number(12.0), '12');
    expect(Formatters.number(12.345), '12.35');
    expect(Formatters.positiveNumberValidator(''), isNotNull);
    expect(Formatters.positiveNumberValidator('-3'), isNotNull);
    expect(Formatters.positiveNumberValidator('5.5'), isNull);
  });

  test('ConversionCatalog converts traditional Indian units accurately', () {
    final ground = ConversionCatalog.traditionalUnits[IndianUnitCategory.area]!
        .firstWhere((u) => u.symbol == 'ground');
    final sqFt = ConversionCatalog.modernUnits[IndianUnitCategory.area]!
        .firstWhere((u) => u.symbol == 'sq ft');
    final result = ConversionCatalog.convert(value: 1, from: ground, to: sqFt);
    expect(result, closeTo(2400, 1.0));

    final ghati = ConversionCatalog.traditionalUnits[IndianUnitCategory.time]!
        .firstWhere((u) => u.symbol == 'ghati');
    final minutes = ConversionCatalog.modernUnits[IndianUnitCategory.time]!
        .firstWhere((u) => u.symbol == 'min');
    expect(
      ConversionCatalog.convert(value: 2.5, from: ghati, to: minutes),
      closeTo(60, 0.01),
    );
  });

  testWidgets('OfflineLibraryScreen displays bundled packs and cache info',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: OfflineLibraryScreen(service: null),
      ),
    );
    expect(find.text('100% OFFLINE READY'), findsOneWidget);
    expect(find.text('Indian Measurement Library'), findsOneWidget);
    expect(find.text('Cultural Stories & Artwork'), findsOneWidget);
    expect(find.text('Infographics & Diagrams'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Historical Instrument Models'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Historical Instrument Models'), findsOneWidget);
    expect(OfflinePackService.catalog.length, 4);
  });

  testWidgets('DailyDiscoveriesScreen shows fact of the day and reminders',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DailyDiscoveriesScreen()),
    );
    expect(find.text('Learning Reminders'), findsOneWidget);
    expect(find.text('INTERESTING FACTS'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('FEATURED DISCOVERIES'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('FEATURED DISCOVERIES'), findsOneWidget);

    final fact = DiscoveryCatalog.dailyFactForDate(DateTime(2026, 12, 31));
    expect(fact.headline, isNotEmpty);

    const prefs = LearningReminderPrefs(
      enabled: true,
      hour: 19,
      minute: 30,
      topicFocus: 'Mixed',
    );
    expect(prefs.formattedTime, '7:30 PM');
  });

  testWidgets('ContentManagerScreen renders structured baseline entries',
      (tester) async {
    final baseline = ContentManagerService.baselineEntries();
    expect(baseline.length, greaterThanOrEqualTo(25));

    final sample = baseline.first.toJson();
    final roundTrip = ContentEntry.fromJson(sample);
    expect(roundTrip.id, baseline.first.id);
    expect(roundTrip.status, ContentStatus.published);

    await tester.pumpWidget(
      const MaterialApp(home: ContentManagerScreen()),
    );
    expect(find.text('Content Manager'), findsOneWidget);
    expect(find.text('Add Entry'), findsOneWidget);
    expect(find.text('Published'), findsWidgets);
  });
}
