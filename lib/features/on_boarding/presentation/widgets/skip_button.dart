import 'package:flutter/material.dart';
import 'package:galaxy_emms_mobile/generated/l10n.dart';

class SkipButton extends StatelessWidget {
  const new({
    super.key,
    required this.isLastPage,
    this.onPressed,
  });

  final bool isLastPage;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isLastPage ? 0 : 1,
        child: IgnorePointer(
          ignoring: isLastPage,
          child: TextButton(
            onPressed: onPressed,
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurfaceVariant,
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
            ),
            child: Text(
              S.of(context).skip,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
