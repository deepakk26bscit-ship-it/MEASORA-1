/// Supported application languages in MEASORA.
enum AppLanguage {
  english('en', 'English'),
  tamil('ta', 'தமிழ்');

  const AppLanguage(this.code, this.nativeName);

  final String code;
  final String nativeName;

  static AppLanguage fromCode(String code) {
    return code == 'ta' ? AppLanguage.tamil : AppLanguage.english;
  }
}

/// Complete offline localization strings for English (`en`) and Tamil (`ta`).
class AppStrings {
  const AppStrings._(this.language);

  final AppLanguage language;

  bool get isTamil => language == AppLanguage.tamil;

  static AppStrings of(String code) => AppStrings._(AppLanguage.fromCode(code));

  // Brand
  String get appTagline => isTamil
      ? 'துல்லியமாக அளவிடு. தெளிவாகத் திட்டமிடு.'
      : 'Measure with precision. Plan with clarity.';

  // Bottom navigation
  String get navHome => isTamil ? 'முகப்பு' : 'Home';
  String get navExplore => isTamil ? 'ஆராய்' : 'Explore';
  String get navCompare => isTamil ? 'ஒப்பிடு' : 'Compare';
  String get navLearn => isTamil ? 'கற்க' : 'Learn';
  String get navSaved => isTamil ? 'சேமிப்பு' : 'Saved';

  // Home dashboard
  String get featuredMeasurement =>
      isTamil ? 'சிறப்பு அளவீடு' : 'FEATURED MEASUREMENT';
  String get newMeasurement => isTamil ? 'புதிய அளவீடு' : 'New measurement';
  String get savedRecords => isTamil ? 'சேமித்த பதிவுகள்' : 'Saved records';
  String get unitSystem => isTamil ? 'அலகு முறை' : 'Unit system';
  String get dailyDiscoveries =>
      isTamil ? 'தினசரி கண்டுபிடிப்புகள்' : 'Daily discoveries';
  String get seeAll => isTamil ? 'அனைத்தும்' : 'See all';
  String get recentActivity => isTamil ? 'சமீபத்திய செயல்பாடு' : 'Recent activity';
  String get viewAll => isTamil ? 'முழுவதும்' : 'View all';
  String get noMeasurementsHome => isTamil
      ? 'இன்னும் அளவீடுகள் சேமிக்கப்படவில்லை. முதல் பதிவை சேர்க்க தட்டவும்.'
      : 'No measurements saved yet. Tap to record your first entry.';

  // Explore
  String get exploreTitle => isTamil ? 'ஆராய்' : 'Explore';
  String get indianLibraryTitle =>
      isTamil ? 'இந்திய அளவீட்டு நூலகம்' : 'Indian Measurement Library';
  String get regionalExplorer =>
      isTamil ? 'பிராந்திய ஆய்வு' : 'Regional Explorer';
  String get regionalExplorerSub => isTamil
      ? 'தமிழ்நாடு மற்றும் இந்திய பாரம்பரிய அலகுகள்'
      : 'Tamil Nadu & pan-India heritage units';
  String get searchHint => isTamil
      ? 'அலகுகள், பகுதிகள் அல்லது எழுத்துகளைத் தேடு…'
      : 'Search units, regions, or scripts…';
  String get all => isTamil ? 'அனைத்தும்' : 'All';

  // Compare & Convert
  String get compareTitle => isTamil ? 'ஒப்பிடு & மாற்று' : 'Compare & Convert';
  String get convertTab => isTamil ? 'மாற்று' : 'Convert';
  String get compareTab => isTamil ? 'ஒப்பிடு' : 'Compare';
  String get convertedResult =>
      isTamil ? 'மாற்றப்பட்ட முடிவு' : 'CONVERTED RESULT';
  String get saveConversion => isTamil ? 'மாற்றத்தைச் சேமி' : 'Save conversion';
  String get comparisonSummary =>
      isTamil ? 'ஒப்பீட்டுச் சுருக்கம்' : 'COMPARISON SUMMARY';

  // Learn
  String get learnTitle => isTamil ? 'கற்க' : 'Learn';
  String get visualLearningHub =>
      isTamil ? 'காட்சி கற்றல் மையம்' : 'VISUAL LEARNING HUB';
  String get learningDashboard =>
      isTamil ? 'கற்றல் பலகை' : 'Learning Dashboard';
  String get instrumentLab =>
      isTamil ? 'வரலாற்று கருவி ஆய்வகம்' : 'Historical Instrument Lab';
  String get knowledgeQuiz => isTamil ? 'அறிவு வினாடி வினா' : 'Knowledge Quiz';
  String get culturalStories => isTamil ? 'பண்பாட்டுக் கதைகள்' : 'Cultural Stories';

  // Saved
  String get savedTitle => isTamil ? 'சேமிப்பு' : 'Saved';
  String get recordsTab => isTamil ? 'பதிவுகள்' : 'Records';
  String get bookmarksTab => isTamil ? 'புக்மார்க்குகள்' : 'Bookmarks';
  String get collectionsTab => isTamil ? 'தொகுப்புகள்' : 'Collections';
  String get noSavedMeasurements =>
      isTamil ? 'சேமித்த அளவீடுகள் இல்லை' : 'No saved measurements';
  String get newCollection => isTamil ? 'புதிய தொகுப்பு' : 'New collection';

  // Profile & Settings
  String get profileSettingsTitle =>
      isTamil ? 'சுயவிவரம் & அமைப்புகள்' : 'Profile & Settings';
  String get languageTitle => isTamil ? 'மொழி / Language' : 'Language';
  String get accentTheme => isTamil ? 'நிறத் தீம்' : 'Accent Theme';
  String get appearance => isTamil ? 'தோற்றம்' : 'Appearance';
  String get systemTheme => isTamil ? 'கணினி' : 'System';
  String get lightTheme => isTamil ? 'வெளிச்சம்' : 'Light';
  String get darkTheme => isTamil ? 'இருள்' : 'Dark';
  String get metricLabel => isTamil ? 'மெட்ரிக்' : 'Metric';
  String get imperialLabel => isTamil ? 'இம்பீரியல்' : 'Imperial';
  String get remindersRow =>
      isTamil ? 'தினசரி தகவல்கள் & நினைவூட்டல்கள்' : 'Daily facts & learning reminders';
  String get offlineRow =>
      isTamil ? 'ஆஃப்லைன் நூலகம் & ஓவியங்கள்' : 'Offline library & illustrations';
  String get replayOnboarding =>
      isTamil ? 'அறிமுகச் சுற்றை மீண்டும் காண்க' : 'Replay onboarding';
  String get editProfile => isTamil ? 'சுயவிவரத்தைத் திருத்து' : 'Edit Profile';
  String get save => isTamil ? 'சேமி' : 'Save';
  String get cancel => isTamil ? 'ரத்து' : 'Cancel';
  String get bookmarksLabel => isTamil ? 'புக்மார்க்குகள்' : 'Bookmarks';
  String get collectionsLabel => isTamil ? 'தொகுப்புகள்' : 'Collections';
  String get recordsLabel => isTamil ? 'பதிவுகள்' : 'Records';
}
