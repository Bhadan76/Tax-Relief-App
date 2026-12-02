import 'package:flutter/material.dart';

/// Consistent spacing, radius, and elevation tokens.
abstract final class AppDimensions {
  // Horizontal Screen Gutters
  static const double authHorizontalPadding = 28.0;
  static const double homeHorizontalPadding = 16.0;

  // Component Heights & Sizes
  static const double inputHeight = 46.0;
  static const double buttonHeight = 56.0;
  static const double buttonCompactHeight = 52.0;
  static const double backButtonSize = 32.0;
  static const double otpBoxWidth = 54.0;
  static const double otpBoxHeight = 60.0;
  static const double bottomNavHeight = 69.0;
  static const double chatFabSize = 52.0;

  // Radii
  static const double radiusPill = 9999.0;
  static const double radiusInput = 33.0;
  static const double radiusNav = 28.0;
  static const double radiusTrialCard = 26.0;
  static const double radiusModal = 20.0;
  static const double radiusCard = 16.0;
  static const double radiusIcon = 12.0;
  static const double radiusOtp = 16.0;

  // Shadows
  static const List<BoxShadow> primaryButtonShadow = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 15,
      offset: Offset(0, 10),
      spreadRadius: -3,
    ),
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 6,
      offset: Offset(0, 4),
      spreadRadius: -4,
    ),
  ];

  static const List<BoxShadow> inputShadow = [
    BoxShadow(color: Color(0x3DE4E5E7), blurRadius: 2, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x0A160C2D),
      blurRadius: 20,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0x05160C2D),
      blurRadius: 6,
      offset: Offset(0, 2),
      spreadRadius: -1,
    ),
  ];

  static const List<BoxShadow> chipShadow = [
    BoxShadow(color: Color(0x1400478F), blurRadius: 14, offset: Offset(0, 4)),
    BoxShadow(color: Color(0x05000000), blurRadius: 3, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> bottomNavShadow = [
    BoxShadow(color: Color(0x0D000000), blurRadius: 10, offset: Offset(0, -4)),
  ];

  static const List<BoxShadow> chatFabShadow = [
    BoxShadow(
      color: Color(0x590D0E1A),
      blurRadius: 21.6,
      offset: Offset(0, 8.6),
      spreadRadius: -2.1,
    ),
  ];
}
