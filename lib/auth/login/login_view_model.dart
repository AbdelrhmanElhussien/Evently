import 'package:evently_app/auth/login/loginNavigator.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LoginViewModel extends ChangeNotifier {
  late LoginNavigator navigator;
  void login(BuildContext context , String email , String password) async {
    /// todo : login
    /// todo : show loading
    /// todo : sign in from Firebase auth
    navigator.hideMyLoading();
   // DialogeUtils.showLoading(context: context, text: 'Loading...');
    try {
      var credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email:email,
        password:password,
      );
      // var user = await FirebaseUtils.readUserFromFireStore(
      //   credential.user?.uid ?? '',
      // );
      // if (user == null) {
      //   return;
      // }
      // var userProvider = Provider.of<Userprovider>(context);
      // userProvider.ubdateUser(user);
      // var eventListProvider = Provider.of<Eventlistprovider>(
      //   context,
      //   listen: false,
      // );
      // eventListProvider.changeSelectedIndex(0, credential.user?.uid ?? '');
      // eventListProvider.getFavEvents(credential.user?.uid ?? '');

     // DialogeUtils.hideLoading(context: context);
      navigator.hideMyLoading();
      navigator.showMyMassage(massage:"Login Successfully" );
      /*DialogeUtils.showMasseg(
        context: context,
        masseage: "Login Successfully",
        title: 'Success',
        posActionName: 'Ok',
      );*/
    } on FirebaseAuthException catch (e) {
      if (e.code == 'invalid-credential') {
      //  DialogeUtils.hideLoading(context: context);
        navigator.hideMyLoading();
        navigator.showMyMassage(massage: 'The supplied auth credential is incorrect , malformed or.......' );
        // DialogeUtils.showMasseg(
        //   context: context,
        //   masseage:
        //       'The supplied auth credential is incorrect , malformed or.......',
        //   title: 'Error',
        //   posActionName: 'Ok',
        // );
      }
    } catch (e) {

     // DialogeUtils.hideLoading(context: context);
      navigator.hideMyLoading();
      //DialogeUtils.showMasseg(context: context, masseage: e.toString());
      navigator.showMyMassage(massage: e.toString());

    }
  }
}
