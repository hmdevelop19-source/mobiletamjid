import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  // Headlines with Newsreader serif (Regal Islamic aesthetic)
  static TextStyle headlineLg({Color color = AppColors.primary}) =>
      GoogleFonts.newsreader(
        fontSize: 30,
        fontWeight: FontWeight.w600,
        height: 1.25,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle headlineMd({Color color = AppColors.primary}) =>
      GoogleFonts.newsreader(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle headlineSm({Color color = AppColors.primary}) =>
      GoogleFonts.newsreader(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: color,
      );

  // Modern Clean Sans (Manrope / Plus Jakarta Sans) for UI elements
  static TextStyle titleLg({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        height: 1.4,
        color: color,
      );

  static TextStyle titleMd({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.45,
        color: color,
      );

  static TextStyle titleSm({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: color,
      );

  static TextStyle bodyLg({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle bodyMd({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: color,
      );

  static TextStyle bodySm({Color color = AppColors.onSurfaceVariant}) =>
      GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.4,
        color: color,
      );

  static TextStyle labelLg({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: color,
      );

  static TextStyle labelMd({Color color = AppColors.onSurface}) =>
      GoogleFonts.manrope(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: color,
      );

  static TextStyle labelSm({Color color = AppColors.onSurfaceVariant}) =>
      GoogleFonts.manrope(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.4,
        color: color,
      );
}
