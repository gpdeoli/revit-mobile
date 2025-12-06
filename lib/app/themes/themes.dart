import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/app/themes/typography.dart';

class AppTheme {
  static final AppThemeExtension _lightAppTheme = AppThemeExtension(
    stepCounterTextColor: AppColors.grey900,
    activeCircleStepColor: AppColors.grey500,
    circleStepColor: AppColors.grey300,
    bottomNavBarBorderColor: AppColors.grey75,
    groupRelatedColor: AppColors.blue400,
    onGroupRelatedColor: Colors.white,
    eventRelatedColor: AppColors.yellow500,
    onEventRelatedColor: AppColors.grey900,
    exploreTabNotSelectedColor: AppColors.grey25,
    onTabColor: AppColors.grey900,
    onTabDisabledColor: AppColors.grey900,
    warning: AppColors.yellow400,

    elevatedButtonText: AppTypography.elevatedButtonText,
    textButtonText: AppTypography.textButtonText,
  );

  static final AppThemeExtension _darkAppTheme = AppThemeExtension(
    stepCounterTextColor: AppColors.grey200,
    activeCircleStepColor: AppColors.grey200,
    circleStepColor: AppColors.grey650,
    bottomNavBarBorderColor: AppColors.grey650,
    groupRelatedColor: AppColors.blue400,
    onGroupRelatedColor: Colors.white,
    eventRelatedColor: AppColors.yellow500,
    onEventRelatedColor: AppColors.grey900,
    exploreTabNotSelectedColor: AppColors.grey650,
    onTabColor: AppColors.grey900,
    onTabDisabledColor: AppColors.grey25,
    warning: AppColors.yellow400,

    elevatedButtonText: AppTypography.elevatedButtonText,
    textButtonText: AppTypography.textButtonText,
  );

  static ThemeData get light {
    return ThemeData(
      textTheme: TextTheme(
        titleLarge: AppTypography.titleLarge,
        bodyMedium: AppTypography.regularText,
        labelLarge: AppTypography.elevatedButtonText,
        labelMedium: AppTypography.labelMedium,
        labelSmall: AppTypography.labelSmall,
        headlineMedium: AppTypography.headlineMedium,
      ),
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackgroundColor,
      primaryColor: AppColors.orange500,

      colorScheme: const ColorScheme.light(
        primary: AppColors.orange500,
        surface: Colors.white,
        onSurface: AppColors.grey900,
        onPrimary: Colors.white,
        error: AppColors.red500,
        onError: Colors.white,
        shadow: AppColors.grey800,
      ),

      appBarTheme: AppBarThemeData(backgroundColor: Colors.transparent),

      datePickerTheme: DatePickerThemeData(
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.orange500,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.orange500,
        ),
      ),

      inputDecorationTheme: inputDecorationLight,
      elevatedButtonTheme: elevatedButtonThemeLight,
      outlinedButtonTheme: outlinedButtonThemeLight,
      textButtonTheme: textButtonThemeLight,

      bottomNavigationBarTheme: bottomNavBarItemLight,

      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: AppColors.orange500,
      ),

      extensions: [_lightAppTheme],
    );
  }

  static ThemeData get dark {
    return ThemeData(
      textTheme: TextTheme(
        titleLarge: AppTypography.titleLarge,
        bodyMedium: AppTypography.regularText,
        labelLarge: AppTypography.elevatedButtonText,
        labelMedium: AppTypography.labelMedium,
        labelSmall: AppTypography.labelSmall,
        headlineMedium: AppTypography.headlineMedium,
      ),
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackgroundColor,
      primaryColor: AppColors.orange500,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.orange500,
        surface: AppColors.darkBackgroundColor,
        onSurface: Colors.white,
        onPrimary: Colors.white,
        error: AppColors.red600,
        onError: Colors.white,
        shadow: AppColors.grey800,
      ),

      appBarTheme: AppBarThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
      ),

      datePickerTheme: DatePickerThemeData(
        confirmButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.orange500,
        ),
        cancelButtonStyle: TextButton.styleFrom(
          foregroundColor: AppColors.orange500,
        ),
      ),

      inputDecorationTheme: inputDecorationDark,
      elevatedButtonTheme: elevatedButtonThemeDark,
      textButtonTheme: textButtonThemeDark,
      outlinedButtonTheme: outlinedButtonThemeDark,

      bottomNavigationBarTheme: bottomNavBarItemDark,

      extensions: [_darkAppTheme],
    );
  }

  static final inputDecorationLight = InputDecorationTheme(
    filled: false,
    contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
    prefixIconColor: AppColors.grey200,
    suffixIconColor: AppColors.grey200,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.grey50, style: BorderStyle.solid),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.grey50, style: BorderStyle.solid),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: AppColors.orange500,
        style: BorderStyle.solid,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red500, style: BorderStyle.solid),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red500, style: BorderStyle.solid),
    ),
    hintStyle: AppTypography.hint.copyWith(color: AppColors.grey200),
  );

  static final inputDecorationDark = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.grey800,
    contentPadding: EdgeInsets.all(16),
    prefixIconColor: AppColors.grey200,
    suffixIconColor: AppColors.grey300,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: Colors.transparent,
        style: BorderStyle.none,
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: Colors.transparent,
        style: BorderStyle.none,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(
        color: AppColors.orange500,
        style: BorderStyle.none,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red600, style: BorderStyle.none),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide: BorderSide(color: AppColors.red600, style: BorderStyle.none),
    ),
    hintStyle: AppTypography.hint.copyWith(color: AppColors.grey500),
  );

  static final elevatedButtonThemeDark = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.grey600;
        }
        return AppColors.orange500;
      }),
      foregroundColor: Colors.white,
      textStyle: AppTypography.elevatedButtonText.copyWith(color: Colors.white),
      disabledBackgroundColor: AppColors.grey600,
      disabledForegroundColor: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      alignment: Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12.r),
      ),
    ),
  );

  static final elevatedButtonThemeLight = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.grey300;
        }
        return AppColors.orange500;
      }),
      foregroundColor: Colors.white,
      textStyle: AppTypography.elevatedButtonText.copyWith(color: Colors.white),
      disabledBackgroundColor: AppColors.grey300,
      disabledForegroundColor: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      alignment: Alignment.center,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12.r),
      ),
    ),
  );

  static final textButtonThemeDark = TextButtonThemeData(
    style: TextButton.styleFrom(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      textStyle: AppTypography.textButtonText.copyWith(color: Colors.white),
    ),
  );

  static final textButtonThemeLight = TextButtonThemeData(
    style: TextButton.styleFrom(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      textStyle: AppTypography.textButtonText.copyWith(
        color: AppColors.grey900,
      ),
    ),
  );

  static final outlinedButtonThemeLight = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: AppColors.grey900,
      textStyle: AppTypography.elevatedButtonText.copyWith(
        color: AppColors.grey900,
      ),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12.r),
      ),
    ),
  );

  static final outlinedButtonThemeDark = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: Colors.white,
      textStyle: AppTypography.elevatedButtonText.copyWith(color: Colors.white),
      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12.r),
      ),
    ),
  );

  static final bottomNavBarItemLight = BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedIconTheme: IconThemeData(color: AppColors.orange500, size: 24.sp),
    unselectedIconTheme: IconThemeData(color: AppColors.grey900, size: 24.sp),
    showSelectedLabels: false,
    showUnselectedLabels: false,
  );

  static final bottomNavBarItemDark = BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    selectedIconTheme: IconThemeData(color: AppColors.orange500, size: 24.sp),
    unselectedIconTheme: IconThemeData(color: Colors.white, size: 24.sp),
    showSelectedLabels: false,
    showUnselectedLabels: false,
  );
}
