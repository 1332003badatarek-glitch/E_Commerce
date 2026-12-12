import 'package:flutter/material.dart';

/// AppColors defines the semantic color palette for the Shoppe application,
/// extracted from the Figma Design System.
///
/// Organized cleanly into semantic groups:
/// - Primary Colors
/// - Secondary Colors
/// - Background & Surface Colors
/// - Typography / Text Colors
/// - Border & Divider Colors
/// - Feedback / State Colors
/// - Neutral / Grayscale Colors
class AppColors {
  // Private constructor to prevent instantiation.
  AppColors._();

  // ==========================================
  // Primary Palette
  // ==========================================
  /// Main Brand Color (Figma: #004CFF)
  static const Color primary = Color(0xFF004CFF);

  /// Primary Light / Deselected State (Figma: #89ACFF)
  static const Color primaryLight = Color(0xFF89ACFF);

  /// Primary Dark / Active Press State
  static const Color primaryDark = Color(0xFF0038BF);

  /// Soft Primary Container Fill (Figma: #E5EBFC - Profile action chips)
  static const Color primaryContainer = Color(0xFFE5EBFC);

  /// Primary Dark Text on Tinted Container (Figma: #0042E0 - To Pay/Receive/Review)
  static const Color primaryContainerText = Color(0xFF0042E0);

  /// Soft Primary Tint Badge (Figma: #DFE9FF - Shop item count chips)
  static const Color primaryTint = Color(0xFFDFE9FF);

  /// Ultra-Light Primary Tint (Figma: #F2F5FE - Decorative background blobs)
  static const Color primaryTintLight = Color(0xFFF2F5FE);

  // ==========================================
  // Secondary Palette
  // ==========================================
  /// Secondary Brand / Dark Neutral (Figma: #202020)
  static const Color secondary = Color(0xFF202020);

  /// Secondary Dark (Figma: Grey/100 -> #1F1F1F)
  static const Color secondaryDark = Color(0xFF1F1F1F);

  // ==========================================
  // Background & Surface
  // ==========================================
  /// Default screen canvas background
  static const Color background = Color(0xFFFFFFFF);

  /// Surface / Form Field Fill (Figma: Background/Grey -> #F8F8F8)
  static const Color surface = Color(0xFFF8F8F8);

  /// Surface White for cards, bottom bar, dialogs
  static const Color surfaceWhite = Color(0xFFFFFFFF);

  /// Subtle Surface Container Low (Figma: #F9F9F9 - Filter chips, icon containers)
  static const Color surfaceLow = Color(0xFFF9F9F9);

  /// Soft Off-White Surface High (Figma: #FCFCFE - Sheets & keyboard surfaces)
  static const Color surfaceHigh = Color(0xFFFCFCFE);

  // ==========================================
  // Text Colors
  // ==========================================
  /// Primary text color for titles and high-emphasis labels (Figma: #202020)
  static const Color textPrimary = Color(0xFF202020);

  /// Secondary text color for subtitles and medium-emphasis text (Figma: #707070)
  static const Color textSecondary = Color(0xFF707070);

  /// Placeholder & hint text color (Figma: Grey/20 -> #D2D2D2)
  static const Color textHint = Color(0xFFD2D2D2);

  /// Light text on primary or dark surfaces (Figma: #F3F3F3)
  static const Color textWhite = Color(0xFFF3F3F3);

  /// Muted grey icon / caption color (Figma: #898A8D)
  static const Color iconMuted = Color(0xFF898A8D);

  /// Search bar placeholder text color (Figma: #C7C7C7)
  static const Color searchHint = Color(0xFFC7C7C7);

  // ==========================================
  // Borders & Dividers
  // ==========================================
  /// Default border color (Figma: Grey/20 -> #D2D2D2)
  static const Color border = Color(0xFFD2D2D2);

  /// Subtle light divider
  static const Color borderLight = Color(0xFFE8E8E8);

  /// Subtle muted control border (Figma: #ADB3BC)
  static const Color borderMuted = Color(0xFFADB3BC);

  /// Focused input border
  static const Color borderFocus = primary;

  // ==========================================
  // Feedback & Status Colors
  // ==========================================
  /// Error & Danger state (Figma: #F81140)
  static const Color error = Color(0xFFF81140);

  /// Soft error / strike-through original price (Figma: #F1AEAE)
  static const Color errorContainer = Color(0xFFF1AEAE);

  /// Accent Pink / Gradient highlight (Figma: #FF5790)
  static const Color accentPink = Color(0xFFFF5790);

  /// Success state
  static const Color success = Color(0xFF00C569);

  /// Live badge green (Figma: #08C514 - Story Live badge)
  static const Color liveBadge = Color(0xFF08C514);

  /// Warning / Star Rating (Figma: #FFB21A)
  static const Color warning = Color(0xFFFFB21A);

  // ==========================================
  // Grayscale & Commons
  // ==========================================
  static const Color grey20 = Color(0xFFD2D2D2);
  static const Color grey100 = Color(0xFF1F1F1F);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;

  // ==========================================
  // Backward-Compatible Aliases
  // ==========================================
  static const Color red = error;
  static const Color whiteFirst = surfaceWhite;
  static const Color whiteSecond = surface;
  static const Color customWhite = textWhite;
  static const Color darkGrey = Color(0xFFA8A8A9);
  static const Color lightGrey = surface;
}
