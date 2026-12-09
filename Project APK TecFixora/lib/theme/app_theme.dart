import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Tema global OmahServis.
///
/// Font utama: Plus Jakarta Sans (sesuai PRD), sudut kartu 16px, tombol 14px
/// dengan tinggi 52px. Font di-bundle di `assets/fonts` supaya tetap tampil
/// sama walau perangkat sedang offline.
abstract final class AppTheme {
  static const String fontFamily = 'PlusJakartaSans';

  static const double cardRadius = 16;
  static const double buttonRadius = 14;
  static const double buttonHeight = 52;

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: fontFamily,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navy,
        primary: AppColors.navy,
        secondary: AppColors.orange,
        surface: AppColors.background,
        error: AppColors.red,
      ),
      scaffoldBackgroundColor: AppColors.background,
    );

    final textTheme = base.textTheme.apply(
      bodyColor: AppColors.navyDark,
      displayColor: AppColors.navyDark,
      fontFamily: fontFamily,
    );

    return base.copyWith(
      textTheme: textTheme,
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: fontFamily),
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.navy,
          foregroundColor: AppColors.white,
          minimumSize: const Size.fromHeight(buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            fontFamily: fontFamily,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        hintStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: AppColors.grayLight,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14),
        border: _inputBorder(AppColors.border),
        enabledBorder: _inputBorder(AppColors.border),
        focusedBorder: _inputBorder(AppColors.navy),
      ),
    );
  }

  static OutlineInputBorder _inputBorder(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(buttonRadius),
    borderSide: BorderSide(color: color, width: 1.2),
  );
}
