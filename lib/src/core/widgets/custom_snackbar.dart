import 'package:flutter/material.dart';

class CustomSnackbar {
  static void show(
    BuildContext context,
    String message, {
    bool isError = false,
    SnackBarAction? action,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final typography = Theme.of(context).textTheme;

    final snackBar = SnackBar(
      content: Text(
        message,
        style: typography.labelMedium?.copyWith(
          color: isError ? colorScheme.onError : colorScheme.onPrimary,
        ),
      ),
      backgroundColor: isError ? colorScheme.error : colorScheme.primary,
      duration: const Duration(seconds: 3),
      action: action,
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}
