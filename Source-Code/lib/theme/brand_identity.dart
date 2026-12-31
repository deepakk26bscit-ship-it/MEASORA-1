import 'package:material_ui/material_ui.dart';

/// Luxury visual identity tokens for MEASORA.
///
/// Palette: Royal Purple, Deep Indigo, Warm Cream, and Burnished Gold.
abstract final class BrandIdentity {
  static const String wordmark = 'MEASORA';
  static const String tagline = 'Measure with precision. Plan with clarity.';

  // Primary Brand Colors — Purple & Indigo
  static const Color royalPurple = Color(0xFF5B21B6);
  static const Color vividPurple = Color(0xFF7C3AED);
  static const Color deepIndigo = Color(0xFF1E1B4B);
  static const Color richIndigo = Color(0xFF312E81);
  static const Color midnightIndigo = Color(0xFF0F0D24);

  // Luxury Accents — Gold & Cream
  static const Color burnishedGold = Color(0xFFD4AF37);
  static const Color champagneGold = Color(0xFFE8CC70);
  static const Color mutedGold = Color(0xFFA68627);
  static const Color warmCream = Color(0xFFFAF6F0);
  static const Color softCream = Color(0xFFF3ECE1);
  static const Color creamCard = Color(0xFFFFFDF9);
  static const Color darkSurface = Color(0xFF191638);
  static const Color crispWhite = Color(0xFFFFFFFF);

  // Gradients
  static const LinearGradient brandGradient = LinearGradient(
    colors: [royalPurple, deepIndigo, midnightIndigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [royalPurple, richIndigo, deepIndigo],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient goldGradient = LinearGradient(
    colors: [champagneGold, burnishedGold],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
