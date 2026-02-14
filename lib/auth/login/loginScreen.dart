
import 'package:evently_app/auth/register/forgttenPasswordScreen.dart';
import 'package:evently_app/auth/register/registerScreen.dart';
import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/coustomTxtItem.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/customeBotton.dart'
    show Customebotton;
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/myUser.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:evently_app/util/dialoge_utils.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:provider/provider.dart';

class loginScreen extends StatefulWidget {
  static const String routeName = 'loginScreen';
  loginScreen({super.key});


  @override
  State<loginScreen> createState() => _loginScreenState();
}

class _loginScreenState extends State<loginScreen> {
  TextEditingController emilaController = TextEditingController();

  ///text: "abdo1@gmail.com"

  TextEditingController passwordController = TextEditingController();

  ///text: "12345678"

  var _formKey = GlobalKey<FormState>();
  bool isScure = false;
  bool obScureText = true;

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        title: Image.asset(appAsstes.eventlyAppBarlogo),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.03,
          horizontal: size.width * 0.02,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: size.height * 0.02,
              children: [
                Text(
                  AppLocalizations.of(context)!.login_to_your_account,
                  style: Theme.of(context).textTheme.labelLarge,
                ),

                Coustomtxtitem(
                  ///Email feild
                  hintStyle: appstyle.regular14Gray,
                  lableStyle: appstyle.regular14Gray,
                  prefixIcon: Icon(
                    Icons.email_outlined,
                    color: appcolorDrakeMode.DisableColorDrakeMode,
                  ),
                  hintText: AppLocalizations.of(context)!.enter_your_email,
                  labelText: AppLocalizations.of(context)!.enter_your_email,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  controller: emilaController,
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter Email';
                    }
                    final bool emailValid = RegExp(
                      r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
                    ).hasMatch(emilaController.text);
                    if (!emailValid) {
                      return 'Please Enter A Vaild Email';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.text,
                ),
                Coustomtxtitem(
                  /// password text feild
                  hintStyle: appstyle.regular14Gray,
                  lableStyle: appstyle.regular14Gray,
                  prefixIcon: Icon(
                    Icons.lock,
                    color: appcolorDrakeMode.DisableColorDrakeMode,
                  ),
                  SuffixIcon: IconButton(
                    onPressed: () {
                      isScure = !isScure;
                      obScureText = !obScureText;
                      setState(() {});
                    },
                    icon: isScure != true
                        ? Icon(
                            Icons.remove_red_eye,
                            color: appcolorDrakeMode.DisableColorDrakeMode,
                          )
                        : Icon(
                            Icons.remove_red_eye_outlined,
                            color: appcolorDrakeMode.DisableColorDrakeMode,
                          ),
                  ),
                  hintText: AppLocalizations.of(context)!.enter_your_password,
                  labelText: AppLocalizations.of(context)!.enter_your_password,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  controller: passwordController,
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter Passwrod';
                    }
                    return null;
                  },
                  obScureText: obScureText,
                  keyboardType: TextInputType.text,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () {
                        ///todo : navegation to forget password page
                        Navigator.of(
                          context,
                        ).pushNamed(forgetPassScreen.routeName);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.forget_password,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: Theme.of(context).canvasColor,
                          color: appcolorDrakeMode.lightBlueColorDarkMode,
                        ),
                      ),
                    ),
                  ],
                ),
                Customebotton(
                  text: AppLocalizations.of(context)!.login,
                  onPressed: login,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.dont_have_an_account,
                      style: Theme.of(context).textTheme.headlineMedium!
                          .copyWith(
                            color: appcolorDrakeMode.DisableColorDrakeMode,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        ///todo : navegation to create account page
                        Navigator.of(
                          context,
                        ).pushNamed(registerScreen.routeName);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.signup,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontSize: 16,
                          decoration: TextDecoration.underline,
                          decorationColor: Theme.of(context).canvasColor,
                          color: appcolorDrakeMode.lightBlueColorDarkMode,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Divider(
                        height: 3,
                        color: Theme.of(context).dividerColor,
                        thickness: 2,
                        endIndent: 8,
                        indent: 0.5,
                      ),
                    ),
                    Text(
                      AppLocalizations.of(context)!.or,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontSize: 28,
                        color: appcolorDrakeMode.lightBlueColorDarkMode,
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        height: 3,
                        color: Theme.of(context).dividerColor,
                        thickness: 2,
                        endIndent: 0.5,
                        indent: 8,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    ///todo : google Authentication
                    loginWithGoogle(context);
                  },
                  child: Image.asset(appAsstes.googleAuth),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login() async {
    if (_formKey.currentState?.validate() == true) {
      /// todo : login
      ///todo: show loading
      ///todo: Sigin in Auth
      DialogeUtils.showLoading(context: context, text: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
              /// todo : sign in
              email: emilaController.text,
              password: passwordController.text,
            );

        ///todo : read from firebaseFireStore
        var user = await FirebaseUtils.readUserFromFireStore(
          credential.user?.uid ?? '',
        );
        if (user == null) {
          return;
        }

        ///todo: added in provider
        var userProvider = Provider.of<Userprovider>(context, listen: false);
        userProvider.updateUser(user);
        var eventListPovider = Provider.of<Eventlistprovider>(
          context,
          listen: false,
        );
        eventListPovider.changeSelectedIndex(0, userProvider.currentUser!.id);
        eventListPovider.getFavEvents(userProvider.currentUser!.id);

        /// todo : hide loading
        DialogeUtils.hideLoading(context: context);

        ///todo: show massage
        DialogeUtils.showMassage(
          context: context,
          title: 'Login',
          masseage: 'Login Successefully',
          posActionName: 'Yes',
        );
      }
      ///todo: hide loading
      ///todo: show massage
      on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          ///todo: hide loading
          DialogeUtils.hideLoading(context: context);

          ///todo: show massage
          DialogeUtils.showMassage(
            context: context,
            masseage: 'The password provided is too weak.',
            negActionName: 'No',
          );
        }
      } catch (e) {
        DialogeUtils.showMassage(context: context, masseage: e.toString());
      }
    }
  }

  Future<void> loginWithGoogle(BuildContext context) async {

    try {
      /// todo: very Important  trick
      final GoogleSignIn signIn =  GoogleSignIn.instance;
      signIn.initialize(serverClientId:'956931422104-p49vcgd7h7430ki7p09inmdt9secstv6.apps.googleusercontent.com' );

      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await GoogleSignIn.instance.authenticate();

      if (googleUser == null) return; // User cancelled

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      final usercredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final firebseUser = usercredential.user;
      if (firebseUser != null) {
        myUser user = myUser(
          id: firebseUser.uid,
          name: firebseUser?.displayName ?? '',
          email: firebseUser?.email ?? '',
        );
        FirebaseUtils.addUserToFireStore(user);
        var userProvider = Provider.of<Userprovider>(context, listen: false);
        userProvider.updateUser(user);
        var appEventProvider = Provider.of<Eventlistprovider>(
          context,
          listen: false,
        );
        appEventProvider.changeSelectedIndex(0, user.id);
        DialogeUtils.showMassage(
          context: context,
          masseage: "Google Sign In Successfully",
          posActionName: 'Ok',
          posFun: () =>
              Navigator.pushReplacementNamed(context, HomeScreen.RoutName),
        );
      }
    } catch (e) {
      DialogeUtils.showMassage(
        context: context,
        masseage: 'Feild Login With Goolge',
        posActionName: "ok",
        posFun: () => Navigator.pop(context),
      );
    }
  }
}
