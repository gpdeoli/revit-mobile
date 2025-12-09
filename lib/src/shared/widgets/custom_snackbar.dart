import 'package:flutter/material.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class CustomSnackbar {
  static void show(
    BuildContext context,
    String message, {
    bool isError = false,
    bool isWarning = false,
    SnackBarAction? action,
  }) {
    final typography = Theme.of(context).textTheme;

    final snackBar = SnackBar(
      content: Text(
        message,
        style: typography.labelMedium?.copyWith(
          color: _decideForegroundColor(context, isError, isWarning),
        ),
      ),
      backgroundColor: _decideBgColor(context, isError, isWarning),
      duration: const Duration(seconds: 3),
      action: action,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  static Color? _decideBgColor(
    BuildContext context,
    bool isError,
    bool isWarning,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final themeExtension = Theme.of(context).extension<AppThemeExtension>();

    if (isError) {
      return colorScheme.error;
    }

    if (isWarning) {
      return themeExtension?.warning;
    }

    return colorScheme.primary;
  }

  static Color? _decideForegroundColor(
    BuildContext context,
    bool isError,
    bool isWarning,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    if (isError || isWarning) {
      return colorScheme.onError;
    }

    return colorScheme.onPrimary;
  }
}
