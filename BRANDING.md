# MEASORA Brand Identity

## Logo Concept
The **MEASORA** monogram is an abstract geometric **M** constructed from precision caliper/ruler strokes:
- **Outer uprights & apex**: Represent structural accuracy and balanced measurement.
- **Central mint-aqua tick & calibration bar**: Signifies fine-grained ruler markings and alignment.
- **Apex precision dot**: Marks the focal measurement point.

Available in two synchronized formats:
- **Vector Flutter widget**: [measora_logo.dart](Source-Code/lib/widgets/measora_logo.dart) (`MeasoraLogo`, crisp at any resolution).
- **Custom Android app icon**: `assets/icon.png` (1024×1024 PNG, referenced by `flutter_launcher_icons` in `Source-Code/pubspec.yaml`).

---

## Color Palette

| Role | Token | Hex |
|---|---|---|
| Primary Brand Teal | `BrandIdentity.primaryTeal` | `#0F766E` |
| Deep Slate Teal | `BrandIdentity.deepSlateTeal` | `#0B3B3A` |
| Midnight Teal | `BrandIdentity.midnightTeal` | `#062323` |
| Mint-Aqua Accent | `BrandIdentity.mintAccent` | `#99F6E4` |
| Crisp White | `BrandIdentity.crispWhite` | `#FFFFFF` |
| Light Canvas | `BrandIdentity.lightCanvas` | `#F4F8F7` |
| Dark Canvas | `BrandIdentity.darkCanvas` | `#0D1414` |

Defined in [brand_identity.dart](Source-Code/lib/theme/brand_identity.dart) and applied via [app_theme.dart](Source-Code/lib/theme/app_theme.dart).

---

## Typography & Voice
- **Wordmark**: `MEASORA` (ExtraBold `w800`, wide tracking `3.2`)
- **Tagline**: *"Measure with precision. Plan with clarity."*
- **Splash Screen**: [splash_screen.dart](Source-Code/lib/screens/splash_screen.dart) — animated logo reveal over the brand diagonal gradient with smooth fade into the main navigation shell.

---

## Generating Native Launcher Icons
Once Flutter is installed on your machine, run:

```bash
cd Source-Code
flutter pub get
dart run flutter_launcher_icons
```

This generates all Android `mipmap-*` adaptive/legacy launcher icons directly from `assets/icon.png`.
