import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';

import 'login_field.dart';
import 'login_submit_button.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Theme.of(context).colorScheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LoginField(
            label: S.of(context).username,
            hint: S.of(context).enterUsername,
            icon: Icons.person_outline_rounded,
            textInputAction: TextInputAction.next,
          ),
          SizedBox(height: 20),
          LoginField(
            label: S.of(context).password,
            hint: S.of(context).enterPassword,
            icon: Icons.lock_outline_rounded,
            obscureText: true,
            suffixIcon: Icons.visibility_off_outlined,
            textInputAction: TextInputAction.done,
          ),
          SizedBox(height: 24),
          LoginSubmitButton(),
        ],
      ),
    );
  }
}
