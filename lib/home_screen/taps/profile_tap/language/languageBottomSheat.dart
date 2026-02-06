import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/language_provider.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Languagebottomsheat extends StatefulWidget {
  const Languagebottomsheat({super.key});

  @override
  State<Languagebottomsheat> createState() => _LanguagebottomsheatState();
}

class _LanguagebottomsheatState extends State<Languagebottomsheat> {
  @override
  Widget build(BuildContext context) {
    var iconCheck = Icons.check_box;
    var size = MediaQuery.of(context).size;
    var languageObjProviderClass = Provider.of<AppLanguageProvider>(context);
    return Padding(
      padding:EdgeInsets.symmetric(vertical: size.height*0.04 , horizontal: size.width*0.04),
      child: Column(
        spacing:size.height*0.04 ,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            ///todo : change Language to English;
            onTap: (){
              languageObjProviderClass.changeLanguage('en');
            },
            child:languageObjProviderClass.appLanguage == ('en')
                ?getSelectedWidget(theme: AppLocalizations.of(context)!.english)
                :getUnSelectedWidget(theme: AppLocalizations.of(context)!.english)
          ),
          InkWell(
            ///todo : change Language to Arabic;
            onTap: (){
              languageObjProviderClass.changeLanguage('ar');
              },
            child: languageObjProviderClass.appLanguage == ('ar')
                ?getSelectedWidget(theme: AppLocalizations.of(context)!.arabic)
                :getUnSelectedWidget(theme: AppLocalizations.of(context)!.arabic)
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
