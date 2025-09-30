import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

class TextThemes {
  /// Main light text theme
  static TextTheme get textTheme {
    return const TextTheme(
      displayLarge: AppTextStyles.h1,
      displayMedium: AppTextStyles.h2,
      displaySmall: AppTextStyles.h3,
      headlineLarge: AppTextStyles.h4,
      headlineMedium: AppTextStyles.h5,
      headlineSmall: AppTextStyles.h6,
      titleLarge: AppTextStyles.titleLarge,
      titleMedium: AppTextStyles.titleMedium,
      titleSmall: AppTextStyles.titleSmall,
      bodyLarge: AppTextStyles.bodyLarge,
      bodyMedium: AppTextStyles.bodyMedium,
      bodySmall: AppTextStyles.bodySmall,
      labelLarge: AppTextStyles.labelLarge,
      labelMedium: AppTextStyles.labelMedium,
      labelSmall: AppTextStyles.labelSmall,
    );
  }

  /// Dark mode text theme
  static TextTheme get darkTextTheme {
    return textTheme.apply(
      bodyColor: AppColors.white,
      displayColor: AppColors.white,
    );
  }

  /// Primary theme (used for app bars, etc.)
  static TextTheme get primaryTextTheme {
    return textTheme.apply(
      bodyColor: AppColors.commonValueColor,
      displayColor: AppColors.commonValueColor,
    );
  }
}
