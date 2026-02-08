import 'package:evently_app/auth/login/loginScreen.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/Setting-Item.dart';
import 'package:evently_app/home_screen/taps/profile_tap/language/languageBottomSheat.dart';
import 'package:evently_app/home_screen/taps/profile_tap/theme/themeBottomSheat.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileTap extends StatefulWidget {
  const ProfileTap({super.key});

  @override
  State<ProfileTap> createState() => _ProfileTapState();
}

class _ProfileTapState extends State<ProfileTap> {
  bool isDark = false;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var appthemeProvider = Provider.of<appThemeProvider>(context);
    var usreproivider = Provider.of<Userprovider>(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: size.height*0.07 , horizontal: size.width*0.03),
        child: Column(
          spacing: size.height*0.008,
          children: [
            Image.asset(appAsstes.routeImg),
            Text(usreproivider.currentUser!.name,style: Theme.of(context).textTheme.headlineLarge,),
            Text(usreproivider.currentUser!.email , style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: size.height*0.04,),

            settingItem(text:AppLocalizations.of(context)!.dark_mode,
                item: Switch(
                    value: isDark ,
                    activeThumbColor: appcolorDrakeMode.mainColorDarkMode,
                    inactiveThumbColor: appcolorLightMode.InputsColorLightMode,
                    onChanged: (newValue){
                      // showThemeBottomSheat(newValue);
                      isDark = newValue;
                      appthemeProvider.changeAppTheme(
                          isDark
                              ?ThemeMode.dark
                              :ThemeMode.light
                      );
                      setState(() {
                      });
                    }
                )
            ),
            settingItem(text: AppLocalizations.of(context)!.language,
                item:  IconButton(onPressed: (){
                  showLanguageBottomSheat();
                }, icon: Icon(Icons.arrow_forward_ios ,
                  color:appthemeProvider.appTheme == ThemeMode.dark
                    ?appcolorDrakeMode.mainColorDarkMode
                    :appcolorLightMode.mainTextColorLightMode  ,))
            ),
            
            settingItem(
                text: AppLocalizations.of(context)!.logout,
                item:  IconButton(onPressed: (){
                  // showThemeBottomSheat();
                  Navigator.pushNamedAndRemoveUntil(context, loginScreen.routeName, (route) => false,);
                }, icon: Icon(Icons.logout , color: Colors.red,))
            ),

          ],
        ),
      ),
    );
  }

  void showLanguageBottomSheat(){
    showModalBottomSheet(context: context,
        builder:(context) => Languagebottomsheat(), );
  }
  void showThemeBottomSheat(newValue){
    showModalBottomSheet(context: context,
      builder:(context) => themebottomsheat(isActive: newValue,), );
  }
}
