import 'package:flutter/foundation.dart';

class AppLanguageProvider extends ChangeNotifier{
  ///todo : data
  String appLanguage  = 'en';
  ///todo : function
  void changeLanguage(String newLanguage){
    if(appLanguage == newLanguage){
      return;
    }
    appLanguage = newLanguage;
  }
}