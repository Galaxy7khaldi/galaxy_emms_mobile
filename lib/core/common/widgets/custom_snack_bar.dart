import 'package:flutter/material.dart';

import '../../utils/theme/app_colors.dart';

enum CustomSnackBarType { neutral, success, warning, error, info }

abstract final class CustomSnackBar {
  static ScaffoldFeatureController<SnackBar, SnackBarClosedReason> show(
    BuildContext context, {
    required String message,
    CustomSnackBarType type = CustomSnackBarType.neutral,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
  }) {
    assert((actionLabel == null) == (onAction == null));

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final background = switch (type) {
      CustomSnackBarType.neutral => null,
      CustomSnackBarType.success =>
        isDark
            ? AppColors.darkSuccessContainer
            : AppColors.lightSuccessContainer,
      CustomSnackBarType.warning =>
        isDark
            ? AppColors.darkWarningContainer
            : AppColors.lightWarningContainer,
      CustomSnackBarType.error =>
        isDark ? AppColors.darkErrorContainer : AppColors.lightErrorContainer,
      CustomSnackBarType.info =>
        isDark ? AppColors.darkInfoContainer : AppColors.lightInfoContainer,
    };
    final accent = switch (type) {
      CustomSnackBarType.neutral =>
        theme.snackBarTheme.actionTextColor ?? theme.colorScheme.primary,
      CustomSnackBarType.success => AppColors.successColor,
      CustomSnackBarType.warning => AppColors.warningColor,
      CustomSnackBarType.error => AppColors.errorColor,
      CustomSnackBarType.info => AppColors.infoColor,
    };
    final icon = switch (type) {
      CustomSnackBarType.neutral => null,
      CustomSnackBarType.success => Icons.check_circle_outline,
      CustomSnackBarType.warning => Icons.warning_amber_outlined,
      CustomSnackBarType.error => Icons.error_outline,
      CustomSnackBarType.info => Icons.info_outline,
    };
    final contentColor = type == CustomSnackBarType.neutral
        ? theme.snackBarTheme.contentTextStyle?.color ??
              theme.colorScheme.onSurface
        : theme.colorScheme.onSurface;

    return ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: background,
        duration: duration,
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: accent),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: contentColor,
                ),
              ),
            ),
          ],
        ),
        action: actionLabel == null
            ? null
            : SnackBarAction(
                label: actionLabel,
                onPressed: onAction!,
                textColor: accent,
              ),
      ),
    );
  }
}
