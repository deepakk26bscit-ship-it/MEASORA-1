# Build production-ready MEASORA APK and AAB and copy them to ..\apk\
$ErrorActionPreference = "Stop"

Write-Host "==> Checking Flutter SDK..." -ForegroundColor Cyan
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) {
    throw "Flutter SDK is not installed or not on PATH. Install Flutter + Android SDK first."
}

Write-Host "==> Fetching dependencies..." -ForegroundColor Cyan
flutter pub get

if (Test-Path "..\assets\icon.png") {
    Write-Host "==> Generating Android launcher icons from assets\icon.png..." -ForegroundColor Cyan
    dart run flutter_launcher_icons
}

Write-Host "==> Running static analysis & tests..." -ForegroundColor Cyan
flutter analyze
flutter test

Write-Host "==> Building release APK..." -ForegroundColor Cyan
flutter build apk --release

Write-Host "==> Building release AAB..." -ForegroundColor Cyan
flutter build appbundle --release

$apkOut = "..\apk\measora-1.0.0.apk"
$aabOut = "..\apk\measora-1.0.0.aab"

Copy-Item -Force ".\build\app\outputs\flutter-apk\app-release.apk" $apkOut
Copy-Item -Force ".\build\app\outputs\bundle\release\app-release.aab" $aabOut

Write-Host "==> Release artifacts ready:" -ForegroundColor Green
Get-Item $apkOut, $aabOut | Select-Object Name, Length, LastWriteTime | Format-Table -AutoSize
