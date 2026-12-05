import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Tide / mist palette — cool green-slate, never purple or cream-terracotta.
abstract final class SillageColors {
  static const Color ink = Color(0xFF14201C);
  static const Color mist = Color(0xFFEEF4F1);
  static const Color foam = Color(0xFFF9FBFA);
  static const Color tide = Color(0xFF0F6B57);
  static const Color tideDeep = Color(0xFF0A4B3D);
  static const Color tideSoft = Color(0xFFCDE8DE);
  static const Color tideWash = Color(0xFFD9EFE7);
  static const Color tideGlow = Color(0xFF8FCBB8);
  static const Color tideGlowDark = Color(0xFF2F6B58);
  static const Color fog = Color(0xFFDCE8E4);
  static const Color fogDeep = Color(0xFFB9D0C8);
  static const Color stone = Color(0xFF566760);
  static const Color warn = Color(0xFF8A5A2B);
  static const Color hairline = Color(0x1A14201C);
}

ThemeData buildSillageTheme({required Brightness brightness}) {
  final isDark = brightness == Brightness.dark;
  final base = isDark
      ? const ColorScheme.dark(
          primary: Color(0xFF7BC4AE),
          onPrimary: Color(0xFF05241C),
          secondary: Color(0xFF9BB0A8),
          surface: Color(0xFF101714),
          onSurface: Color(0xFFE7EEEA),
          error: Color(0xFFE89B8C),
        )
      : const ColorScheme.light(
          primary: SillageColors.tide,
          onPrimary: SillageColors.foam,
          secondary: SillageColors.stone,
          surface: SillageColors.mist,
          onSurface: SillageColors.ink,
          error: Color(0xFF9B4034),
        );

  final display = GoogleFonts.frauncesTextTheme();
  final body = GoogleFonts.sourceSans3TextTheme();

  final textTheme = body.copyWith(
    displayLarge: display.displayLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -1.2,
      height: 1.05,
      color: base.onSurface,
      fontSize: 48,
    ),
    displayMedium: display.displayMedium?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -0.8,
      height: 1.1,
      color: base.onSurface,
      fontSize: 36,
    ),
    headlineLarge: display.headlineLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -0.4,
      color: base.onSurface,
    ),
    headlineMedium: display.headlineMedium?.copyWith(
      fontWeight: FontWeight.w600,
      color: base.onSurface,
    ),
    titleLarge: display.titleLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: base.onSurface,
    ),
    titleMedium: body.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: 0.1,
      color: base.onSurface,
    ),
    bodyLarge: body.bodyLarge?.copyWith(
      height: 1.5,
      fontSize: 17,
      color: base.onSurface,
    ),
    bodyMedium: body.bodyMedium?.copyWith(
      height: 1.45,
      color: base.onSurface.withValues(alpha: 0.86),
    ),
    labelLarge: body.labelLarge?.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
    ),
  );

  final inputBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide.none,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: base,
    scaffoldBackgroundColor: base.surface,
    textTheme: textTheme,
    splashFactory: InkSparkle.splashFactory,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: Colors.transparent,
      foregroundColor: base.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: textTheme.titleLarge,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark
          ? const Color(0xE60E1412)
          : SillageColors.foam.withValues(alpha: 0.92),
      elevation: 0,
      height: 68,
      indicatorColor: isDark ? const Color(0xFF244A3E) : SillageColors.tideSoft,
      labelTextStyle: WidgetStatePropertyAll(
        textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
      ),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: base.primary, size: 24);
        }
        return IconThemeData(
          color: base.onSurface.withValues(alpha: 0.55),
          size: 24,
        );
      }),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: isDark ? base.primary : SillageColors.tideDeep,
        foregroundColor: isDark ? base.onPrimary : SillageColors.foam,
        minimumSize: const Size.fromHeight(56),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
        textStyle: textTheme.labelLarge?.copyWith(fontSize: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: isDark ? base.primary : SillageColors.tideDeep,
      foregroundColor: isDark ? base.onPrimary : SillageColors.foam,
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      extendedPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: isDark ? const Color(0xFF1A2420) : SillageColors.tideSoft,
      selectedColor: isDark ? const Color(0xFF2A4E42) : SillageColors.tide,
      labelStyle: textTheme.labelMedium,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      side: BorderSide.none,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? const Color(0xFF1A2220) : SillageColors.foam,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: inputBorder,
      enabledBorder: inputBorder,
      focusedBorder: inputBorder.copyWith(
        borderSide: BorderSide(color: base.primary.withValues(alpha: 0.35)),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: base.onSurface.withValues(alpha: 0.08),
      thickness: 1,
      space: 1,
    ),
    listTileTheme: ListTileThemeData(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      minVerticalPadding: 12,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: isDark ? const Color(0xFF1A2220) : SillageColors.foam,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(
          color: base.onSurface.withValues(alpha: isDark ? 0.08 : 0.05),
        ),
      ),
    ),
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: ZoomPageTransitionsBuilder(),
        TargetPlatform.iOS: ZoomPageTransitionsBuilder(),
        TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
        TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
      },
    ),
  );
}
