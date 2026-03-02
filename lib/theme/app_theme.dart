// lib/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ============================================================================
/// THEME — “X-like Minimal” (sobre, dense, très lisible)
/// - Light : fond gris très clair, surfaces blanches, séparateurs fins
/// - Dark  : bleu-noir (navy/charcoal), surfaces légèrement plus claires
/// - Accent : MAUVE (icônes/CTA/indicateurs)
/// - Typo : Inter
/// ============================================================================
class CardioOncoColors {
  // Accent principal (mauve)
  static const accentPurple = Color(0xFF7E3EC8);

  // Light
  static const lightBg = Color(0xFFF7F9FA);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightSurface2 = Color(0xFFF1F4F6);
  static const lightText = Color(0xFF0F1419);
  static const lightMuted = Color(0xFF536471);
  static const lightDivider = Color(0xFFE6ECF0);

  // Dark
  static const darkBg = Color(0xFF0F1720);
  static const darkSurface = Color(0xFF15202B);
  static const darkSurface2 = Color(0xFF1B2A3A);
  static const darkText = Color(0xFFE7EEF6);
  static const darkMuted = Color(0xFF8B98A5);
  static const darkDivider = Color(0xFF2F3B46);

  // Risques
  static const riskLow = Color(0xFF20C97A);
  static const riskModerate = Color(0xFFF4C145);
  static const riskHigh = Color(0xFFF38B52);
  static const riskVeryHigh = Color(0xFFE34242);
}

/// ============================================================================
/// THEME EXTENSION — risques + accent
/// ============================================================================
@immutable
class CardioOncoTheme extends ThemeExtension<CardioOncoTheme> {
  final Color riskLow;
  final Color riskModerate;
  final Color riskHigh;
  final Color riskVeryHigh;
  final Color accent;

  const CardioOncoTheme({
    required this.riskLow,
    required this.riskModerate,
    required this.riskHigh,
    required this.riskVeryHigh,
    required this.accent,
  });

  @override
  CardioOncoTheme copyWith({
    Color? riskLow,
    Color? riskModerate,
    Color? riskHigh,
    Color? riskVeryHigh,
    Color? accent,
  }) {
    return CardioOncoTheme(
      riskLow: riskLow ?? this.riskLow,
      riskModerate: riskModerate ?? this.riskModerate,
      riskHigh: riskHigh ?? this.riskHigh,
      riskVeryHigh: riskVeryHigh ?? this.riskVeryHigh,
      accent: accent ?? this.accent,
    );
  }

  @override
  CardioOncoTheme lerp(ThemeExtension<CardioOncoTheme>? other, double t) {
    if (other is! CardioOncoTheme) return this;
    return CardioOncoTheme(
      riskLow: Color.lerp(riskLow, other.riskLow, t)!,
      riskModerate: Color.lerp(riskModerate, other.riskModerate, t)!,
      riskHigh: Color.lerp(riskHigh, other.riskHigh, t)!,
      riskVeryHigh: Color.lerp(riskVeryHigh, other.riskVeryHigh, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
    );
  }

  static const light = CardioOncoTheme(
    riskLow: CardioOncoColors.riskLow,
    riskModerate: CardioOncoColors.riskModerate,
    riskHigh: CardioOncoColors.riskHigh,
    riskVeryHigh: CardioOncoColors.riskVeryHigh,
    accent: CardioOncoColors.accentPurple,
  );

  static const dark = CardioOncoTheme(
    riskLow: CardioOncoColors.riskLow,
    riskModerate: CardioOncoColors.riskModerate,
    riskHigh: CardioOncoColors.riskHigh,
    riskVeryHigh: CardioOncoColors.riskVeryHigh,
    accent: CardioOncoColors.accentPurple,
  );
}

extension CardioOncoThemeX on BuildContext {
  CardioOncoTheme get cardioOnco =>
      Theme.of(this).extension<CardioOncoTheme>() ?? CardioOncoTheme.dark;
}

/// Rayon “X-like”
const _rCard = 16.0;
const _rTile = 14.0;
const _rInput = 14.0;

/// Typo sobre et dense
TextTheme _xLikeTextTheme(TextTheme base, ColorScheme cs) {
  final t = GoogleFonts.interTextTheme(base);
  return t.copyWith(
    titleLarge: GoogleFonts.inter(
      fontSize: 20,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.2,
      color: cs.onSurface,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.1,
      color: cs.onSurface,
    ),
    titleSmall: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: cs.onSurface,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      height: 1.25,
      fontWeight: FontWeight.w500,
      color: cs.onSurface,
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: 12,
      height: 1.25,
      fontWeight: FontWeight.w500,
      color: cs.onSurfaceVariant,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.1,
      color: cs.onSurface,
    ),
  );
}

/// Underline custom (compatible Material 3)
Decoration _underlineIndicator(Color color) => UnderlineTabIndicator(
  borderSide: BorderSide(color: color, width: 3.0),
  insets: const EdgeInsets.symmetric(horizontal: 10),
);

class AppTheme {
  static ThemeData light() => _buildLight();
  static ThemeData dark() => _buildDark();

  static ThemeData _buildLight() {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.light);

    final cs = const ColorScheme(
      brightness: Brightness.light,
      primary: CardioOncoColors.accentPurple,
      onPrimary: Colors.white,
      secondary: CardioOncoColors.accentPurple,
      onSecondary: Colors.white,
      error: CardioOncoColors.riskVeryHigh,
      onError: Colors.white,
      background: CardioOncoColors.lightBg,
      onBackground: CardioOncoColors.lightText,
      surface: CardioOncoColors.lightSurface,
      onSurface: CardioOncoColors.lightText,
    ).copyWith(
      surfaceVariant: CardioOncoColors.lightSurface2,
      onSurfaceVariant: CardioOncoColors.lightMuted,
      outlineVariant: CardioOncoColors.lightDivider,
    );

    final tt = _xLikeTextTheme(base.textTheme, cs);

    return base.copyWith(
      colorScheme: cs,
      scaffoldBackgroundColor: cs.background,
      textTheme: tt,
      extensions: const <ThemeExtension<dynamic>>[CardioOncoTheme.light],

      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cs.background,
        foregroundColor: cs.onSurface,
        centerTitle: false,
        titleTextStyle: tt.titleMedium,
        toolbarHeight: 58,
        surfaceTintColor: Colors.transparent,
      ),

      dividerTheme: DividerThemeData(
        color: cs.outlineVariant,
        thickness: 0.8,
        space: 0.8,
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        color: cs.surface,
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_rCard),
          side: BorderSide(color: cs.outlineVariant),
        ),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: cs.primary,
        textColor: cs.onSurface,
        tileColor: cs.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_rTile),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        horizontalTitleGap: 12,
        minLeadingWidth: 18,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceVariant,
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide(color: cs.primary, width: 1.6),
        ),
        labelStyle: TextStyle(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
        hintStyle: TextStyle(color: cs.onSurfaceVariant.withOpacity(0.95)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),

      tabBarTheme: TabBarThemeData(
        indicator: _underlineIndicator(cs.primary),
        labelColor: cs.onSurface,
        unselectedLabelColor: cs.onSurfaceVariant,
        labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w800, fontSize: 13),
        unselectedLabelStyle:
        GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13),
        dividerColor: cs.outlineVariant,
        indicatorSize: TabBarIndicatorSize.label,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          elevation: 0,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          textStyle: tt.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cs.primary,
          textStyle: tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),

      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        backgroundColor: cs.surfaceVariant,
        selectedColor: cs.primary.withOpacity(0.14),
        side: BorderSide.none,
        labelStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: cs.onSurface,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),

      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: cs.background,
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 26,
            color: selected ? cs.primary : cs.onSurfaceVariant,
          );
        }),
      ),

      iconTheme: IconThemeData(color: cs.onSurfaceVariant, size: 22),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: cs.surface,
        contentTextStyle: TextStyle(color: cs.onSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  static ThemeData _buildDark() {
    final base = ThemeData(useMaterial3: true, brightness: Brightness.dark);

    final cs = const ColorScheme(
      brightness: Brightness.dark,
      primary: CardioOncoColors.accentPurple,
      onPrimary: Colors.white,
      secondary: CardioOncoColors.accentPurple,
      onSecondary: Colors.white,
      error: CardioOncoColors.riskVeryHigh,
      onError: Colors.white,
      background: CardioOncoColors.darkBg,
      onBackground: CardioOncoColors.darkText,
      surface: CardioOncoColors.darkSurface,
      onSurface: CardioOncoColors.darkText,
    ).copyWith(
      surfaceVariant: CardioOncoColors.darkSurface2,
      onSurfaceVariant: CardioOncoColors.darkMuted,
      outlineVariant: CardioOncoColors.darkDivider,
    );

    final tt = _xLikeTextTheme(base.textTheme, cs);

    return base.copyWith(
      colorScheme: cs,
      scaffoldBackgroundColor: cs.background,
      textTheme: tt,
      extensions: const <ThemeExtension<dynamic>>[CardioOncoTheme.dark],

      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: cs.background,
        foregroundColor: cs.onSurface,
        centerTitle: false,
        titleTextStyle: tt.titleMedium,
        toolbarHeight: 58,
        surfaceTintColor: Colors.transparent,
      ),

      dividerTheme: DividerThemeData(
        color: cs.outlineVariant,
        thickness: 0.8,
        space: 0.8,
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        color: cs.surface,
        margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 6),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_rCard),
          side: BorderSide(color: cs.outlineVariant),
        ),
      ),

      listTileTheme: ListTileThemeData(
        iconColor: cs.primary,
        textColor: cs.onSurface,
        tileColor: cs.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_rTile),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        horizontalTitleGap: 12,
        minLeadingWidth: 18,
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cs.surfaceVariant,
        isDense: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(_rInput),
          borderSide: BorderSide(color: cs.primary, width: 1.6),
        ),
        labelStyle: TextStyle(
          color: cs.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
        hintStyle: TextStyle(color: cs.onSurfaceVariant.withOpacity(0.98)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),

      tabBarTheme: TabBarThemeData(
        indicator: _underlineIndicator(cs.primary),
        labelColor: cs.onSurface,
        unselectedLabelColor: cs.onSurfaceVariant,
        labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w800, fontSize: 13),
        unselectedLabelStyle:
        GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 13),
        dividerColor: cs.outlineVariant,
        indicatorSize: TabBarIndicatorSize.label,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: cs.primary,
          foregroundColor: cs.onPrimary,
          elevation: 0,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
          textStyle: tt.labelLarge,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cs.primary,
          textStyle: tt.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),

      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        backgroundColor: cs.surfaceVariant,
        selectedColor: cs.primary.withOpacity(0.22),
        side: BorderSide.none,
        labelStyle: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: cs.onSurface,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),

      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: cs.background,
        indicatorColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700),
        ),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            size: 26,
            color: selected ? cs.primary : cs.onSurfaceVariant,
          );
        }),
      ),

      iconTheme: IconThemeData(color: cs.onSurfaceVariant, size: 22),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: cs.surface,
        contentTextStyle: TextStyle(color: cs.onSurface),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}