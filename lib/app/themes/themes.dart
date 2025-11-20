import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';
import 'package:revit_mobile/app/themes/typography.dart';

class AppTheme {
  static const AppThemeExtension _lightAppTheme = AppThemeExtension(
    userPinColor: AppColors.red500,
    eventPinColor: AppColors.mainYellow,
  );

  static const AppThemeExtension _darkAppTheme = AppThemeExtension(
    userPinColor: AppColors.red500,
    eventPinColor: AppColors.mainYellow,
  );

  static ThemeData get light {
    return ThemeData(
      textTheme: TextTheme(
        headlineLarge: AppTypography.h1,
        titleLarge: AppTypography.h3,
        bodyMedium: AppTypography.regularText,
        labelLarge: AppTypography.elevatedButtonText,
        labelMedium: AppTypography.textButtonText,
      ),
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackgroundColor,
      primaryColor: AppColors.orange500,

      colorScheme: const ColorScheme.light(
        primary: AppColors.orange500,
        surface: Colors.white,
        onPrimary: Colors.white,
        error: AppColors.red500,
        onError: Colors.white,
      ),

      inputDecorationTheme: inputDecorationLight,
      elevatedButtonTheme: elevatedButtonThemeLight,
      textButtonTheme: textButtonThemeLight,

      progressIndicatorTheme: ProgressIndicatorThemeData(color: Colors.white),

      extensions: [_lightAppTheme],
    );
  }

  static ThemeData get dark {
    return ThemeData(
      textTheme: TextTheme(
        headlineLarge: AppTypography.h1,
        titleLarge: AppTypography.h3,
        bodyMedium: AppTypography.regularText,
        labelLarge: AppTypography.elevatedButtonText,
        labelMedium: AppTypography.textButtonText,
      ),
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackgroundColor,
      primaryColor: AppColors.orange500,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.orange500,
        surface: Colors.black,
        onPrimary: Colors.white,
        error: AppColors.red600,
        onError: Colors.white,
      ),

      inputDecorationTheme: inputDecorationDark,
      elevatedButtonTheme: elevatedButtonThemeDark,
      textButtonTheme: textButtonThemeDark,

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
    hintStyle: AppTypography.hint.copyWith(color: AppColors.grey700),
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
    hintStyle: AppTypography.hint.copyWith(color: AppColors.grey100),
  );

  static final elevatedButtonThemeDark = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return AppColors.grey700;
        }
        return AppColors.orange500;
      }),
      foregroundColor: Colors.white,
      textStyle: AppTypography.elevatedButtonText.copyWith(color: Colors.white),
      disabledBackgroundColor: AppColors.grey700,
      disabledForegroundColor: Colors.white,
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
}
