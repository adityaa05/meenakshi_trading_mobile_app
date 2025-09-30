import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../services/secure_storage_service.dart';
import '../globals.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'app_text_theme.dart';

final appThemeProvider = StateNotifierProvider<AppThemeModeNotifier, ThemeMode>(
  (ref) => AppThemeModeNotifier(),
);

class AppThemeModeNotifier extends StateNotifier<ThemeMode> {
  AppThemeModeNotifier() : super(ThemeMode.light);

  Future<void> toggleTheme() async {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await secureStorage.write(appThemeStorageKey, state.name);
  }

  void getCurrentTheme() async {
    final theme = await secureStorage.read(appThemeStorageKey);
    state = ThemeMode.values.byName(theme ?? 'light');
    setSystemUIOverlayStyle();
  }

  void setSystemUIOverlayStyle() {
    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: AppColors.colorPrimary,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: state == ThemeMode.dark
          ? AppColors.primarySwatch.shade700
          : AppColors.colorPrimary,
      systemNavigationBarIconBrightness: Brightness.light,
    );
    SystemChrome.setSystemUIOverlayStyle(overlayStyle);
  }
}

class AppTheme {
  /// Light Theme
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
      primaryColor: AppColors.colorPrimary,
      primarySwatch: AppColors.primarySwatch,
      textTheme: TextThemes.textTheme,
      primaryTextTheme: TextThemes.primaryTextTheme,
      colorScheme: const ColorScheme.light(
        primary: AppColors.colorPrimary,
        onPrimary: AppColors.white,
        secondary: AppColors.colorSecondary,
        onSecondary: AppColors.white,
        error: AppColors.errorColor,
        onError: AppColors.white,
        surface: AppColors.scaffoldBackgroundColor,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.colorPrimary,
        iconTheme: IconThemeData(color: AppColors.white),
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.textFieldBgColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.grey300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.colorPrimary, width: 1.5),
        ),
        hintStyle: AppTextStyles.hint,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.colorPrimary,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTextStyles.labelMedium,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.cardBgColor,
        margin: EdgeInsets.all(8),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.offWhite,
        labelStyle: AppTextStyles.bodySmall,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  /// Dark Theme
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.grey900,
      primaryColor: AppColors.colorPrimary,
      primarySwatch: AppColors.primarySwatch,
      textTheme: TextThemes.darkTextTheme,
      primaryTextTheme: TextThemes.primaryTextTheme,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.colorPrimary,
        onPrimary: AppColors.white,
        secondary: AppColors.colorSecondary,
        onSecondary: AppColors.white,
        error: AppColors.errorColor,
        onError: AppColors.white,
        surface: AppColors.grey900,
      ),
      appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: AppColors.primarySwatch,
        iconTheme: IconThemeData(color: AppColors.white),
        titleTextStyle: AppTextStyles.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.grey800,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.grey700),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.grey700),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: AppColors.colorPrimary, width: 1.5),
        ),
        hintStyle: AppTextStyles.hint.copyWith(color: AppColors.grey400),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.colorPrimary,
          foregroundColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: AppTextStyles.labelMedium,
        ),
      ),
      cardTheme: const CardThemeData(
        color: AppColors.grey800,
        margin: EdgeInsets.all(8),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.grey800,
        labelStyle: AppTextStyles.bodySmall.copyWith(color: AppColors.white),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  /// Default button style (optional)
  static ButtonStyle get buttonStyle {
    return ButtonStyle(
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      ),
      overlayColor: WidgetStatePropertyAll(
        AppColors.white.withValues(alpha: .1),
      ),
      backgroundColor: const WidgetStatePropertyAll(AppColors.colorPrimary),
      foregroundColor: const WidgetStatePropertyAll(AppColors.white),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      textStyle: WidgetStatePropertyAll(AppTextStyles.labelMedium),
    );
  }
}
