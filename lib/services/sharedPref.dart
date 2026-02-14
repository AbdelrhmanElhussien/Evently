// import 'package:shared_preferences/shared_preferences.dart';
//
// class sharedpref {
// static late SharedPreferences? _pref;
// static sharedpref? _instance;
//
// static init() async {
//   _pref ??= await SharedPreferences.getInstance();
// }
// static sharedpref instance(){
//   _instance ??= sharedpref._();///private object
//   return _instance!;
// }
//
// sharedpref._();///private object
// Future<bool> saveDate(String key , dynamic value)async{
//   if(value is String){
//   return await _pref!.setString(key, value);
//   }
//   if(value is int){
//     return await _pref!.setInt(key, value);
//   }
//   if(value is bool){
//     return await _pref!.setBool(key, value);
//   }
//   if(value is double){
//     return await _pref!.setDouble(key, value);
//   }
//   if(value is List<String>){
//     return await _pref!.setStringList(key, value);
//   }
//   return false;
// }


// dynamic getData(String key){
//   return _pref!.get(key);
//   }
//
//
// }