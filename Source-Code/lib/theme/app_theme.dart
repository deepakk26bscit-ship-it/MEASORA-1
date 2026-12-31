import 'package:material_ui/material_ui.dart';

/// Material 3 theme configuration for MEASORA (light and dark).
abstract final class AppTheme {
  static const Color seed = Color(0xFF0F766E);
  static const Color _lightBackground = Color(0xFFF4F8F7);
  static const Color _darkBackground = Color(0xFF0D1414);

  static ThemeData get light => _buildTheme(Brightness.light, _lightBackground);

  static ThemeData get dark => _buildTheme(Brightness.dark, _darkBackground);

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
