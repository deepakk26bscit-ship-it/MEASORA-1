import 'package:material_ui/material_ui.dart';

import 'brand_identity.dart';

/// Selectable accent themes available in Profile & Settings.
enum AppAccentPalette {
  royalGold(
    id: 'royal_gold',
    label: 'Royal & Gold',
    primaryLight: BrandIdentity.royalPurple,
    primaryDark: BrandIdentity.champagneGold,
    secondary: BrandIdentity.burnishedGold,
    swatch: BrandIdentity.royalPurple,
  ),
  emeraldHeritage(
    id: 'emerald',
    label: 'Emerald',
    primaryLight: Color(0xFF0F766E),
    primaryDark: Color(0xFF99F6E4),
    secondary: Color(0xFFD4AF37),
    swatch: Color(0xFF0F766E),
  ),
  midnightSapphire(
    id: 'sapphire',
    label: 'Sapphire',
    primaryLight: Color(0xFF1D4ED8),
    primaryDark: Color(0xFF93C5FD),
    secondary: Color(0xFFE8CC70),
    swatch: Color(0xFF1D4ED8),
  );

  const AppAccentPalette({
    required this.id,
    required this.label,
    required this.primaryLight,
    required this.primaryDark,
    required this.secondary,
    required this.swatch,
  });

  final String id;
  final String label;
  final Color primaryLight;
  final Color primaryDark;
  final Color secondary;
  final Color swatch;

  static AppAccentPalette fromId(String id) {
    return AppAccentPalette.values.firstWhere(
      (p) => p.id == id,
      orElse: () => AppAccentPalette.royalGold,
    );
  }
}

/// Material 3 luxury theme configuration for MEASORA.
///
/// Built with Royal Purple, Deep Indigo, Warm Cream, and Burnished Gold
/// paired with modern, high-contrast typography and customizable accent themes.
abstract final class AppTheme {
  static const Color seed = BrandIdentity.royalPurple;

  static ThemeData get light => lightFor(AppAccentPalette.royalGold);
  static ThemeData get dark => darkFor(AppAccentPalette.royalGold);

  static ThemeData lightFor(AppAccentPalette palette) =>
      _buildTheme(Brightness.light, palette);

  static ThemeData darkFor(AppAccentPalette palette) =>
      _buildTheme(Brightness.dark, palette);

  static ThemeData _buildTheme(
    Brightness brightness,
    AppAccentPalette palette,
  ) {
    final isDark = brightness == Brightness.dark;
    final scaffoldBg =
        isDark ? BrandIdentity.midnightIndigo : BrandIdentity.warmCream;
    final cardColor =
        isDark ? BrandIdentity.darkSurface : BrandIdentity.creamCard;
    final borderColor = isDark
        ? palette.secondary.withValues(alpha: 0.22)
        : palette.secondary.withValues(alpha: 0.28);
    final primaryColor = isDark ? palette.primaryDark : palette.primaryLight;
    final primaryText =
        isDark ? BrandIdentity.warmCream : BrandIdentity.deepIndigo;
    final secondaryText = isDark
        ? BrandIdentity.softCream.withValues(alpha: 0.72)
        : BrandIdentity.richIndigo.withValues(alpha: 0.72);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: palette.primaryLight,
      brightness: brightness,
      primary: primaryColor,
      onPrimary: isDark ? BrandIdentity.midnightIndigo : Colors.white,
      secondary: palette.secondary,
      onSecondary: BrandIdentity.midnightIndigo,
      tertiary: isDark ? BrandIdentity.vividPurple : BrandIdentity.deepIndigo,
      surface: cardColor,
      onSurface: primaryText,
      onSurfaceVariant: secondaryText,
      surfaceContainerHighest:
          isDark ? const Color(0xFF24204D) : BrandIdentity.softCream,
    );

    final textTheme = TextTheme(
      displaySmall: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.6,
        height: 1.15,
        color: primaryText,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.4,
        height: 1.2,
        color: primaryText,
      ),
      headlineSmall: TextStyle(
        fontSize: 23,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.2,
        height: 1.25,
        color: primaryText,
      ),
      titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
        height: 1.3,
        color: primaryText,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.1,
        height: 1.35,
        color: primaryText,
      ),
      titleSmall: TextStyle(
        fontSize: 14.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
        height: 1.35,
        color: primaryText,
      ),
      bodyLarge: TextStyle(
        fontSize: 15.5,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.1,
        height: 1.45,
        color: primaryText,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.12,
        height: 1.45,
        color: primaryText,
      ),
      bodySmall: TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.15,
        height: 1.35,
        color: secondaryText,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.35,
        color: primaryText,
      ),
      labelMedium: TextStyle(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.1,
        color: secondaryText,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: scaffoldBg,
        foregroundColor: primaryText,
        titleTextStyle: textTheme.headlineSmall,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(22)),
          side: BorderSide(color: borderColor, width: 1),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:
            isDark ? BrandIdentity.deepIndigo : BrandIdentity.creamCard,
        indicatorColor: isDark
            ? palette.secondary.withValues(alpha: 0.22)
            : palette.primaryLight.withValues(alpha: 0.12),
        elevation: 0,
        height: 70,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            letterSpacing: 0.2,
            color: selected ? primaryColor : secondaryText,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? primaryColor : secondaryText,
          );
        }),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor: primaryColor,
          selectedForegroundColor:
              isDark ? BrandIdentity.midnightIndigo : Colors.white,
          side: BorderSide(color: borderColor),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF211D47) : BrandIdentity.softCream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primaryColor, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
