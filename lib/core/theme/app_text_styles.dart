import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weddingsite2/core/theme/app_colors.dart';

// Shared typography helpers. Pass [fontSize] when a layout needs a responsive size.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle display({
    Color color = AppColors.white,
    double fontSize = 70,
    FontWeight fontWeight = FontWeight.w400,
    double letterSpacing = 2,
    double? height,
  }) {
    return GoogleFonts.cinzelDecorative(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle monogram({
    Color color = AppColors.white,
    double fontSize = 50,
    FontWeight fontWeight = FontWeight.w400,
  }) {
    return GoogleFonts.licorice(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle heading({
    Color color = AppColors.gold,
    double fontSize = 30,
    FontWeight fontWeight = FontWeight.w400,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.playfairDisplay(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle body({
    Color color = AppColors.white,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.w400,
    double height = 1.6,
    double? letterSpacing,
  }) {
    return GoogleFonts.lora(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle countdown({
    Color color = AppColors.gold,
    double fontSize = 48,
    FontWeight fontWeight = FontWeight.w600,
  }) {
    return GoogleFonts.lora(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

  static TextStyle caption({
    Color color = AppColors.white70,
    double fontSize = 16,
    double letterSpacing = 1.5,
  }) {
    return GoogleFonts.lora(
      color: color,
      fontSize: fontSize,
      letterSpacing: letterSpacing,
    );
  }

  static TextStyle button({
    Color color = AppColors.white,
    double fontSize = 16,
    FontWeight fontWeight = FontWeight.bold,
    double letterSpacing = 1.2,
  }) {
    return GoogleFonts.lora(
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
    );
  }
}
