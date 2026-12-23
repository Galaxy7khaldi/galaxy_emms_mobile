import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:galaxy_emms_mobile/core/routes/app_route_path.dart';
import 'package:galaxy_emms_mobile/core/routes/app_router.dart';
import 'package:galaxy_emms_mobile/core/service/shared_pref_service.dart';
import 'package:galaxy_emms_mobile/core/utils/constants/constants.dart';
import 'package:galaxy_emms_mobile/features/auth/presentation/login_view.dart';
import 'package:galaxy_emms_mobile/features/on_boarding/presentation/models/page_item_model.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';
import 'package:galaxy_emms_mobile/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await Prefs.init();
  });

  test('initial location points to a registered route', () async {
    expect(AppRouter.getInitialLocation(), AppRoutePath.onBoarding.path);
    await Prefs.setBool(isShowOnBoarding, true);
    await Prefs.setBool(isLoggedIn, true);
    expect(AppRouter.getInitialLocation(), AppRoutePath.login.path);
    await Prefs.remove(isShowOnBoarding);
    await Prefs.remove(isLoggedIn);
  });

  testWidgets('get started opens login through the app router', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final pageView = tester.widget<PageView>(find.byType(PageView));
    pageView.controller!.jumpToPage(pageItems.length - 1);
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(PageView));
    await tester.tap(find.text(S.of(context).getStarted));
    await tester.pumpAndSettle();

    expect(find.byType(LoginView), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
