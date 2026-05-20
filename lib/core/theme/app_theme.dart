import 'package:flutter/material.dart';

abstract class AppColors {
  // Backgrounds
  static const bg = Color(0xFF000000);
  static const surface = Color(0xFF0A0A0A);
  static const card = Color(0xFF111111);
  static const border = Color(0xFF222222);
  static const divider = Color(0xFF1A1A1A);

  // Neutral aliases
  static const primary = Colors.white;
  static const primaryLight = Color(0xFFAAAAAA);
  static const primaryDim = Color(0xFF1E1E1E);

  // Text
  static const textPrimary = Colors.white;
  static const textSecondary = Color(0xFF888888);
  static const textMuted = Color(0xFF444444);

  // Semantic
  static const error = Color(0xFFFF3B30);
  static const errorDim = Color(0x22FF3B30);
  static const success = Color(0xFF32D74B);
  static const warning = Color(0xFFFFAB00);
}

abstract class AppTheme {
  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(
          primary: Colors.white,
          onPrimary: Colors.black,
          secondary: AppColors.success,
          surface: AppColors.card,
          onSurface: Colors.white,
          error: AppColors.error,
          onError: Colors.white,
        ),
        scaffoldBackgroundColor: AppColors.bg,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.bg,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.textSecondary),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.3,
          ),
        ),
        cardTheme: CardThemeData(
          color: AppColors.card,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: const BorderSide(color: AppColors.border),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
            shape: const RoundedRectangleBorder(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            textStyle: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: AppColors.border),
            shape: const RoundedRectangleBorder(),
          ),
        ),
        dividerTheme: const DividerThemeData(
            color: AppColors.divider, thickness: 1),
        snackBarTheme: SnackBarThemeData(
          backgroundColor: AppColors.card,
          contentTextStyle:
              const TextStyle(color: Colors.white, fontSize: 14),
          shape: const RoundedRectangleBorder(),
          behavior: SnackBarBehavior.floating,
          elevation: 0,
        ),
        dataTableTheme: DataTableThemeData(
          headingRowColor: WidgetStateProperty.all(AppColors.surface),
          dataRowColor: WidgetStateProperty.resolveWith((s) =>
              s.contains(WidgetState.selected)
                  ? AppColors.primaryDim
                  : AppColors.card),
          headingTextStyle: const TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w600,
            fontSize: 11,
            letterSpacing: 0.6,
          ),
          dataTextStyle:
              const TextStyle(color: Colors.white, fontSize: 13),
          dividerThickness: 1,
          decoration: const BoxDecoration(color: AppColors.card),
          columnSpacing: 24,
          horizontalMargin: 20,
        ),
      );
}
