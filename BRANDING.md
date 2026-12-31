# MEASORA Brand Identity

## Logo Concept
The **MEASORA** monogram is an abstract geometric **M** constructed from precision caliper/ruler strokes:
- **Outer uprights & apex**: Represent structural accuracy and balanced measurement.
- **Central gold tick & calibration bar**: Signifies fine-grained ruler markings and alignment.
- **Apex precision dot**: Marks the focal measurement point.

Available in two synchronized formats:
- **Vector Flutter widget**: [measora_logo.dart](Source-Code/lib/widgets/measora_logo.dart) (`MeasoraLogo`, crisp at any resolution).
- **Custom Android app icon**: `assets/icon.png` (1024×1024 PNG, referenced by `flutter_launcher_icons` in `Source-Code/pubspec.yaml`).

---

## Color Palette — Purple, Indigo, Cream & Gold

| Role | Token | Hex |
|---|---|---|
| Royal Purple | `BrandIdentity.royalPurple` | `#5B21B6` |
| Deep Indigo | `BrandIdentity.deepIndigo` | `#1E1B4B` |
| Rich Indigo | `BrandIdentity.richIndigo` | `#312E81` |
| Midnight Indigo | `BrandIdentity.midnightIndigo` | `#0F0D24` |
| Burnished Gold | `BrandIdentity.burnishedGold` | `#D4AF37` |
| Champagne Gold | `BrandIdentity.champagneGold` | `#E8CC70` |
| Warm Cream Canvas | `BrandIdentity.warmCream` | `#FAF6F0` |
| Soft Cream Surface | `BrandIdentity.softCream` | `#F3ECE1` |
| Cream Card | `BrandIdentity.creamCard` | `#FFFDF9` |

Defined in [brand_identity.dart](Source-Code/lib/theme/brand_identity.dart) and applied via [app_theme.dart](Source-Code/lib/theme/app_theme.dart).

---

## Typography & UI Style
- **Wordmark**: `MEASORA` (ExtraBold `w800`, wide tracking `3.2`)
- **Tagline**: *"Measure with precision. Plan with clarity."*
- **Modern Hierarchy**: Tight negative display tracking (`-0.6` to `-0.4`), bold headers (`w800`), generous line height (`1.45` body), and spaced uppercase micro-labels (`1.1`–`1.5` tracking).
- **Surfaces**: Warm cream cards with subtle burnished-gold hairlines in light mode; midnight-indigo surfaces with champagne-gold accents in dark mode.
- **Splash Screen**: [splash_screen.dart](Source-Code/lib/screens/splash_screen.dart) — animated logo reveal over the purple-to-indigo diagonal gradient with champagne-gold accents.

---

## Generating Native Launcher Icons
Once Flutter is installed on your machine, run:

```bash
cd Source-Code
flutter pub get
dart run flutter_launcher_icons
```
