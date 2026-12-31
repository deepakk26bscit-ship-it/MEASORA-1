# MEASORA

> **Platform:** Android (Flutter & Dart)  
> **Package ID:** `com.measora.app`  
> **Version:** `v1.0.0`  
> **Status:** Project Setup Complete (In Progress)

---

## Description

MEASORA is an offline-first Android measurement and planning application built with Flutter, Dart, and Material 3.  
It is structured with clean architecture, reusable UI components, and maintainable state management so future measurement tools and workflows can be added cleanly.

---

## Architecture Overview (`Source-Code/lib/`)

```text
Source-Code/lib/
├── core/
│   ├── constants/app_constants.dart      # App metadata & storage keys
│   └── result/app_result.dart            # Typed AppSuccess / AppFailure wrapper
├── models/
│   └── measurement_record.dart           # MeasurementRecord model & UnitSystem enum
├── providers/
│   └── measora_controller.dart           # ChangeNotifier app state controller
├── routes/
│   └── app_routes.dart                   # Typed navigation tabs & route metadata
├── screens/
│   ├── dashboard_screen.dart             # Overview, quick metrics & recent activity
│   ├── measure_screen.dart               # Measurement entry form with validation
│   ├── history_screen.dart               # Saved measurements list & delete/clear actions
│   └── settings_screen.dart              # Unit system & theme mode controls
├── services/
│   └── local_storage_service.dart        # Offline-first SharedPreferences storage
├── theme/
│   └── app_theme.dart                    # Material 3 light & dark themes
├── utils/
│   └── formatters.dart                   # Number, date & input validation helpers
├── widgets/
│   ├── empty_state_view.dart             # Reusable empty state component
│   ├── metric_tile.dart                  # Reusable dashboard metric tile
│   └── section_card.dart                 # Reusable Material 3 card wrapper
├── app.dart                              # Root MeasoraApp widget & bottom navigation
└── main.dart                             # Application entry point
```

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`material_ui`, light & dark themes) |
| **State Management** | `ChangeNotifier` + `ListenableBuilder` |
| **Local Storage** | `shared_preferences` (offline-first abstraction) |
| **Testing** | `flutter_test`, `flutter_lints` |
| **Version Control** | Git, GitHub (`commit-progression-changelog-builder` workflow) |

---

## Getting Started

```bash
cd Source-Code
flutter pub get
flutter analyze
flutter test
flutter run
```

To build a release APK:

```bash
cd Source-Code
flutter build apk --release
```

---

## Changelog

Progression history is maintained in [CHANGELOG.md](CHANGELOG.md).
