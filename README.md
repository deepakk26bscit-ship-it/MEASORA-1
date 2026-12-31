# MEASORA

> **Platform:** Android (Flutter & Dart)  
> **Package ID:** `com.measora.app`  
> **Version:** `v1.0.0`  
> **Languages:** English (`en`) & Tamil (`தமிழ்` / `ta`)  
> **Status:** Complete Source Code Ready — Release APK/AAB Build Script Included

---

## Description

**MEASORA** is an offline-first Android application celebrating and preserving traditional Indian measurement systems alongside modern SI and Imperial units. Crafted with a luxury **Royal Purple, Deep Indigo, Warm Cream, and Burnished Gold** design system (plus customizable **Emerald** and **Sapphire** accent themes), MEASORA unites an interactive unit library, regional heritage explorer, traditional-to-modern converter, visual comparisons, animated infographics, historical instrument simulations, quizzes, illustrated cultural stories, global search, bookmarks & collections, learning progress dashboard, offline pack management, and a structured CMS.

---

## Key Features

- **Unique Logo, Custom App Icon & Splash Screen**: Swiss-geometric caliper "M" icon (`assets/icon.png`), procedural vector `MeasoraLogo`, native Android launch gradient, and animated `SplashScreen`.
- **Premium Multi-Theme UI**: Material 3 light & dark themes with selectable **Royal & Gold**, **Emerald**, and **Sapphire** accent palettes and refined modern typography.
- **Smooth 5-Tab Bottom Navigation**: Swipeable `PageView` shell with **Home, Explore, Compare, Learn, and Saved**.
- **Animated Onboarding**: 3 illustrated slides with educational tips, swipe transitions, persistence, and **Replay onboarding** in Settings.
- **Home Dashboard**: **Featured Measurement** spotlight (*Golden Ratio*), **Daily Discoveries** carousel, quick metrics, and recent activity.
- **Traditional Indian Measurement Library**: **19 curated units** across *Length, Area, Volume, Weight,* and *Time* with live search and category chips.
- **Detailed Unit Pages**: Dedicated pages detailing *Origin & Etymology, Traditional & Modern Uses, History & Context,* and *Examples & Conversions*.
- **Regional Explorer**: Highlights living heritage across **Tamil Nadu** *(spotlight)*, *Kerala, Maharashtra & Deccan, North & Central India,* and *East India (Bengal)*.
- **Interactive Traditional ↔ Modern Converter**: Live bidirectional conversion across all 5 disciplines with swap direction, formula readout, and save-to-records.
- **Visual Comparisons**: Animated dual-bar charts comparing single-unit scale, live user values, and iconic *Traditional vs. Modern* benchmarks.
- **Infographics & Diagrams**: Animated *Angula → Yojana* scale ladder, nested land area comparison (*Cent / Guntha / Ground / Bigha*), and rotating *8-Prahara / 60-Ghati* solar wheel.
- **Historical Instrument Lab**: Interactive *Ghatika-Yantra* sinking water clock, *Angula → Hasta* caliper, and tilting brass *Tulā* balance scale.
- **Educational Quizzes**: 3 difficulty levels (*Beginner, Intermediate, Master*) with 12 questions, live score, progress bar, instant feedback, and rank summary.
- **Illustrated Cultural Stories**: 4 heritage stories paired with custom vector artwork and comfortable reader views.
- **Global Search**: Unified live search across units, regions, stories, and saved records with suggestions, recent history, and pinned categories.
- **Bookmarks & Personalized Collections**: Pin favorite units and organize discoveries into custom collections inside the **Saved** tab.
- **Learning Dashboard**: Animated overall mastery ring, discipline progress bars, and 6 dynamic achievements.
- **Offline Library & Vector Artwork**: Bundled offline packs (`OfflinePackService`) ensuring every diagram, story, and simulation works without internet.
- **Daily Discoveries & Learning Reminders**: Deterministic daily Fact of the Day rotation and optional scheduled reminder preferences.
- **Profile & Settings**: Editable display name/bio, live stats, language switcher, accent palettes, appearance mode, and unit system.
- **Complete Tamil & English Support**: Instant switching between `English` and `தமிழ்` via `AppStrings` persisted offline.
- **Structured Content Manager (CMS)**: Create, edit, version (`v1 → v2`), filter, reset, and export educational entries as JSON.
- **Android Performance Optimizations**: `RepaintBoundary` isolation on all animated/vector `CustomPaint` widgets, keyed dropdowns, and safe status-listener animation loops.

---

## Project Structure (`Source-Code/lib/`)

```text
Source-Code/lib/
├── core/
│   ├── constants/app_constants.dart
│   ├── l10n/app_strings.dart
│   └── result/app_result.dart
├── models/
│   ├── content_entry.dart
│   ├── conversion_rates.dart
│   ├── cultural_story.dart
│   ├── discovery_item.dart
│   ├── indian_unit_system.dart
│   ├── measurement_record.dart
│   ├── quiz_question.dart
│   ├── regional_showcase.dart
│   └── saved_collection.dart
├── providers/
│   └── measora_controller.dart
├── routes/
│   └── app_routes.dart
├── screens/
│   ├── compare_screen.dart
│   ├── content_manager_screen.dart
│   ├── cultural_stories_screen.dart
│   ├── daily_discoveries_screen.dart
│   ├── dashboard_screen.dart
│   ├── explore_screen.dart
│   ├── global_search_screen.dart
│   ├── history_screen.dart
│   ├── instrument_lab_screen.dart
│   ├── learn_screen.dart
│   ├── learning_dashboard_screen.dart
│   ├── measure_screen.dart
│   ├── offline_library_screen.dart
│   ├── onboarding_screen.dart
│   ├── quiz_screen.dart
│   ├── regional_explorer_screen.dart
│   ├── settings_screen.dart
│   ├── splash_screen.dart
│   └── unit_detail_screen.dart
├── services/
│   ├── content_manager_service.dart
│   ├── learning_reminder_service.dart
│   ├── local_storage_service.dart
│   └── offline_pack_service.dart
├── theme/
│   ├── app_theme.dart
│   └── brand_identity.dart
├── utils/
│   └── formatters.dart
├── widgets/
│   ├── empty_state_view.dart
│   ├── instrument_simulations.dart
│   ├── measora_logo.dart
│   ├── metric_tile.dart
│   ├── onboarding_illustrations.dart
│   ├── progress_charts.dart
│   ├── section_card.dart
│   ├── story_illustration.dart
│   ├── visual_comparison_card.dart
│   └── visual_diagrams.dart
├── app.dart
└── main.dart
```

---

## Build Production APK & AAB

On a machine with Flutter SDK, Dart SDK, JDK 17, and Android SDK installed:

```powershell
cd Source-Code
.\build_release.ps1
```

Or run manually:

```powershell
cd Source-Code
flutter pub get
dart run flutter_launcher_icons
flutter analyze
flutter test
flutter build apk --release
flutter build appbundle --release
```

Expected outputs in `apk/`:
- `apk/measora-1.0.0.apk`
- `apk/measora-1.0.0.aab`

> **Note:** On the build environment used to author this repository, Flutter/Dart/Java/Android SDK were not installed, so release binaries (`.apk` / `.aab`) could not be compiled directly here. Run `Source-Code/build_release.ps1` on any Flutter-enabled workstation (or CI runner) to produce the signed binaries.

---

## Changelog

Every milestone is tracked via the two-commit progression workflow in [CHANGELOG.md](CHANGELOG.md).
