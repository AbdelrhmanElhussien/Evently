import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:flutter/material.dart';

class appTheme {
  static final ThemeData lighteTheme = ThemeData(
    appBarTheme: AppBarThemeData(
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 20,
        fontWeight: FontWeight.w900,
      ),
      backgroundColor: appcolorLightMode.BackgroundColorLightMode,
    ),
    scaffoldBackgroundColor: appcolorLightMode.BackgroundColorLightMode,
    canvasColor: appcolorDrakeMode.StrokeColorDarkMode,
    cardColor: appcolorDrakeMode.SectextColorDarkMode,
    dividerColor: appcolorLightMode.StrokeColorLightMode,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appcolorLightMode.BackgroundColorLightMode,
      selectedItemColor: appcolorDrakeMode.lightBlueColorDarkMode,
      unselectedItemColor: appcolorLightMode.SectextColorLightMode,
      selectedLabelStyle: appstyle.regular14light,
      unselectedLabelStyle: appstyle.regular14Gray,
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: appcolorLightMode.mainColorLightMode,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),

    textTheme: TextTheme(
      headlineLarge: appstyle.bold20Black,
      headlineMedium: appstyle.regular16Gray,
      headlineSmall: appstyle.mediume16Black,
      titleSmall: appstyle.regular14light,
      labelLarge: appstyle.bold24blue,
      bodyMedium: appstyle.mediume16Blue,
      bodyLarge: appstyle.mediume14Black,
      labelMedium: appstyle.mediume16Black,
        bodySmall: appstyle.bold20Black,
        labelSmall: appstyle.regular16Dark,
        displaySmall: appstyle.regular16Gray,
        displayMedium: appstyle.regular14Black

    ),
  );
  static final ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarThemeData(
      titleTextStyle: TextStyle(
        color: appcolorDrakeMode.DisableColorDrakeMode,
        fontSize: 20,
        fontWeight: FontWeight.w900,
      ),
      backgroundColor: appcolorDrakeMode.BackgroundColorDarkMode,
    ),

    scaffoldBackgroundColor: appcolorDrakeMode.BackgroundColorDarkMode,

    canvasColor: appcolorDrakeMode.lightBlueColorDarkMode,

    cardColor: Colors.transparent,

    dividerColor: appcolorDrakeMode.StrokeColorDarkMode,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: appcolorDrakeMode.BackgroundColorDarkMode,
      selectedItemColor: appcolorDrakeMode.lightBlueColorDarkMode,
      unselectedItemColor: appcolorDrakeMode.DisableColorDrakeMode,
      selectedLabelStyle: appstyle.regular14light,
      unselectedLabelStyle: appstyle.regular14Gray,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: appcolorDrakeMode.lightBlueColorDarkMode,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
    ),
    textTheme: TextTheme(
      titleSmall: appstyle.regular14lightBlue,
      headlineLarge: appstyle.bold20White,
      headlineMedium: appstyle.regular16White,
      headlineSmall: appstyle.mediume16white,
      labelMedium: appstyle.mediume16white,
      labelLarge: appstyle.bold24blue.copyWith(
        color: appcolorDrakeMode.mainTextColorDarkMode,
      ),
      bodyMedium: appstyle.mediume16lightBlue,
      bodyLarge: appstyle.mediume14White,
      bodySmall: appstyle.bold20White,
        labelSmall: appstyle.regular16lightBlue,
        displaySmall: appstyle.regular16white,
        displayMedium: appstyle.regular14White


    ),
  );
}
