import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.stepCounterTextColor,
    required this.activeCircleStepColor,
    required this.circleStepColor,

    required this.elevatedButtonText,
    required this.textButtonText,
  });

  final Color? stepCounterTextColor;
  final Color? activeCircleStepColor;
  final Color? circleStepColor;

  final TextStyle? elevatedButtonText;
  final TextStyle? textButtonText;

  @override
  AppThemeExtension copyWith({
    Color? stepCounterTextColor,
    Color? activeCircleStepColor,
    Color? circleStepColor,

    TextStyle? elevatedButtonText,
    TextStyle? textButtonText,
  }) {
    return AppThemeExtension(
      stepCounterTextColor: stepCounterTextColor,
      activeCircleStepColor: activeCircleStepColor,
      circleStepColor: circleStepColor,

      elevatedButtonText: elevatedButtonText,
      textButtonText: textButtonText,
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
      stepCounterTextColor: stepCounterTextColor,
      activeCircleStepColor: activeCircleStepColor,
      circleStepColor: circleStepColor,

      elevatedButtonText: elevatedButtonText,
      textButtonText: textButtonText,
    );
  }
}
