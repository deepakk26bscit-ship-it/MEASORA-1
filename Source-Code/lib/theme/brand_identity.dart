import 'package:material_ui/material_ui.dart';

/// Core visual identity tokens for the MEASORA brand.
///
/// The palette balances precision engineering with calm clarity:
/// deep teal anchors trust and accuracy, while mint-aqua highlights active
/// measurements and precision markers.
abstract final class BrandIdentity {
  static const String wordmark = 'MEASORA';
  static const String tagline = 'Measure with precision. Plan with clarity.';

  // Primary Brand Colors
  static const Color primaryTeal = Color(0xFF0F766E);
  static const Color deepSlateTeal = Color(0xFF0B3B3A);
  static const Color midnightTeal = Color(0xFF062323);
  static const Color mintAccent = Color(0xFF99F6E4);
  static const Color crispWhite = Color(0xFFFFFFFF);

  // Surface Neutrals
  static const Color lightCanvas = Color(0xFFF4F8F7);
  static const Color darkCanvas = Color(0xFF0D1414);

  // Brand Gradient (used by Splash, Hero Banner, and Icon background)
  static const LinearGradient brandGradient = LinearGradient(
    colors: [primaryTeal, deepSlateTeal, midnightTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [primaryTeal, deepSlateTeal],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
