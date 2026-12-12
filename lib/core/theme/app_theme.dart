import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';
import 'app_text_styles.dart';

/// AppTheme provides the Material 3 theme configuration for the application,
/// meticulously extracted from the Figma Design System.
///
/// Ensures clean separation of concerns, consistent component styling,
/// and adherence to Flutter and Dart best practices.
class AppTheme {
  // Private constructor to prevent instantiation.
  AppTheme._();

  /// Returns the configured light [ThemeData] according to the Figma specs.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: AppTextStyles.fontFamilyDefault,

      // ==========================================
      // Color Scheme (Material 3 - Light Mode)
      // ==========================================
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: AppColors.textWhite,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.primaryContainerText,
        secondary: AppColors.secondary,
        onSecondary: AppColors.textWhite,
        secondaryContainer: AppColors.surface,
        onSecondaryContainer: AppColors.textPrimary,
        tertiary: AppColors.accentPink,
        onTertiary: AppColors.white,
        error: AppColors.error,
        onError: AppColors.white,
        errorContainer: AppColors.errorContainer,
        onErrorContainer: AppColors.textPrimary,
        surface: AppColors.background,
        onSurface: AppColors.textPrimary,
        onSurfaceVariant: AppColors.textSecondary,
        surfaceContainerLowest: AppColors.white,
        surfaceContainerLow: AppColors.surfaceLow,
        surfaceContainer: AppColors.surface,
        surfaceContainerHigh: AppColors.surfaceHigh,
        surfaceContainerHighest: AppColors.textWhite,
        outline: AppColors.border,
        outlineVariant: AppColors.borderLight,
        shadow: AppColors.black,
        scrim: AppColors.black,
      ),

      // ==========================================
      // Typography Scale
      // ==========================================
      textTheme: const TextTheme(
        displayLarge: AppTextStyles.displayHero52Bold,
        displayMedium: AppTextStyles.displayHero50Bold,
        displaySmall: AppTextStyles.heading36Bold,
        headlineLarge: AppTextStyles.heading28Bold,
        headlineMedium: AppTextStyles.heading24Bold,
        headlineSmall: AppTextStyles.title18SemiBold,
        titleLarge: AppTextStyles.subtitle19Light,
        titleMedium: AppTextStyles.title16Medium,
        titleSmall: AppTextStyles.buttonMedium16Light,
        bodyLarge: AppTextStyles.body16Regular,
        bodyMedium: AppTextStyles.body14Regular,
        bodySmall: AppTextStyles.caption12Regular,
        labelLarge: AppTextStyles.buttonLarge22Light,
        labelMedium: AppTextStyles.label14SemiBold,
        labelSmall: AppTextStyles.caption12Regular,
      ),

      // ==========================================
      // Input Fields & Forms (Figma: #F8F8F8 fill, rounded-pill)
      // ==========================================
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: AppDimensions.paddingInput,
        hintStyle: AppTextStyles.inputPlaceholder14Medium,
        labelStyle: AppTextStyles.inputText14Medium,
        errorStyle: AppTextStyles.inputError12Medium,
        border: const OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide.none,
        ),
        enabledBorder: const OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide.none,
        ),
        focusedBorder: const OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(
            color: AppColors.borderFocus,
            width: 1.5,
          ),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),
        focusedErrorBorder: const OutlineInputBorder(
          borderRadius: AppDimensions.borderRadiusPill,
          borderSide: BorderSide(
            color: AppColors.error,
            width: 1.5,
          ),
        ),
      ),

      // ==========================================
      // Elevated Buttons (Figma: Next/Done button - 61px height, 16px radius)
      // ==========================================
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.textWhite,
          disabledBackgroundColor: AppColors.primaryLight,
          disabledForegroundColor: AppColors.textWhite.withValues(alpha: 0.7),
          elevation: 0,
          minimumSize: const Size(
            double.infinity,
            AppDimensions.buttonHeightLarge,
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: AppDimensions.borderRadiusLarge,
          ),
          textStyle: AppTextStyles.buttonLarge22Light,
        ),
      ),

      // ==========================================
      // App Bar Theme
      // ==========================================
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: AppTextStyles.title18SemiBold,
      ),

      // ==========================================
      // Divider Theme
      // ==========================================
      dividerTheme: const DividerThemeData(
        color: AppColors.borderLight,
        thickness: 1,
        space: 1,
      ),
    );
  }
}
