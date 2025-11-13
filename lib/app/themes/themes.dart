import 'package:flutter/material.dart';
import 'package:revit_mobile/app/themes/colors.dart';
import 'package:revit_mobile/app/themes/theme_extension.dart';

class AppTheme {
  static const AppThemeExtension _lightAppTheme = AppThemeExtension(
    userPinColor: AppColors.mainRed,
    eventPinColor: AppColors.mainYellow,
  );

  static const AppThemeExtension _darkAppTheme = AppThemeExtension(
    userPinColor: AppColors.mainRed,
    eventPinColor: AppColors.mainYellow,
  );

  static ThemeData get light {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackgroundColor,
      primaryColor: AppColors.mainOrange,

      colorScheme: const ColorScheme.light(
        primary: AppColors.mainOrange,
        surface: Colors.white,
        onPrimary: Colors.white,
      ),

      extensions: [_lightAppTheme],
    );
  }

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackgroundColor,
      primaryColor: AppColors.mainOrange,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.mainOrange,
        surface: Colors.black,
        onPrimary: Colors.white,
      ),

      extensions: [_darkAppTheme],
    );
  }
}
