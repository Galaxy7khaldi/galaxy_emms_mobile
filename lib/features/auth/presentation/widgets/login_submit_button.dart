import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/core/common/widgets/custom_elevated_button.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';

class LoginSubmitButton extends StatelessWidget {
  const LoginSubmitButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: CustomElevatedButton(
        onPressed: () {
          // Handle login submission
        },
        text: S.of(context).login,
      ),
    );
  }
}
