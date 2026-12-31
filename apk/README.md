# apk/

Release APK and AAB outputs are placed here after running the Flutter release build. Generated binaries are not committed to Git unless explicitly requested.

## One-Command Build (Windows PowerShell)

```powershell
cd ..\Source-Code
.\build_release.ps1
```

## Manual Commands

```powershell
cd ..\Source-Code
flutter pub get
dart run flutter_launcher_icons
flutter build apk --release
flutter build appbundle --release

Copy-Item .\build\app\outputs\flutter-apk\app-release.apk ..\apk\measora-1.0.0.apk
Copy-Item .\build\app\outputs\bundle\release\app-release.aab ..\apk\measora-1.0.0.aab
```

Install the APK on a connected Android device:

```powershell
adb install -r ..\apk\measora-1.0.0.apk
```

> Release builds currently use Flutter's debug signing config in `Source-Code/android/app/build.gradle.kts`. Configure a production upload keystore before publishing to Google Play.
