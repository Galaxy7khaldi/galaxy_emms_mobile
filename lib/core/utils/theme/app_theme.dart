import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_style.dart';

abstract final class AppTheme {
  static final ThemeData lightTheme = _build(isDark: false, isArabic: false);
  static final ThemeData darkTheme = _build(isDark: true, isArabic: false);
  static final ThemeData lightArabicTheme = _build(
    isDark: false,
    isArabic: true,
  );
  static final ThemeData darkArabicTheme = _build(isDark: true, isArabic: true);

  static ThemeData forLocale(Locale locale, {required bool isDark}) {
    final isArabic = locale.languageCode == 'ar';
    if (isDark) return isArabic ? darkArabicTheme : darkTheme;
    return isArabic ? lightArabicTheme : lightTheme;
  }

  static ThemeData _build({required bool isDark, required bool isArabic}) {
    final background = isDark
        ? AppColors.darkBackgroundColor
        : AppColors.lightBackgroundColor;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final container = isDark
        ? AppColors.darkContainer
        : AppColors.lightContainer;
    final title = isDark ? AppColors.darkTitleText : AppColors.lightTitleText;
    final subtitle = isDark
        ? AppColors.darkSubTitleText
        : AppColors.lightSubTitleText;
    final label = isDark ? AppColors.darkLabelText : AppColors.lightLabelText;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;
    final divider = isDark ? AppColors.darkDivider : AppColors.lightDivider;
    final disabled = isDark ? AppColors.darkDisabled : AppColors.lightDisabled;
    final primary = isDark
        ? AppColors.primaryLightColor
        : AppColors.primaryColor;
    final onPrimary = isDark
        ? AppColors.darkBackgroundColor
        : AppColors.lightSurface;
    final primaryContainer = isDark
        ? AppColors.darkPrimaryContainer
        : AppColors.lightPrimaryContainer;
    final errorContainer = isDark
        ? AppColors.darkErrorContainer
        : AppColors.lightErrorContainer;
    final textTheme = TextTheme(
      displayLarge: AppTextStyles.bold(
        isArabic: isArabic,
        fontSize: 48,
        color: title,
      ),
      displayMedium: AppTextStyles.bold(
        isArabic: isArabic,
        fontSize: 40,
        color: title,
      ),
      displaySmall: AppTextStyles.bold(
        isArabic: isArabic,
        fontSize: 34,
        color: title,
      ),
      headlineLarge: AppTextStyles.bold(
        isArabic: isArabic,
        fontSize: 30,
        color: title,
      ),
      headlineMedium: AppTextStyles.semiBold(
        isArabic: isArabic,
        fontSize: 26,
        color: title,
      ),
      headlineSmall: AppTextStyles.semiBold(
        isArabic: isArabic,
        fontSize: 22,
        color: title,
      ),
      titleLarge: AppTextStyles.semiBold(
        isArabic: isArabic,
        fontSize: 20,
        color: title,
      ),
      titleMedium: AppTextStyles.semiBold(
        isArabic: isArabic,
        fontSize: 18,
        color: title,
      ),
      titleSmall: AppTextStyles.medium(isArabic: isArabic, color: subtitle),
      bodyLarge: AppTextStyles.regular(isArabic: isArabic, color: subtitle),
      bodyMedium: AppTextStyles.regular(
        isArabic: isArabic,
        fontSize: 14,
        color: subtitle,
      ),
      bodySmall: AppTextStyles.regular(
        isArabic: isArabic,
        fontSize: 12,
        color: label,
      ),
      labelLarge: AppTextStyles.semiBold(
        isArabic: isArabic,
        fontSize: 14,
        color: title,
      ),
      labelMedium: AppTextStyles.medium(
        isArabic: isArabic,
        fontSize: 12,
        color: label,
      ),
      labelSmall: AppTextStyles.medium(
        isArabic: isArabic,
        fontSize: 11,
        color: label,
      ),
    );
    final colorScheme = ColorScheme(
      brightness: isDark ? Brightness.dark : Brightness.light,
      primary: primary,
      onPrimary: onPrimary,
      primaryContainer: primaryContainer,
      onPrimaryContainer: title,
      secondary: AppColors.secondaryColor,
      onSecondary: AppColors.lightSurface,
      error: AppColors.errorColor,
      onError: AppColors.lightSurface,
      errorContainer: errorContainer,
      onErrorContainer: title,
      surface: surface,
      onSurface: title,
      onSurfaceVariant: subtitle,
      outline: border,
      outlineVariant: divider,
    );

    OutlineInputBorder inputBorder(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      fontFamily: isArabic
          ? AppTextStyles.arabicFontFamily
          : AppTextStyles.englishFontFamily,
      textTheme: textTheme,
      primaryTextTheme: textTheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      cardColor: surface,
      dividerColor: divider,
      disabledColor: disabled,
      iconTheme: IconThemeData(color: subtitle),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: title,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
        iconTheme: IconThemeData(color: title),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        labelStyle: textTheme.bodyMedium?.copyWith(color: label),
        hintStyle: textTheme.bodyMedium?.copyWith(color: label),
        helperStyle: textTheme.bodySmall,
        errorStyle: textTheme.bodySmall?.copyWith(color: AppColors.errorColor),
        enabledBorder: inputBorder(border),
        focusedBorder: inputBorder(primary),
        errorBorder: inputBorder(AppColors.errorColor),
        focusedErrorBorder: inputBorder(AppColors.errorColor),
        disabledBorder: inputBorder(disabled),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          disabledBackgroundColor: container,
          disabledForegroundColor: disabled,
          textStyle: textTheme.labelLarge?.copyWith(color: onPrimary),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primary,
          disabledForegroundColor: disabled,
          side: BorderSide(color: border),
          textStyle: textTheme.labelLarge?.copyWith(color: primary),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primary,
          disabledForegroundColor: disabled,
          textStyle: textTheme.labelLarge?.copyWith(color: primary),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: border),
        ),
      ),
      dividerTheme: DividerThemeData(color: divider, thickness: 1, space: 1),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primary,
        unselectedItemColor: label,
        selectedLabelStyle: textTheme.labelMedium,
        unselectedLabelStyle: textTheme.labelMedium,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelMedium?.copyWith(
            color: states.contains(WidgetState.selected) ? primary : label,
          ),
        ),
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        titleTextStyle: textTheme.titleLarge,
        contentTextStyle: textTheme.bodyMedium,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: title,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: background),
        actionTextColor: isDark
            ? AppColors.primaryDarkColor
            : AppColors.primaryLightColor,
        behavior: SnackBarBehavior.floating,
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? states.contains(WidgetState.selected)
                    ? disabled
                    : surface
              : states.contains(WidgetState.selected)
              ? primary
              : surface,
        ),
        checkColor: WidgetStatePropertyAll(onPrimary),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith(
          (states) =>
              states.contains(WidgetState.disabled) ? disabled : primary,
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? disabled
              : states.contains(WidgetState.selected)
              ? onPrimary
              : surface,
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? container
              : states.contains(WidgetState.selected)
              ? primary
              : border,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: onPrimary,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: primary),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        modalBackgroundColor: surface,
      ),
      listTileTheme: ListTileThemeData(
        iconColor: subtitle,
        textColor: title,
        titleTextStyle: textTheme.titleMedium,
        subtitleTextStyle: textTheme.bodyMedium,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: primary,
        selectionColor: primaryContainer,
        selectionHandleColor: primary,
      ),
    );
  }
}
