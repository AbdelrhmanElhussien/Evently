import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class detailedScreen extends StatelessWidget {
  static const String routName = 'detailedScreen' ;
  const detailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    //int index = ModalRoute.of(context)?.settings.arguments as int;
    var themeProvider = Provider.of<appThemeProvider>(context);
    var eventListProvider = Provider.of<Eventlistprovider>(context);
  var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            shadowColor: Colors.white,
            iconSize: 20,
            iconColor: themeProvider.isDark()
                ? appcolorDrakeMode.lightBlueColorDarkMode
                : appcolorDrakeMode.StrokeColorDarkMode,
            backgroundColor: themeProvider.isDark()
                ? Theme.of(context).scaffoldBackgroundColor
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(width: 1, color: Theme.of(context).dividerColor),
            ),
          ),
          child: Icon(Icons.arrow_back_ios, fontWeight: FontWeight.w800),
        ),
        title: Text(
          AppLocalizations.of(context)!.event_details,
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: (){},
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: size.width*0.01),
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius:BorderRadius.circular(8) ,
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child:themeProvider.isDark()? Image.asset(appAsstes.editButtoninDarkTheme):Image.asset(appAsstes.editButtoninLightTheme),
            ),
          ),
          GestureDetector(
           onTap: () {},
            child: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius:BorderRadius.circular(8) ,
                border: Border.all(color: Theme.of(context).dividerColor),
              ),
              child:Image.asset(appAsstes.deleteButton),
            ),
          )
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width*0.03,vertical: size.height*0.009),
        child: Column(
          spacing: 15,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border:Border.all(color: Theme.of(context).dividerColor , width: 2),
                // boxShadow: ,
              ),
              child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: Image.asset(appAsstes.birthdayImg)),
            ),

            Text("We Are Going TO Play Football" , style:Theme.of(context).textTheme.headlineLarge,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: size.width*0.02 , vertical: size.height*0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border:Border.all(color: Theme.of(context).dividerColor , width: 2) ,
                // boxShadow: ,
              ),
              child: Row(
                children: [
                   Image.asset(appAsstes.calenderImgInDarkTheme),
                  SizedBox(width: size.width*0.02,),
                 Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     Text('21 jan' , style: Theme.of(context).textTheme.labelSmall,),
                     SizedBox(height: size.height*0.0009,),
                     Text('12:12 Pm',style:  Theme.of(context).textTheme.displaySmall,),
                   ],
                 )
                ],
              ),
            ),
            Text(AppLocalizations.of(context)!.description , style:Theme.of(context).textTheme.headlineLarge,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: size.width*0.02 , vertical: size.height*0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border:Border.all(color: Theme.of(context).dividerColor , width: 2) ,
                // boxShadow: ,
              ),
              child: Text('Description' , style: Theme.of(context).textTheme.labelSmall,),

            ),

          ],
        ),
      ),
    );
  }
}
