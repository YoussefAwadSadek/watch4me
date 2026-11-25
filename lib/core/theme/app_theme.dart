import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract class AppTheme {
  static ThemeData get dark {
    final base = ThemeData(brightness: Brightness.dark, useMaterial3: true);
    final textTheme = _readexPro(base.textTheme);

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.primaryDeep,
        onSecondary: AppColors.onPrimary,
        surface: AppColors.surface,
        onSurface: AppColors.white,
        onSurfaceVariant: AppColors.muted,
        outline: AppColors.stroke,
        error: AppColors.error,
      ),
      textTheme: textTheme,
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary.withValues(alpha: 0.35),
        selectionHandleColor: AppColors.primary,
      ),
      dividerTheme: const DividerThemeData(color: AppColors.stroke),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: textTheme.labelLarge?.copyWith(fontSize: 14),
        ),
      ),
    );
  }

  /// Readex Pro covers both Latin and Arabic, so English and Arabic screens
  /// share one typeface.
  ///
  /// google_fonts loads every weight as its own font family, so the weight
  /// of each style is fixed here. Widgets take a style from the theme and
  /// change size or color only; setting `fontWeight` inline would make the
  /// engine fake the weight from whatever face the style already uses.
  static TextTheme _readexPro(TextTheme t) {
    TextStyle style(TextStyle? s, FontWeight weight) =>
        GoogleFonts.readexPro(textStyle: s, fontWeight: weight);

    const regular = FontWeight.w400;
    const medium = FontWeight.w500;
    const semiBold = FontWeight.w600;

    return TextTheme(
      // Wordmark and screen titles
      displayLarge: style(t.displayLarge, semiBold),
      displayMedium: style(t.displayMedium, semiBold),
      displaySmall: style(t.displaySmall, semiBold),
      headlineLarge: style(t.headlineLarge, semiBold),
      headlineMedium: style(t.headlineMedium, semiBold),
      headlineSmall: style(t.headlineSmall, semiBold),
      titleLarge: style(t.titleLarge, semiBold),
      titleMedium: style(t.titleMedium, medium),
      titleSmall: style(t.titleSmall, medium),
      // Running text, inputs, hints
      bodyLarge: style(t.bodyLarge, regular),
      bodyMedium: style(t.bodyMedium, regular),
      bodySmall: style(t.bodySmall, regular),
      // Buttons and links
      labelLarge: style(t.labelLarge, semiBold),
      labelMedium: style(t.labelMedium, medium),
      labelSmall: style(t.labelSmall, medium),
    ).apply(bodyColor: AppColors.white, displayColor: AppColors.white);
  }
}
