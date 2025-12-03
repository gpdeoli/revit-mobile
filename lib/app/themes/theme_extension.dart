import 'package:flutter/material.dart';

class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.stepCounterTextColor,
    required this.activeCircleStepColor,
    required this.circleStepColor,
    required this.bottomNavBarBorderColor,
    required this.groupRelatedColor,
    required this.onGroupRelatedColor,
    required this.eventRelatedColor,
    required this.onEventRelatedColor,
    required this.exploreTabNotSelectedColor,
    required this.onTabColor,
    required this.onTabDisabledColor,
    required this.warning,

    required this.elevatedButtonText,
    required this.textButtonText,
  });

  final Color? stepCounterTextColor;
  final Color? activeCircleStepColor;
  final Color? circleStepColor;
  final Color? bottomNavBarBorderColor;
  final Color? groupRelatedColor;
  final Color? onGroupRelatedColor;
  final Color? eventRelatedColor;
  final Color? onEventRelatedColor;
  final Color? exploreTabNotSelectedColor;
  final Color? onTabColor;
  final Color? onTabDisabledColor;
  final Color? warning;

  final TextStyle? elevatedButtonText;
  final TextStyle? textButtonText;

  @override
  AppThemeExtension copyWith({
    Color? stepCounterTextColor,
    Color? activeCircleStepColor,
    Color? circleStepColor,
    Color? bottomNavBarBorderColor,
    Color? groupRelatedColor,
    Color? onGroupRelatedColor,
    Color? eventRelatedColor,
    Color? exploreTabNotSelectedColor,
    Color? onTabColor,
    Color? onTabDisabledColor,
    Color? warning,

    TextStyle? elevatedButtonText,
    TextStyle? textButtonText,
  }) {
    return AppThemeExtension(
      stepCounterTextColor: stepCounterTextColor,
      activeCircleStepColor: activeCircleStepColor,
      circleStepColor: circleStepColor,
      bottomNavBarBorderColor: bottomNavBarBorderColor,
      groupRelatedColor: groupRelatedColor,
      onGroupRelatedColor: onGroupRelatedColor,
      eventRelatedColor: eventRelatedColor,
      onEventRelatedColor: onEventRelatedColor,
      exploreTabNotSelectedColor: exploreTabNotSelectedColor,
      onTabColor: onTabColor,
      onTabDisabledColor: onTabDisabledColor,
      warning: warning,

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
      bottomNavBarBorderColor: bottomNavBarBorderColor,
      groupRelatedColor: groupRelatedColor,
      onGroupRelatedColor: onGroupRelatedColor,
      eventRelatedColor: eventRelatedColor,
      onEventRelatedColor: onEventRelatedColor,
      exploreTabNotSelectedColor: exploreTabNotSelectedColor,
      onTabColor: onTabColor,
      onTabDisabledColor: onTabDisabledColor,
      warning: warning,

      elevatedButtonText: elevatedButtonText,
      textButtonText: textButtonText,
    );
  }
}
