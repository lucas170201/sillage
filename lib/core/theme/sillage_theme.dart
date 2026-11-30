import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

/// Calm slate + sea-green. Avoids purple/indigo and cream/terracotta clichés.
abstract final class SillageColors {
  static const Color ink = Color(0xFF1A2421);
  static const Color mist = Color(0xFFF3F6F4);
  static const Color foam = Color(0xFFFFFFFF);
  static const Color tide = Color(0xFF1F6F5B);
  static const Color tideSoft = Color(0xFFD7EBE4);
  static const Color stone = Color(0xFF5C6B66);
  static const Color warn = Color(0xFF8A5A2B);
}

ThemeData buildSillageTheme({required Brightness brightness}) {
  final isDark = brightness == Brightness.dark;
  final base = isDark
      ? ColorScheme.dark(
          primary: const Color(0xFF7BC4AE),
          onPrimary: const Color(0xFF06281F),
          secondary: const Color(0xFF9BB0A8),
          surface: const Color(0xFF121916),
          onSurface: const Color(0xFFE7EEEA),
          error: const Color(0xFFE89B8C),
        )
      : ColorScheme.light(
          primary: SillageColors.tide,
          onPrimary: SillageColors.foam,
          secondary: SillageColors.stone,
          surface: SillageColors.mist,
          onSurface: SillageColors.ink,
          error: const Color(0xFF9B4034),
        );

  final display = GoogleFonts.frauncesTextTheme();
  final body = GoogleFonts.sourceSans3TextTheme();

  final textTheme = body.copyWith(
    displayLarge: display.displayLarge?.copyWith(
      fontWeight: FontWeight.w600,
      letterSpacing: -0.5,
      color: base.onSurface,
    ),
    headlineLarge: display.headlineLarge?.copyWith(
      fontWeight: FontWeight.w600,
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
    bodyLarge: body.bodyLarge?.copyWith(
      height: 1.45,
      color: base.onSurface,
    ),
    bodyMedium: body.bodyMedium?.copyWith(
      height: 1.45,
      color: base.onSurface.withValues(alpha: 0.88),
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: base,
    scaffoldBackgroundColor: base.surface,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      centerTitle: false,
      backgroundColor: base.surface,
      foregroundColor: base.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: textTheme.titleLarge,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark ? const Color(0xFF0E1412) : SillageColors.foam,
      indicatorColor: isDark ? const Color(0xFF244A3E) : SillageColors.tideSoft,
      labelTextStyle: WidgetStatePropertyAll(
        textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: isDark ? const Color(0xFF1A2220) : SillageColors.foam,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: base.onSurface.withValues(alpha: isDark ? 0.08 : 0.06),
        ),
      ),
    ),
  );
}
