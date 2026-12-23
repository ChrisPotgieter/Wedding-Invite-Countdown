import 'package:flutter/material.dart';
import 'package:weddingsite2/core/theme/app_colors.dart';
import 'package:weddingsite2/core/theme/app_text_styles.dart';

// Global [ThemeData] for Material widgets.
class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.charcoal,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        secondary: AppColors.fireflyGold,
        surface: AppColors.charcoal,
        onPrimary: AppColors.black,
        onSecondary: AppColors.black,
        onSurface: AppColors.white,
      ),
      textTheme: TextTheme(
        displayLarge: AppTextStyles.display(),
        headlineMedium: AppTextStyles.heading(),
        bodyMedium: AppTextStyles.body(),
        labelLarge: AppTextStyles.button(),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.dialogScrim,
      ),
    );
  }
}
