import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

/// Typography styles (Plus Jakarta Sans,
/// Manrope, Playfair Display, Inter).
abstract final class AppTextStyles {
  static TextStyle get editorialDisplay => GoogleFonts.playfairDisplay(
    fontSize: 38,
    fontWeight: FontWeight.w600,
    height: 1.02,
    letterSpacing: -0.775,
    color: AppColors.buttonDarkAlt,
  );

  static TextStyle get editorialDisplayItalic => GoogleFonts.playfairDisplay(
    fontSize: 38,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    height: 1.02,
    letterSpacing: -0.775,
    color: AppColors.buttonDarkAlt,
  );

  static TextStyle get kicker => GoogleFonts.manrope(
    fontSize: 10,
    fontWeight: FontWeight.w800,
    letterSpacing: 1.0,
    color: AppColors.primaryTeal,
  );

  static TextStyle get authHeadline => GoogleFonts.manrope(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    height: 1.4,
    color: AppColors.textNavy,
  );

  static TextStyle get recoveryHeadline => GoogleFonts.manrope(
    fontSize: 30,
    fontWeight: FontWeight.w800,
    height: 1.2,
    color: AppColors.textNavy,
  );

  static TextStyle get appBarTitle => GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.45,
    color: AppColors.textPrimary,
  );

  static TextStyle get fieldLabel => GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.24,
    color: AppColors.textGreyLabel,
  );

  static TextStyle get fieldInput => GoogleFonts.manrope(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: -0.14,
    color: AppColors.textInput,
  );

  static TextStyle get fieldHint => GoogleFonts.manrope(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: -0.14,
    color: AppColors.textHint,
  );

  static TextStyle get buttonPrimary => GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle get heroTitle => GoogleFonts.plusJakartaSans(
    fontSize: 31,
    fontWeight: FontWeight.w600,
    height: 1.12,
    letterSpacing: -0.775,
    color: AppColors.textHeading,
  );

  static TextStyle get sectionTitle => GoogleFonts.plusJakartaSans(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle get bodyMuted => GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textSecondary,
  );
}
