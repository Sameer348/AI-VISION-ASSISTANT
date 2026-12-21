import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'tokens.dart';

/// Semantic status colors that Material's [ColorScheme] does not cover.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.success,
    required this.warning,
    required this.critical,
    required this.accent,
    required this.cardBorder,
  });

  final Color success;
  final Color warning;
  final Color critical;
  final Color accent;
  final Color cardBorder;

  static const light = AppColors(
    success: Palette.success,
    warning: Palette.warning,
    critical: Palette.critical,
    accent: Palette.teal,
    cardBorder: Color(0x140B1F3A),
  );

  static const dark = AppColors(
    success: Palette.successDark,
    warning: Palette.warningDark,
    critical: Palette.criticalDark,
    accent: Palette.tealBright,
    cardBorder: Color(0x1FFFFFFF),
  );

  static AppColors of(BuildContext context) => Theme.of(context).extension<AppColors>()!;

  @override
  AppColors copyWith({Color? success, Color? warning, Color? critical, Color? accent, Color? cardBorder}) => AppColors(
    success: success ?? this.success,
    warning: warning ?? this.warning,
    critical: critical ?? this.critical,
    accent: accent ?? this.accent,
    cardBorder: cardBorder ?? this.cardBorder,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
    );
  }
}

abstract final class AppTheme {
  static ThemeData light() => _build(
    Brightness.light,
    ColorScheme.fromSeed(seedColor: Palette.navy).copyWith(
      primary: Palette.navy,
      onPrimary: Colors.white,
      secondary: Palette.softBlue,
      tertiary: Palette.teal,
      surface: Palette.offWhite,
      surfaceContainerLowest: Colors.white,
      surfaceContainer: Colors.white,
      onSurface: const Color(0xFF0E1726),
      onSurfaceVariant: const Color(0xFF4A5468), // 7.3:1 on off-white
      error: Palette.critical,
    ),
    AppColors.light,
  );

  static ThemeData dark() => _build(
    Brightness.dark,
    ColorScheme.fromSeed(seedColor: Palette.navy, brightness: Brightness.dark).copyWith(
      primary: Palette.softBlueDark,
      onPrimary: Palette.navy,
      secondary: Palette.softBlueDark,
      tertiary: Palette.tealBright,
      surface: Palette.charcoal,
      surfaceContainerLowest: Palette.charcoalRaised,
      surfaceContainer: Palette.charcoalRaised,
      onSurface: const Color(0xFFF2F4F8),
      onSurfaceVariant: const Color(0xFFAEB6C4), // 9:1 on charcoal
      error: Palette.criticalDark,
    ),
    AppColors.dark,
  );

  static ThemeData _build(Brightness brightness, ColorScheme scheme, AppColors colors) {
    final isDark = brightness == Brightness.dark;
    final text = _textTheme(scheme.onSurface, scheme.onSurfaceVariant);
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: text,
      extensions: [colors],
      materialTapTargetSize: MaterialTapTargetSize.padded,
      visualDensity: VisualDensity.standard,
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: text.titleLarge,
        systemOverlayStyle: (isDark ? SystemUiOverlayStyle.light : SystemUiOverlayStyle.dark).copyWith(
          statusBarColor: Colors.transparent,
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarContrastEnforced: false,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(Targets.min),
          textStyle: text.labelLarge,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Radii.md)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: const Size(Targets.min, Targets.min),
          textStyle: text.labelLarge,
          foregroundColor: isDark ? scheme.primary : Palette.navy,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          minimumSize: const Size(0, Targets.min),
          textStyle: text.labelLarge,
          selectedBackgroundColor: isDark ? Palette.navyLight : Palette.navy,
          selectedForegroundColor: Colors.white,
        ),
      ),
      switchTheme: SwitchThemeData(
        trackColor: WidgetStateProperty.resolveWith((s) => s.contains(WidgetState.selected) ? colors.accent : null),
        thumbColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? (isDark ? Palette.navy : Colors.white) : null,
        ),
      ),
      dividerTheme: DividerThemeData(color: colors.cardBorder, thickness: 1, space: 1),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(Radii.lg))),
      ),
      snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    );
  }

  /// Nastaliq (Urdu) and Devanagari (Hindi) need taller lines than Latin text,
  /// and letter spacing would break Urdu's joined letters.
  static ThemeData forScript(ThemeData theme, String languageCode) {
    final minHeight = switch (languageCode) {
      'ur' => 1.9,
      'hi' => 1.55,
      _ => null,
    };
    if (minHeight == null) return theme;
    TextStyle? fix(TextStyle? t) => t?.copyWith(height: math.max(t.height ?? 1, minHeight), letterSpacing: 0);
    final t = theme.textTheme;
    return theme.copyWith(
      textTheme: t.copyWith(
        displaySmall: fix(t.displaySmall),
        headlineMedium: fix(t.headlineMedium),
        headlineSmall: fix(t.headlineSmall),
        titleLarge: fix(t.titleLarge),
        titleMedium: fix(t.titleMedium),
        titleSmall: fix(t.titleSmall),
        bodyLarge: fix(t.bodyLarge),
        bodyMedium: fix(t.bodyMedium),
        bodySmall: fix(t.bodySmall),
        labelLarge: fix(t.labelLarge),
        labelMedium: fix(t.labelMedium),
      ),
    );
  }

  /// System font (SF Pro on iOS, Roboto on Android): it ships with the OS,
  /// works offline, honours Dynamic Type, and falls back to native Urdu fonts.
  static TextTheme _textTheme(Color primary, Color secondary) {
    TextStyle s(double size, FontWeight w, {double h = 1.3, double ls = 0, Color? c}) =>
        TextStyle(fontSize: size, fontWeight: w, height: h, letterSpacing: ls, color: c ?? primary);
    return TextTheme(
      displaySmall: s(34, FontWeight.w700, h: 1.15, ls: -0.6),
      headlineMedium: s(28, FontWeight.w700, h: 1.2, ls: -0.4),
      headlineSmall: s(24, FontWeight.w700, h: 1.25, ls: -0.3),
      titleLarge: s(20, FontWeight.w600, ls: -0.2),
      titleMedium: s(17, FontWeight.w600),
      titleSmall: s(15, FontWeight.w600, c: secondary),
      bodyLarge: s(17, FontWeight.w400, h: 1.45),
      bodyMedium: s(15, FontWeight.w400, h: 1.45, c: secondary),
      bodySmall: s(13, FontWeight.w400, h: 1.4, c: secondary),
      labelLarge: s(17, FontWeight.w600),
      labelMedium: s(13, FontWeight.w600, ls: 0.2, c: secondary),
    );
  }
}
