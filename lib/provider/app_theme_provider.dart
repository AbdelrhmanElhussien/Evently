import 'package:evently_app/services/sharedPref.dart';
import 'package:evently_app/util/appConst.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class appThemeProvider extends ChangeNotifier {
  ///todo: set data
  ThemeMode appTheme = ThemeMode.light;
///index [system , light , dark];
  void changeAppTheme(ThemeMode newThemeData) {
    appTheme = newThemeData;
    if (appTheme == newThemeData) {
      return;
    }
    notifyListeners();
  }

  bool isDark() {
    return appTheme == ThemeMode.dark;
  }
}
