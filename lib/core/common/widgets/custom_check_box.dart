import 'package:flutter/material.dart';

class CustomCheckBox extends StatelessWidget {
  const CustomCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.subtitle,
    this.tristate = false,
    this.controlAffinity = ListTileControlAffinity.leading,
  });

  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final String label;
  final String? subtitle;
  final bool tristate;
  final ListTileControlAffinity controlAffinity;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      tristate: tristate,
      controlAffinity: controlAffinity,
      contentPadding: EdgeInsets.zero,
      title: Text(label, style: textTheme.bodyMedium),
      subtitle: subtitle == null
          ? null
          : Text(subtitle!, style: textTheme.bodySmall),
    );
  }
}
