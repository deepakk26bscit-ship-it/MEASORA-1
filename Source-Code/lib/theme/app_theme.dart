import 'package:material_ui/material_ui.dart';

import 'brand_identity.dart';

/// Material 3 luxury theme configuration for MEASORA.
///
/// Built with Royal Purple, Deep Indigo, Warm Cream, and Burnished Gold
/// paired with modern, high-contrast typography.
abstract final class AppTheme {
  static const Color seed = BrandIdentity.royalPurple;

  static ThemeData get light => _buildTheme(Brightness.light);

  static ThemeData get dark => _buildTheme(Brightness.dark);

  static ThemeData _buildTheme(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final scaffoldBg =
        isDark ? BrandIdentity.midnightIndigo : BrandIdentity.warmCream;
    final cardColor =
        isDark ? BrandIdentity.darkSurface : BrandIdentity.creamCard;
    final borderColor = isDark
        ? BrandIdentity.burnishedGold.withValues(alpha: 0.22)
        : BrandIdentity.burnishedGold.withValues(alpha: 0.28);
    final primaryText =
        isDark ? BrandIdentity.warmCream : BrandIdentity.deepIndigo;
    final secondaryText = isDark
        ? BrandIdentity.softCream.withValues(alpha: 0.72)
        : BrandIdentity.richIndigo.withValues(alpha: 0.72);

    final colorScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      primary: isDark ? BrandIdentity.champagneGold : BrandIdentity.royalPurple,
      onPrimary: isDark ? BrandIdentity.midnightIndigo : Colors.white,
      secondary: BrandIdentity.burnishedGold,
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
            ? BrandIdentity.burnishedGold.withValues(alpha: 0.22)
            : BrandIdentity.royalPurple.withValues(alpha: 0.12),
        elevation: 0,
        height: 70,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            letterSpacing: 0.2,
            color: selected
                ? (isDark
                    ? BrandIdentity.champagneGold
                    : BrandIdentity.royalPurple)
                : secondaryText,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? (isDark
                    ? BrandIdentity.champagneGold
                    : BrandIdentity.royalPurple)
                : secondaryText,
          );
        }),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          selectedBackgroundColor:
              isDark ? BrandIdentity.burnishedGold : BrandIdentity.royalPurple,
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
          borderSide: BorderSide(
            color: isDark
                ? BrandIdentity.champagneGold
                : BrandIdentity.royalPurple,
            width: 1.6,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
    );
  }
}
