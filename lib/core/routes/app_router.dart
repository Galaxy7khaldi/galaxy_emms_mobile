import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/core/routes/app_route_path.dart';
import 'package:galaxy_emms_mobile/core/service/shared_pref_service.dart';
import 'package:galaxy_emms_mobile/core/utils/constants/constants.dart';
import 'package:galaxy_emms_mobile/features/auth/presentation/login_view.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/on_boarding_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static String getInitialLocation() {
    final hasSeenOnboarding = Prefs.getBool(isShowOnBoarding) ?? false;
    final isAuthenticated = Prefs.getBool(isLoggedIn) ?? false;

    if (hasSeenOnboarding) {
      return AppRoutePath.login.path;
      // return isAuthenticated ? AppRoutePath.home.path : AppRoutePath.login.path;
    }

    return AppRoutePath.onBoarding.path;
  }

  static final GoRouter router = GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: getInitialLocation(),
    routes: [
      GoRoute(
        path: AppRoutePath.onBoarding.path,
        name: AppRoutePath.onBoarding.name,
        builder: (context, state) => const OnBoardingView(),
      ),
      GoRoute(
        path: AppRoutePath.login.path,
        name: AppRoutePath.login.name,
        builder: (context, state) => const LoginView(),
      ),
    ],
  );
}
