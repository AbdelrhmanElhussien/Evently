
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class appThemeProvider extends ChangeNotifier {
  ///todo: set data
  ThemeMode appTheme = ThemeMode.light;

  void changeAppTheme(ThemeMode newThemeData){
    appTheme = newThemeData;
    if(appTheme == newThemeData ){
      return;

    }
    notifyListeners();
  }

bool isDark(){
    return appTheme == ThemeMode.dark;
}
}