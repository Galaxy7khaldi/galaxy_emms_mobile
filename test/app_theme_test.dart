import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_colors.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_text_style.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_theme.dart';
import 'package:galaxy_emms_mobile/main.dart';
import 'package:galaxy_emms_mobile/core/service/shared_pref_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Prefs.init();
  });

  test('six text style helpers use the registered font weights', () {
    final arabicStyles = [
      AppTextStyles.extraLight(isArabic: true),
      AppTextStyles.light(isArabic: true),
      AppTextStyles.regular(isArabic: true),
      AppTextStyles.medium(isArabic: true),
      AppTextStyles.semiBold(isArabic: true),
      AppTextStyles.bold(isArabic: true),
    ];
    expect(arabicStyles.map((style) => style.fontWeight), [
      FontWeight.w200,
      FontWeight.w300,
      FontWeight.w400,
      FontWeight.w500,
      FontWeight.w600,
      FontWeight.w700,
    ]);
    expect(
      arabicStyles.every(
        (style) => style.fontFamily == AppTextStyles.arabicFontFamily,
      ),
      isTrue,
    );
    expect(
      AppTextStyles.extraLight(isArabic: false).fontWeight,
      FontWeight.w300,
    );
    expect(
      AppTextStyles.bold(
        isArabic: false,
        fontSize: 24,
        color: AppColors.primaryColor,
      ),
      isA<TextStyle>()
          .having((style) => style.fontSize, 'fontSize', 24)
          .having((style) => style.color, 'color', AppColors.primaryColor)
          .having(
            (style) => style.fontFamily,
            'fontFamily',
            AppTextStyles.englishFontFamily,
          ),
    );
  });

  test('light and dark themes use the shared color palette', () {
    expect(
      AppTheme.lightTheme.scaffoldBackgroundColor,
      AppColors.lightBackgroundColor,
    );
    expect(
      AppTheme.darkTheme.scaffoldBackgroundColor,
      AppColors.darkBackgroundColor,
    );
    expect(AppTheme.lightTheme.colorScheme.primary, AppColors.primaryColor);
    expect(AppTheme.darkTheme.colorScheme.primary, AppColors.primaryLightColor);
    expect(AppTheme.lightTheme.brightness, Brightness.light);
    expect(AppTheme.darkTheme.brightness, Brightness.dark);
  });

  test('locale-specific themes select the registered font families', () {
    expect(
      AppTheme.forLocale(
        const Locale('ar'),
        isDark: false,
      ).textTheme.bodyMedium?.fontFamily,
      AppTextStyles.arabicFontFamily,
    );
    expect(
      AppTheme.forLocale(
        const Locale('en'),
        isDark: true,
      ).textTheme.bodyMedium?.fontFamily,
      AppTextStyles.englishFontFamily,
    );
  });

  testWidgets('app applies the font for the resolved locale', (tester) async {
    await tester.pumpWidget(const MyApp(locale: Locale('ar')));
    await tester.pumpAndSettle();

    final themes = tester.widgetList<Theme>(find.byType(Theme));
    expect(
      themes.any(
        (theme) =>
            theme.data.textTheme.bodyMedium?.fontFamily ==
            AppTextStyles.arabicFontFamily,
      ),
      isTrue,
    );
  });

  testWidgets('app applies the dark Arabic theme', (tester) async {
    tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
    addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);

    await tester.pumpWidget(const MyApp(locale: Locale('ar')));
    await tester.pumpAndSettle();

    final themes = tester.widgetList<Theme>(find.byType(Theme));
    expect(
      themes.any(
        (theme) =>
            theme.data.scaffoldBackgroundColor ==
                AppColors.darkBackgroundColor &&
            theme.data.textTheme.bodyMedium?.fontFamily ==
                AppTextStyles.arabicFontFamily,
      ),
      isTrue,
    );
  });
}
