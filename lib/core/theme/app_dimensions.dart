import 'package:flutter/material.dart';

/// AppDimensions defines the standard layout dimensions, radii, padding,
/// and spacing tokens extracted from the Figma Design System.
///
/// Follows Clean Architecture and Flutter best practices with static constants
/// and a private constructor to prevent instantiation.
class AppDimensions {
  // Private constructor to prevent instantiation.
  AppDimensions._();

  // ==========================================
  // Border Radius Values
  // ==========================================
  /// Small radius: 5.0 (Figma: Discount badge, small tags)
  static const double radiusSmall = 5.0;

  /// Medium radius: 11.0 (Figma: Action buttons like "Buy Now", "Add to Cart")
  static const double radiusMedium = 11.0;

  /// Large radius: 16.0 (Figma: Primary buttons like "Next", "Done")
  static const double radiusLarge = 16.0;

  /// Pill radius: 60.0 (Figma: Form input fields rounded-[59.2px])
  static const double radiusPill = 60.0;

  /// Full circular radius: 999.0
  static const double radiusCircle = 999.0;

  // Pre-constructed BorderRadius objects
  static const BorderRadius borderRadiusSmall =
      BorderRadius.all(Radius.circular(radiusSmall));
  static const BorderRadius borderRadiusMedium =
      BorderRadius.all(Radius.circular(radiusMedium));
  static const BorderRadius borderRadiusLarge =
      BorderRadius.all(Radius.circular(radiusLarge));
  static const BorderRadius borderRadiusPill =
      BorderRadius.all(Radius.circular(radiusPill));
  static const BorderRadius borderRadiusCircle =
      BorderRadius.all(Radius.circular(radiusCircle));

  // ==========================================
  // Padding & Insets
  // ==========================================
  /// Screen horizontal margin: 20.0
  static const double screenPaddingH = 20.0;

  /// Alternative screen margin: 30.0 (Figma: Large titles & photo upload)
  static const double screenPaddingHLarge = 30.0;

  /// Form input content padding
  static const double inputPaddingH = 20.0;
  static const double inputPaddingV = 16.0;

  /// Button padding
  static const double buttonPaddingH = 24.0;
  static const double buttonPaddingV = 16.0;

  // Pre-constructed EdgeInsets constants
  static const EdgeInsets paddingZero = EdgeInsets.zero;
  static const EdgeInsets paddingScreenHorizontal =
      EdgeInsets.symmetric(horizontal: screenPaddingH);
  static const EdgeInsets paddingInput =
      EdgeInsets.symmetric(horizontal: inputPaddingH, vertical: inputPaddingV);
  static const EdgeInsets paddingAll8 = EdgeInsets.all(8.0);
  static const EdgeInsets paddingAll12 = EdgeInsets.all(12.0);
  static const EdgeInsets paddingAll16 = EdgeInsets.all(16.0);
  static const EdgeInsets paddingAll20 = EdgeInsets.all(20.0);

  // ==========================================
  // Spacing Scale
  // ==========================================
  static const double spacing2 = 2.0;
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing10 = 10.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing64 = 64.0;

  // ==========================================
  // Component Standard Heights & Sizes
  // ==========================================
  /// Primary Hero Button height (Figma: 61px)
  static const double buttonHeightLarge = 61.0;

  /// Secondary / Action Button height (Figma: 40px)
  static const double buttonHeightMedium = 40.0;

  /// Standard Primary Button width (Figma: 335px)
  static const double buttonWidthLarge = 335.0;

  /// Form Input Field height (Figma: ~52px)
  static const double inputHeight = 52.0;

  /// User Avatar / Upload photo diameter (Figma: 90px)
  static const double avatarSize = 90.0;

  /// iOS Light Status Bar height (Figma: 44px)
  static const double statusBarHeight = 44.0;

  /// Bottom Home Indicator bar height (Figma: 5px)
  static const double homeIndicatorHeight = 5.0;

  /// Icon sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
}
