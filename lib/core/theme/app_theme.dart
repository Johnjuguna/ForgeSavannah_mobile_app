import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_dimensions.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryGreen,
        brightness: Brightness.light,
        primary: AppColors.primaryGreen,
        secondary: AppColors.lightGreen,
        tertiary: AppColors.accentGreen,
        error: AppColors.danger,
        surface: AppColors.surfaceLight,
      ),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppColors.surfaceLight,
        elevation: AppDimensions.cardElevation,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          side: const BorderSide(color: AppColors.borderLight),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, AppDimensions.buttonHeight),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.backgroundGreen,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: const BorderSide(
            color: AppColors.lightGreen,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
      ),
      extensions: const [
        FsColors(
          danger:        AppColors.danger,
          dangerLight:   AppColors.dangerLight,
          warning:       AppColors.warning,
          warningLight:  AppColors.warningLight,
          success:       AppColors.success,
          successLight:  AppColors.successLight,
          info:          AppColors.info,
          infoLight:     AppColors.infoLight,
          textSecondary: AppColors.textSecondary,
          textTertiary:  AppColors.textTertiary,
          border:        AppColors.borderLight,
        ),
      ],
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryGreen,
        brightness: Brightness.dark,
        primary: AppColors.accentGreen,
        secondary: AppColors.lightGreen,
        surface: AppColors.surfaceDark,
      ),
      scaffoldBackgroundColor: AppColors.backgroundDark,
    );
  }
}

class FsColors extends ThemeExtension<FsColors> {
  const FsColors({
    required this.danger,
    required this.dangerLight,
    required this.warning,
    required this.warningLight,
    required this.success,
    required this.successLight,
    required this.info,
    required this.infoLight,
    required this.textSecondary,
    required this.textTertiary,
    required this.border,
  });

  final Color danger;
  final Color dangerLight;
  final Color warning;
  final Color warningLight;
  final Color success;
  final Color successLight;
  final Color info;
  final Color infoLight;
  final Color textSecondary;
  final Color textTertiary;
  final Color border;

  @override
  FsColors copyWith({
    Color? danger,
    Color? dangerLight,
    Color? warning,
    Color? warningLight,
    Color? success,
    Color? successLight,
    Color? info,
    Color? infoLight,
    Color? textSecondary,
    Color? textTertiary,
    Color? border,
  }) {
    return FsColors(
      danger:        danger        ?? this.danger,
      dangerLight:   dangerLight   ?? this.dangerLight,
      warning:       warning       ?? this.warning,
      warningLight:  warningLight  ?? this.warningLight,
      success:       success       ?? this.success,
      successLight:  successLight  ?? this.successLight,
      info:          info          ?? this.info,
      infoLight:     infoLight     ?? this.infoLight,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary:  textTertiary  ?? this.textTertiary,
      border:        border        ?? this.border,
    );
  }

  @override
  FsColors lerp(FsColors? other, double t) {
    if (other == null) return this;
    return FsColors(
      danger:        Color.lerp(danger,        other.danger,        t)!,
      dangerLight:   Color.lerp(dangerLight,   other.dangerLight,   t)!,
      warning:       Color.lerp(warning,       other.warning,       t)!,
      warningLight:  Color.lerp(warningLight,  other.warningLight,  t)!,
      success:       Color.lerp(success,       other.success,       t)!,
      successLight:  Color.lerp(successLight,  other.successLight,  t)!,
      info:          Color.lerp(info,          other.info,          t)!,
      infoLight:     Color.lerp(infoLight,     other.infoLight,     t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary:  Color.lerp(textTertiary,  other.textTertiary,  t)!,
      border:        Color.lerp(border,        other.border,        t)!,
    );
  }
}
