import 'package:flutter/material.dart';

class LoginBrand extends StatelessWidget {
  const LoginBrand({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        const SizedBox(height: 16),
        Text('GALAXY', style: theme.textTheme.titleLarge),
        const SizedBox(height: 4),
        Text('EMMS MOBILE', style: theme.textTheme.labelMedium),
      ],
    );
  }
}
