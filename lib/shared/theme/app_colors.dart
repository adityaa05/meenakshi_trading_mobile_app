import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // 🌐 Primary Brand Colors (Updated Based on Logo)
  static const Color colorPrimary = Color(0xFF004B75); // Deep Teal Blue (M)
  static const Color colorSecondary = Color(0xFF00BCD4); // Aqua/Turquoise Drop
  static const Color accentColor = Color(0xFF2196F3); // Soft Bright Blue

  static const MaterialColor primarySwatch = MaterialColor(0xFF004B75, {
    50: Color(0xFFE1F3F9),
    100: Color(0xFFB3DEEE),
    200: Color(0xFF81CAE3),
    300: Color(0xFF4DB5D7),
    400: Color(0xFF26A4CE),
    500: colorPrimary,
    600: Color(0xFF004265),
    700: Color(0xFF003854),
    800: Color(0xFF002F44),
    900: Color(0xFF001F2B),
  });

  // 🧼 Backgrounds
  static const Color scaffoldBackgroundColor = Color(0xFFF0F7FB);
  static const Color background = Color(0xFFF8FAFC);
  static const Color cardBgColor = white;
  static const Color softWhite = Color(0xFFFDFDFD);
  static const Color offWhite = Color(0xFFF1F5F9);
  static const Color textFieldBgColor = Color(0xFFF1F5F9);

  // 🖤 Base Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // ⚪ Grayscale Palette
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // 🌈 Gradients (updated to match branding)
  static const Color gradientStart = Color(0xFF00BCD4); // Aqua
  static const Color gradientEnd = Color(0xFF004B75); // Deep Teal Blue

  // ✅ Status Colors
  static const Color successColor = Color(0xFF22C55E);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color infoColor = Color(0xFF3B82F6);
  static const Color warningColor = Color(0xFFF59E0B);

  // 💬 Status Backgrounds
  static const Color successBg = Color(0xFFE6F4EA);
  static const Color errorBg = Color(0xFFFDECEA);
  static const Color infoBg = Color(0xFFE8F1FB);

  // 🧩 UI Utility Colors
  static const Color border = grey200;
  static const Color iconColor = grey600;
  static const Color shadow = Color(0x1A000000);
  static const Color softShadow = Color(0x0D000000);
  static const Color dimText = grey400;

  // 📝 Text Semantic Colors
  static const Color commonLabelColor = grey700;
  static const Color commonValueColor = grey900;
  static const Color secondaryTextColor = grey500;
  static const Color commonHintColor = grey400;
  static const Color cancelBtnColor = grey800;
}
