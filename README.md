# MEASORA

> **App Name:** MEASORA  
> **App / Package ID:** `com.measora.app`  
> **Platform:** Android (Flutter & Dart)  
> **Version:** `v1.0.0` (`1.0.0+1`)  
> **Languages:** English (`en`) & Tamil (`தமிழ்` / `ta`)  
> **Release APK:** [`apk/measora-1.0.0.apk`](apk/measora-1.0.0.apk) (`51.30 MB`)  
> **Status:** Completed — Verified (`0` analyzer issues, `9/9` tests passed, release APK built)

---

## Description

**MEASORA** is an offline-first Android application celebrating and preserving traditional Indian measurement systems alongside modern SI and Imperial units. Crafted with a luxury **Royal Purple, Deep Indigo, Warm Cream, and Burnished Gold** design system (plus customizable **Emerald** and **Sapphire** accent palettes), MEASORA unites an organized unit library, Tamil Nadu & pan-India regional explorer, bidirectional traditional-to-modern converter, animated visual comparisons, infographics, interactive historical instrument simulations, quizzes, illustrated cultural stories, global search, bookmarks & personalized collections, learning progress dashboard, offline pack management, and a structured offline CMS — all working seamlessly without internet access.

---

## Target End Users

| End User Group | How MEASORA Helps Them |
|---|---|
| **Students & Educators** | Interactive diagrams, cultural stories, instrument simulations, and leveled quizzes make historical math, science, and heritage units engaging and easy to grasp. |
| **Homeowners, Builders & Land Buyers** | Quickly convert and compare regional land units such as *Cent*, *Ground*, *Guntha*, and *Bigha* into square feet, square meters, or acres. |
| **Jewelers, Artisans & Traditional Merchants** | Reference historical weight and volume units (*Ratti*, *Tola*, *Seer*, *Maund*, *Padi*, *Marakkal*) with exact modern equivalents and a live Tulā balance simulation. |
| **Tamil & Indian Heritage Enthusiasts** | Explore Sangam, Chola, and pan-Indian measurement traditions with bilingual **Tamil (`தமிழ்`) and English** language support. |
| **Field & Offline Learners** | All data, vector illustrations, and calculations run 100% locally via `SharedPreferences`, requiring no login or mobile data. |

---

## Explanation (How MEASORA Works)

MEASORA bridges classical knowledge and everyday practicality through four cohesive layers:

1. **Knowledge & Cultural Layer** — Presents 19 traditional Indian units across *Length*, *Area*, *Volume*, *Weight*, and *Time* with origins, etymology, traditional/modern uses, historical context, real-world examples, regional profiles (with **Tamil Nadu** spotlighted), and illustrated short stories.
2. **Interactive Practice Layer** — Turns passive reading into hands-on learning with a real-time **Traditional ↔ Modern converter**, side-by-side proportional bar comparisons, an **Angula → Hasta** caliper, a sinking **Ghatika-Yantra** water clock, a tilting **Tulā** brass balance scale, and 3-tier quizzes with instant feedback.
3. **Personalization & Progress Layer** — Tracks bookmarks, custom collections, saved measurement records, pinned categories, recent searches, daily Facts of the Day, optional reminder schedules, bilingual **Tamil / English** strings, profile info, and selectable **Royal & Gold / Emerald / Sapphire** themes.
4. **Offline-First Clean Architecture** — Built with strict separation of concerns (`core/`, `models/`, `providers/`, `routes/`, `screens/`, `services/`, `theme/`, `utils/`, `widgets/`). State is managed via `ChangeNotifier` (`MeasoraController`) and persisted locally via `SharedPreferences`. All artwork and diagrams are crisp procedural `CustomPaint` vectors wrapped in `RepaintBoundary` for smooth rendering on Android devices.

---

## Features

- **Unique Logo, Custom App Icon & Splash Screen**: Swiss-geometric caliper "M" icon (`assets/icon.png`), native Android adaptive icons, vector `MeasoraLogo`, and animated `SplashScreen`.
- **Premium Multi-Theme UI**: Material 3 light & dark themes with **Royal & Gold**, **Emerald**, and **Sapphire** accent palettes and high-contrast typography.
- **Smooth 5-Tab Bottom Navigation**: Swipeable `PageView` shell featuring **Home, Explore, Compare, Learn, and Saved**.
- **Animated Onboarding**: 3 illustrated slides with educational facts, persistence, and **Replay onboarding** in Settings.
- **Home Dashboard**: **Featured Measurement** spotlight (*Golden Ratio*), **Daily Discoveries** carousel, quick stats, and recent activity.
- **Traditional Indian Measurement Library**: **19 curated units** across *Length, Area, Volume, Weight,* and *Time* with live search and category chips.
- **Detailed Unit Pages**: Dedicated views for *Origin & Etymology, Traditional & Modern Uses, History & Context,* and *Examples & Conversions* with bookmark & collection actions.
- **Regional Explorer**: Heritage showcases for **Tamil Nadu** *(spotlight)*, *Kerala, Maharashtra & Deccan, North & Central India,* and *East India (Bengal)*.
- **Interactive Traditional ↔ Modern Converter**: Bidirectional conversion with category chips, swap direction, unit ratio formula, and save-to-records.
- **Visual Comparisons**: Animated dual-bar charts comparing single-unit scale, live user values, and iconic *Traditional vs. Modern* benchmarks.
- **Infographics & Diagrams**: Animated *Angula → Yojana* scale ladder, nested land area comparison, and rotating *8-Prahara / 60-Ghati* solar wheel.
- **Historical Instrument Lab**: Interactive *Ghatika-Yantra* water clock, *Angula → Hasta* caliper, and brass *Tulā* balance scale.
- **Educational Quizzes**: 3 difficulty tiers (*Beginner, Intermediate, Master*) with 12 questions, live score, instant feedback, and rank summary.
- **Illustrated Cultural Stories**: 4 heritage reads paired with custom vector artwork and focused reading views.
- **Global Search**: Unified live search across units, regions, stories, and saved records with suggestions, recent history, and pinned categories.
- **Bookmarks & Personalized Collections**: Organize favorite discoveries into custom collections inside the **Saved** tab.
- **Learning Dashboard**: Animated overall mastery ring, discipline progress bars, and 6 dynamic achievements.
- **Offline Library & Vector Artwork**: Bundled offline packs (`OfflinePackService`) guaranteeing full offline availability.
- **Daily Discoveries & Learning Reminders**: Deterministic daily Fact of the Day rotation and optional daily reminder preferences.
- **Profile & Settings**: Editable display name/bio, live counts, language switcher, accent palettes, appearance mode, and unit system.
- **Complete Tamil & English Support**: Instant offline switching between `English` and `தமிழ்` via `AppStrings`.
- **Structured Content Manager (CMS)**: Create, edit, version (`v1 → v2`), filter, reset, and export educational entries as JSON.
- **Android Performance Optimizations**: `RepaintBoundary` isolation on all animated/vector `CustomPaint` widgets, keyed dropdowns, and status-listener animation loops.

---

## App & User Workflow

```mermaid
flowchart LR
    A["Splash Screen\n(Brand Reveal)"] --> B["Onboarding\n(3 Animated Slides)"]
    B --> C["Home Dashboard\n(Featured & Daily Discoveries)"]
    C --> D["Explore\n(19-Unit Library & Regional Heritage)"]
    C --> E["Compare & Convert\n(Traditional <-> Modern + Visual Bars)"]
    C --> F["Learn Hub\n(Infographics, Lab, Quiz & Stories)"]
    C --> G["Saved\n(Records, Bookmarks & Collections)"]
    D --> H["Unit Detail Page\n(Origin, Uses, History, Examples)"]
    H --> G
    C --> I["Global Search\n(Units, Regions, Stories & Saved)"]
    C --> J["Profile & Settings\n(EN/TA, Themes, Reminders, Offline, CMS)"]
```

### Typical End-to-End User Flow
1. **Launch & Onboard** — Opens with the animated branded splash screen, followed by a 3-slide educational onboarding tour (persisted so returning users jump straight to Home).
2. **Discover on Home** — Explore the daily **Featured Measurement**, swipe through **Daily Discoveries**, check **Global Search**, or open **Profile & Settings**.
3. **Explore & Read** — Browse or filter the 19-unit **Indian Measurement Library** or **Regional Explorer (Tamil Nadu & India)**, then open any **Unit Detail Page** to study origins, uses, history, and examples and bookmark or add it to a collection.
4. **Convert & Compare** — Switch to the **Compare** tab to convert traditional units to modern SI/Imperial units (or vice versa), inspect proportional visual bars, and save conversions to **Records**.
5. **Practice & Track Mastery** — Open the **Learn** tab to explore animated infographics, experiment in the **Historical Instrument Lab**, read **Cultural Stories**, complete **Knowledge Quizzes**, and track badges in the **Learning Dashboard**.
6. **Customize & Work Offline** — In **Profile & Settings**, switch between **English** and **தமிழ்**, pick an accent theme, schedule optional daily reminders, verify offline packs, or manage/export educational entries in the **Content Manager (CMS)**.

---

## Verification & Release APK

| Check | Command | Result |
|---|---|---|
| **Static Analysis** | `flutter analyze` | `PASS` — `0 issues found` |
| **Unit & Widget Tests** | `flutter test` | `PASS` — `9/9 tests passed` |
| **Launcher Icons** | `dart run flutter_launcher_icons` | `PASS` — Adaptive & legacy Android icons generated |
| **Release APK Build** | `flutter build apk --release` | `PASS` — `apk/measora-1.0.0.apk` (`51.30 MB`) |

Install directly on a connected Android device:

```powershell
adb install -r apk\measora-1.0.0.apk
```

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

On a Windows machine with Flutter, Dart, JDK 17, and Android SDK installed:

```powershell
cd Source-Code
.\build_release.ps1
```

---

## Changelog

Every milestone is tracked via the two-commit progression workflow in [CHANGELOG.md](CHANGELOG.md).
