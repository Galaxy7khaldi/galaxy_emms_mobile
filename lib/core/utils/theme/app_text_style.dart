import 'package:flutter/material.dart';

/// Font weights shared by the Arabic and English application typography.
abstract final class AppTextStyles {
  static const String englishFontFamily = 'Roboto';
  static const String arabicFontFamily = 'IBMPlexSansArabic';

  static String fontFamilyFor(Locale locale) =>
      locale.languageCode == 'ar' ? arabicFontFamily : englishFontFamily;

  // Roboto has no ExtraLight asset, so English uses its Light weight.
  static TextStyle extraLight({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: isArabic ? FontWeight.w200 : FontWeight.w300,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle light({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: FontWeight.w300,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle regular({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: FontWeight.w400,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle medium({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: FontWeight.w500,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle semiBold({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: FontWeight.w600,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle bold({
    required bool isArabic,
    double fontSize = 16,
    Color? color,
    double? height,
  }) => _style(
    isArabic: isArabic,
    fontWeight: FontWeight.w700,
    fontSize: fontSize,
    color: color,
    height: height,
  );

  static TextStyle _style({
    required bool isArabic,
    required FontWeight fontWeight,
    required double fontSize,
    Color? color,
    double? height,
  }) => TextStyle(
    fontFamily: isArabic ? arabicFontFamily : englishFontFamily,
    fontFamilyFallback: [isArabic ? englishFontFamily : arabicFontFamily],
    fontWeight: fontWeight,
    fontSize: fontSize,
    height: height ?? (isArabic ? 1.45 : 1.3),
    color: color,
  );
}
