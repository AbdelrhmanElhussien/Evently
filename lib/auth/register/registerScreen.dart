import 'package:evently_app/auth/register/register_navigator.dart';
import 'package:evently_app/auth/register/register_view_model.dart';
import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/coustomTxtItem.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/customeBotton.dart';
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
import 'package:provider/provider.dart';

class registerScreen extends StatefulWidget {
  static const String routeName = 'registerScreen';
  registerScreen({super.key});

  @override
  State<registerScreen> createState() => _registerScreenState();
}

class _registerScreenState extends State<registerScreen>
    implements RegisterNavigator {
  TextEditingController emilaController = TextEditingController(
    text: "abdo1@gmail.com",
  );

  TextEditingController passwordController = TextEditingController(
    text: "12345678",
  );

  TextEditingController rePasswordController = TextEditingController(
    text: "12345678",
  );

  TextEditingController nameController = TextEditingController(
    text: 'Abdelrhman',
  );

  var _formKey = GlobalKey<FormState>();
  bool isScure = false;
  bool obScureText = true;

  RegisterViewModel viewModel = RegisterViewModel();
  @override
  void initState() {
    // TODO: implement initState
    viewModel.navigator = this;
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);

    return ChangeNotifierProvider(
      create: (context) => viewModel, //stateManagment
      child: Scaffold(
        appBar: AppBar(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: size.height * 0.02,
              children: [
                Text(
                  AppLocalizations.of(context)!.create_account,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                Coustomtxtitem(
                  ///name
                  hintStyle: appstyle.regular14Gray,
                  lableStyle: appstyle.regular14Gray,
                  prefixIcon: Icon(
                    Icons.person,
                    color: appcolorDrakeMode.DisableColorDrakeMode,
                  ),
                  hintText: AppLocalizations.of(context)!.enter_your_name,
                  labelText: AppLocalizations.of(context)!.enter_your_name,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? Colors.transparent
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  controller: nameController,
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter your Name';
                    }
                    return null;
                  },
                  keyboardType: TextInputType.text,
                ),
                Coustomtxtitem(
                  /// email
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
                      ? Colors.transparent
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
                  obScureText: obScureText,
                  keyboardType: TextInputType.text,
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
                      ? Colors.transparent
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
                ),
                Coustomtxtitem(
                  ///Re_password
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
                  hintText: AppLocalizations.of(context)!.confirm_your_password,
                  labelText: AppLocalizations.of(
                    context,
                  )!.confirm_your_password,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? Colors.transparent
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  controller: rePasswordController,
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'Please Enter Re-Passwrod';
                    }

                    if (text != passwordController.text) {
                      return "Re-Password doesn't match password";
                    }
                    return null;
                  },
                  obScureText: obScureText,
                  keyboardType: TextInputType.text,
                ),
                SizedBox(height: size.height * 0.03),
                Customebotton(
                  text: AppLocalizations.of(context)!.signup,
                  onPressed: register,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.already_have_an_account,
                      style: Theme.of(context).textTheme.headlineMedium!
                          .copyWith(
                            color: appcolorDrakeMode.DisableColorDrakeMode,
                          ),
                    ),
                    TextButton(
                      onPressed: () {
                        ///todo : navegation to loginPage
                        Navigator.pop(context);
                      },
                      child: Text(
                        AppLocalizations.of(context)!.login,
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

  void register() async {
    if (_formKey.currentState?.validate() == true) {
      viewModel.register(
        emilaController.text,
        passwordController.text,
        context,
      );
    }
  }

  @override
  void hideMyLoading() {
    // TODO: implement hideMyLoading
    DialogeUtils.hideLoading(context: context);
  }

  @override
  void showMyLoading({required String Loadingmassage}) {
    // TODO: implement showMyLoading
    DialogeUtils.showLoading(context: context, text: Loadingmassage);
  }

  @override
  void showMyMassage({required String massage}) {
    // TODO: implement showMyMassage
    DialogeUtils.showMassage(
      context: context,
      masseage: massage,
      posActionName: "Ok",
      posFun: () =>
          Navigator.pushReplacementNamed(context, HomeScreen.RoutName),
    );
  }

}
