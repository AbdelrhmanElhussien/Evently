
import 'package:evently_app/home_screen/taps/profile_tap/widget/customeBotton.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class forgetPassScreen extends StatelessWidget {
  static const String routeName = 'forgetPassScreen';
  const forgetPassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.forget_password , style: Theme.of(context).appBarTheme.titleTextStyle,),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.03,
          horizontal: size.width * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: size.height * 0.02,
          children: [
           Image.asset(appAsstes.forgetImg , color:themeProvider.isDark()?appcolorLightMode.InputsColorLightMode:appcolorDrakeMode.lightBlueColorDarkMode,),
           SizedBox(height: size.height*0.03,),
            Customebotton(text: AppLocalizations.of(context)!.reset_password,),


          ],
        ),
      ),
    );
  }
}
