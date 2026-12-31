import 'package:material_ui/material_ui.dart';

import 'brand_identity.dart';

/// Material 3 theme configuration for MEASORA (light and dark).
abstract final class AppTheme {
  static const Color seed = BrandIdentity.primaryTeal;

  static ThemeData get light =>
      _buildTheme(Brightness.light, BrandIdentity.lightCanvas);

  static ThemeData get dark =>
      _buildTheme(Brightness.dark, BrandIdentity.darkCanvas);

  static ThemeData _buildTheme(Brightness brightness, Color background) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: background,
        foregroundColor: colorScheme.onSurface,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
