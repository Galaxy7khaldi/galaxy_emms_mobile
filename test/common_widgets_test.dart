import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:galaxy_emms_mobile/core/common/widgets/widgets.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_colors.dart';
import 'package:galaxy_emms_mobile/core/utils/theme/app_theme.dart';

void main() {
  testWidgets('buttons use the app theme and loading disables submission', (
    tester,
  ) async {
    var presses = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: Column(
            children: [
              CustomElevatedButton(text: 'Save', onPressed: () => presses++),
              CustomTextButton(text: 'Cancel', onPressed: () => presses++),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('Save'));
    await tester.tap(find.text('Cancel'));
    expect(presses, 2);
    expect(
      tester.widget<ElevatedButton>(find.byType(ElevatedButton)).style,
      isNull,
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: CustomElevatedButton(
            text: 'Saving',
            isLoading: true,
            onPressed: () => presses++,
          ),
        ),
      ),
    );
    expect(
      tester.widget<ElevatedButton>(find.byType(ElevatedButton)).onPressed,
      isNull,
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(presses, 2);
  });

  testWidgets('text field validates and checkbox reports changes', (
    tester,
  ) async {
    final formKey = GlobalKey<FormState>();
    bool? checked = false;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: Form(
            key: formKey,
            child: Column(
              children: [
                CustomTextFormField(
                  labelText: 'Name',
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Required' : null,
                ),
                CustomCheckBox(
                  value: checked,
                  label: 'Agree',
                  onChanged: (value) => checked = value,
                ),
              ],
            ),
          ),
        ),
      ),
    );

    expect(formKey.currentState!.validate(), isFalse);
    await tester.pump();
    expect(find.text('Required'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'Galaxy');
    expect(formKey.currentState!.validate(), isTrue);
    await tester.tap(find.text('Agree'));
    expect(checked, isTrue);
  });

  testWidgets('semantic snack bar follows the dark palette', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        home: Scaffold(
          body: Builder(
            builder: (context) => CustomTextButton(
              text: 'Show',
              onPressed: () => CustomSnackBar.show(
                context,
                message: 'Saved',
                type: CustomSnackBarType.success,
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Show'));
    await tester.pump();
    expect(find.text('Saved'), findsOneWidget);
    expect(
      tester.widget<SnackBar>(find.byType(SnackBar)).backgroundColor,
      AppColors.darkSuccessContainer,
    );
  });
}
