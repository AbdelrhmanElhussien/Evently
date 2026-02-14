import 'package:evently_app/home_screen/home_screen.dart';
import 'package:evently_app/home_screen/opretionScreens/EditScreen.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/dialoge_utils.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class detailedScreen extends StatelessWidget {
  static const String routName = 'detailedScreen' ;

  const detailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Event event = ModalRoute.of(context)!.settings.arguments as Event;
    var themeProvider = Provider.of<appThemeProvider>(context);
    var eventListProvider = Provider.of<Eventlistprovider>(context);
    var userProvider = Provider.of<Userprovider>(context);

    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
                context,
                HomeScreen.RoutName,
                arguments: event
            );
          },
          style: ElevatedButton.styleFrom(
            alignment: AlignmentGeometry.center,
            shadowColor: Colors.white,
            iconSize: 20,
            iconColor: themeProvider.isDark()
                ? appcolorDrakeMode.lightBlueColorDarkMode
                : appcolorDrakeMode.StrokeColorDarkMode,
            backgroundColor: themeProvider.isDark()
                ? Theme.of(context).scaffoldBackgroundColor
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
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
        titleSpacing: 20,
        actions: [
          GestureDetector(
            onTap: (){
              Navigator.pushReplacementNamed(context, editScreen.routeName,arguments: event);
            },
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
           onTap: () {
             DialogeUtils.showMassage(
                 context: context,
               title: 'Delete Event',
               masseage: "Are You Sure You Want To Delete This Event ?",
               posActionName: "Ok",
               posFun: () {
                   eventListProvider.deleteEvent(event.id, userProvider.currentUser?.id??'');
                 Navigator.popUntil(context, (route) => route.isFirst,);
               },
             );
           },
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
                  child: Image.asset(event.eventImg)),
            ),

            Text(event.eventTitle , style:Theme.of(context).textTheme.headlineLarge,),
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
                     Text(DateFormat('d MMMM').format(event.eventDate) , style: Theme.of(context).textTheme.labelSmall,),
                     SizedBox(height: size.height*0.0009,),
                     Text(event.eventTime,style:  Theme.of(context).textTheme.displaySmall,),
                   ],
                 )
                ],
              ),
            ),
            Text(AppLocalizations.of(context)!.description , style:Theme.of(context).textTheme.headlineSmall,),
            Container(
              padding: EdgeInsets.symmetric(horizontal: size.width*0.02 , vertical: size.height*0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border:Border.all(color: Theme.of(context).dividerColor , width: 2) ,
                // boxShadow: ,
              ),
              child: Text(event.eventDescription , style: Theme.of(context).textTheme.displayMedium,),

            ),

          ],
        ),
      ),
    );
  }
}
