import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract class AppTheme {
  /// Bundled in assets/fonts with real Regular, Medium, SemiBold and Bold
  /// faces. Readex Pro covers both Latin and Arabic.
  static const String fontFamily = 'ReadexPro';

  static ThemeData get dark {
    final base = ThemeData(
      brightness: Brightness.dark,
      useMaterial3: true,
      fontFamily: fontFamily,
    );

    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      canvasColor: AppColors.background,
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
      textTheme: base.textTheme.apply(
        bodyColor: AppColors.white,
        displayColor: AppColors.white,
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary.withValues(alpha: 0.35),
        selectionHandleColor: AppColors.primary,
      ),
      dividerTheme: const DividerThemeData(color: AppColors.stroke),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: AppColors.field,
        contentTextStyle: TextStyle(
          fontFamily: fontFamily,
          color: AppColors.white,
        ),
        behavior: SnackBarBehavior.floating,
      ),
      dialogTheme: const DialogThemeData(
        backgroundColor: AppColors.surface,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: AppColors.primary),
      ),
    );
  }
}
