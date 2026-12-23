import 'package:flutter/material.dart';

import 'package:galaxy_emms_mobile/core/common/widgets/custom_text_form_field.dart';

class LoginField extends StatelessWidget {
  const LoginField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.textInputAction,
    this.obscureText = false,
    this.suffixIcon,
  });

  final String label;
  final String hint;
  final IconData icon;
  final TextInputAction textInputAction;
  final bool obscureText;
  final IconData? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        CustomTextFormField(
          hintText: hint,
          prefixIcon: Icon(icon),
          suffixIcon: suffixIcon == null ? null : Icon(suffixIcon),
          obscureText: obscureText,
          textInputAction: textInputAction,
        ),
      ],
    );
  }
}
