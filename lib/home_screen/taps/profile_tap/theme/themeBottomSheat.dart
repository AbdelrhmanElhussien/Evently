import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/provider/language_provider.dart';
import 'package:evently_app/util/AppTheme.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class themebottomsheat extends StatefulWidget {
  bool isActive = false;
  themebottomsheat({super.key , required this.isActive});

  @override
  State<themebottomsheat> createState() => _themebottomsheatState();
}

class _themebottomsheatState extends State<themebottomsheat> {
  bool isActive = false;
  @override
  Widget build(BuildContext context) {
    var iconCheck = Icons.check_box;
    var size = MediaQuery.of(context).size;
    var themeObjProviderClass = Provider.of<appThemeProvider>(context);
    return Padding(
      padding:EdgeInsets.symmetric(vertical: size.height*0.04 , horizontal: size.width*0.04),
      child: Column(
        spacing:size.height*0.04 ,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            ///todo : change Theme to dark;
            onTap: (){
              themeObjProviderClass.appTheme =  ThemeMode.dark;
            },
            child:themeObjProviderClass.appTheme==ThemeMode.dark?
                getSelectedWidget(theme: AppLocalizations.of(context)!.dark)
                : getUnSelectedWidget(theme: AppLocalizations.of(context)!.dark)
          ),
          InkWell(
            ///todo : change Theme to light;
            onTap: (){
              themeObjProviderClass.appTheme = ThemeMode.light;
              },
            child: themeObjProviderClass.appTheme == ThemeMode.light
                ?getSelectedWidget(theme: AppLocalizations.of(context)!.light)
                :getUnSelectedWidget(theme: AppLocalizations.of(context)!.light)
          ),
        ],
      ),
    );
  }
  Widget getSelectedWidget({required String theme}){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,style: appstyle.bold20Black,),
        Icon(Icons.check_box),
      ],
    );
  }
  Widget getUnSelectedWidget({required String theme}){
    return Text(theme , style: appstyle.bold20Black,);
  }
}
