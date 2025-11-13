import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.userPinColor,
    required this.eventPinColor,
  });

  final Color? userPinColor;
  final Color? eventPinColor;

  @override
  AppThemeExtension copyWith({Color? userPinColor, Color? eventPinColor}) {
    return AppThemeExtension(
      userPinColor: userPinColor,
      eventPinColor: eventPinColor,
    );
  }

  @override
  AppThemeExtension lerp(
    covariant ThemeExtension<AppThemeExtension>? other,
    double t,
  ) {
    if (other is! AppThemeExtension) {
      return this;
    }
    return AppThemeExtension(
      userPinColor: userPinColor,
      eventPinColor: eventPinColor,
    );
  }
}
