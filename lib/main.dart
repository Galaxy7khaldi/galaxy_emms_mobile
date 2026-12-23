import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:galaxy_emms_mobile/core/routes/app_router.dart';
import 'package:galaxy_emms_mobile/core/service/shared_pref_service.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_theme.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Prefs.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, this.locale});

  final Locale? locale;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      title: 'EMMS Mobile',
      locale: Locale('en'),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      builder: (context, child) {
        final locale = Localizations.localeOf(context);
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Theme(
          data: AppTheme.forLocale(locale, isDark: isDark),
          child: child ?? const SizedBox.shrink(),
        );
      },
      localizationsDelegates: [
        S.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
    );
  }
}
