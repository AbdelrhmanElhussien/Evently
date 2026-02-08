import 'package:evently_app/model/myUser.dart';
import 'package:flutter/cupertino.dart';

class Userprovider extends ChangeNotifier{
  /// todo : data
  myUser? currentUser ;

 void ubdateUser(myUser newUser){
    currentUser = newUser;
    notifyListeners();
  }


}