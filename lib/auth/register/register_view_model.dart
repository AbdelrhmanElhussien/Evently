//todo: viewModel => observable => StateManagment
import 'package:evently_app/auth/register/register_navigator.dart';
import 'package:evently_app/model/myUser.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart' show Provider;

class RegisterViewModel extends ChangeNotifier {
  //todo: hold data  - handel logic

 late RegisterNavigator navigator ;

  void register(String email , String password , BuildContext context)async{
      /// todo : register
      ///todo : add User auth
      navigator.showMyLoading(Loadingmassage: 'Loading...');
     // DialogeUtils.showLoading(context: context, text: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          ///todo : create
          email: email,
          password: password,
        );

        ///todo: hide loading
        navigator.hideMyLoading();
        //DialogeUtils.hideLoading(context: context);

        // ///todo : add User FirebaseFireStore
        // myUser user = myUser(id: credential.user?.uid??'', name: nameController.text, email: emilaController.text);
        // await FirebaseUtils.addUserToFireStore(user);
        // ///todo : add User provider
        // var userProvider = Provider.of<Userprovider>(context,listen: false);
        // userProvider.ubdateUser(user);
        // var eventListPovider = Provider.of<Eventlistprovider>(context,listen: false);
        // eventListPovider.changeSelectedIndex(0, userProvider.currentUser!.id);
        ///todo: show massage
        ///
        navigator.showMyMassage(massage: 'Regstier Successefully');

        // DialogeUtils.showMasseg(
        //   context: context,
        //   masseage: 'Regstier Successefully',
        //   title: 'Login Success',
        //   posActionName: 'Yes',
        //
        // );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          ///todo: hide loading
          navigator.hideMyLoading();
          //DialogeUtils.hideLoading(context: context);

          ///todo: show massage
        navigator.showMyMassage(massage: 'The password provided is too weak.');
         /* DialogeUtils.showMasseg(
              context: context,
              masseage: 'The password provided is too weak.',
              posActionName: 'yes',
              title: 'Error'
          );*/
        }
      } catch (e) {
        navigator.showMyMassage(massage: e.toString());
        //DialogeUtils.showMasseg(context: context, masseage: e.toString());

    }
  }
}