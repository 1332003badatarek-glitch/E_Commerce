import 'package:flutter/material.dart';
import 'app_colors.dart';

/// AppTextStyles defines the typographic scale extracted directly
/// from the Figma design system (Shoppe Mobile App).
///
/// Fonts in the Design System:
/// - Raleway: Used for display headings and bold titles.
/// - Nunito Sans: Used for hero buttons, subtitles, body text, and actions.
/// - Poppins: Used for input fields, form placeholders, and captions.
/// - Montserrat: Provided as safe fallback font registered in pubspec.yaml.
class AppTextStyles {
  // Private constructor to prevent instantiation.
  AppTextStyles._();

  // Font family names
  static const String fontFamilyRaleway = 'Raleway';
  static const String fontFamilyNunitoSans = 'Nunito Sans';
  static const String fontFamilyPoppins = 'Poppins';
  static const String fontFamilyDefault = 'Montserrat';

  static const List<String> fontFallbacks = [fontFamilyDefault];

  // ==========================================
  // Display & Hero Titles (Raleway - Bold)
  // ==========================================
  /// 52px Bold Title (Figma: "Login", tracking -0.52px)
  static const TextStyle displayHero52Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 52,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.52,
  );

  /// 50px Bold Title (Figma: "Create Account", tracking -0.50px, height 54/50)
  static const TextStyle displayHero50Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 50,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    height: 54 / 50,
    letterSpacing: -0.50,
  );

  /// 36px Bold Heading
  static const TextStyle heading36Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.36,
  );

  /// 28px Bold Heading
  static const TextStyle heading28Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.28,
  );

  /// 24px Bold Heading
  static const TextStyle heading24Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    letterSpacing: -0.24,
  );

  // ==========================================
  // Subtitles & Section Titles (Nunito Sans)
  // ==========================================
  /// 19px Light (Figma: "Good to see you back!", height 35/19)
  static const TextStyle subtitle19Light = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 19,
    fontWeight: FontWeight.w300,
    color: AppColors.textPrimary,
    height: 35 / 19,
  );

  /// 18px SemiBold
  static const TextStyle title18SemiBold = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  /// 16px Medium
  static const TextStyle title16Medium = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );

  // ==========================================
  // Button Typography (Nunito Sans)
  // ==========================================
  /// 22px Light / Medium (Figma: "Next" / "Done" Primary Button, height 31/22)
  static const TextStyle buttonLarge22Light = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 22,
    fontWeight: FontWeight.w300,
    color: AppColors.textWhite,
    height: 31 / 22,
  );

  /// 16px Light / Medium (Figma: "Buy now" / "Add to cart", height 25/16)
  static const TextStyle buttonMedium16Light = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: AppColors.textWhite,
    height: 25 / 16,
  );

  /// 15px Light (Figma: "Cancel" Action, opacity 90%, height 26/15)
  static const TextStyle buttonCancel15Light = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 15,
    fontWeight: FontWeight.w300,
    color: AppColors.textPrimary,
    height: 26 / 15,
  );

  // ==========================================
  // Form & Inputs (Poppins)
  // ==========================================
  /// 14px Medium (Figma: "Email" / "Password" Placeholder, height 1.4)
  static const TextStyle inputPlaceholder14Medium = TextStyle(
    fontFamily: fontFamilyPoppins,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textHint,
    height: 1.4,
  );

  /// 14px Medium Entered Input Text
  static const TextStyle inputText14Medium = TextStyle(
    fontFamily: fontFamilyPoppins,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
    height: 1.4,
  );

  /// 12px Medium Form Error Text
  static const TextStyle inputError12Medium = TextStyle(
    fontFamily: fontFamilyPoppins,
    fontFamilyFallback: fontFallbacks,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.error,
    height: 1.4,
  );

  // ==========================================
  // Body & Content (Nunito Sans)
  // ==========================================
  /// 16px Regular Body
  static const TextStyle body16Regular = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
  );

  /// 14px Regular Body
  static const TextStyle body14Regular = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  /// 14px SemiBold (Figma Status Bar & badges)
  static const TextStyle label14SemiBold = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  /// 13px Bold (Figma: "-20%" Discount Badge)
  static const TextStyle discount13Bold = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.textWhite,
    letterSpacing: -0.13,
  );

  /// 12px Regular Caption
  static const TextStyle caption12Regular = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
  );

  // ==========================================
  // Backward-Compatible Aliases
  // ==========================================
  static const TextStyle font36BoldBlack = heading36Bold;
  static const TextStyle font18SemiBoldBlack = title18SemiBold;
  static const TextStyle font14SemiBoldBlack = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  static const TextStyle font12MediumBlack = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textPrimary,
  );
  static const TextStyle font12SemiBoldPrimary = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
  static const TextStyle font12RegularGrey = caption12Regular;
  static const TextStyle font10RegularDiscountOrange = TextStyle(
    fontFamily: fontFamilyRaleway,
    fontFamilyFallback: fontFallbacks,
    fontSize: 10,
    fontWeight: FontWeight.w400,
    color: AppColors.accentPink,
  );
  static const TextStyle font14SimiBoldWhite = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
  );
  static const TextStyle font14SemiBoldGrey = TextStyle(
    fontFamily: fontFamilyPoppins,
    fontFamilyFallback: fontFallbacks,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textHint,
  );
  static const TextStyle font20SimiBoldWhite = TextStyle(
    fontFamily: fontFamilyNunitoSans,
    fontFamilyFallback: fontFallbacks,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textWhite,
  );
}
