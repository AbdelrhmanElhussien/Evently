import 'package:evently_app/services/sharedPref.dart';
import 'package:evently_app/util/appConst.dart';
import 'package:flutter/foundation.dart';

class AppLanguageProvider extends ChangeNotifier{
  ///todo : data
  String appLanguage  = sharedpref.instance().getData(Appconst.applangkey)??'en';
  ///todo : function
  void changeLanguage(String newLanguage){
    if(appLanguage == newLanguage){
      return;
    }
    appLanguage = newLanguage;
    sharedpref.instance().saveDate(Appconst.applangkey, newLanguage);
    notifyListeners();

  }
}