
import 'package:evently_app/home_screen/addEvent/eventDateOrTime.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/coustomTxtItem.dart';
import 'package:evently_app/home_screen/taps/profile_tap/widget/customeBotton.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appAssets.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:evently_app/util/toastUtils.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../taps/home/widget/TabItem.dart';

class addEvent extends StatefulWidget {
  static const String routeName = 'addEvent';
  addEvent({super.key});

  @override
  State<addEvent> createState() => _addEventState();
}

class _addEventState extends State<addEvent> {
  int selectedindex = 0;
  List<String> enevntNamesList =[];
  List<String> eventsImageLighteMode = [
    appAsstes.birthdayImg,
    appAsstes.Sport,
    appAsstes.meeting,
    appAsstes.exhibition,
    appAsstes.book_Club,
  ];
  List<String> eventsImageDarkMode = [
    appAsstes.birthdayImgDarkMode,
    appAsstes.SportDrakMode,
    appAsstes.meetingDarkMode,
    appAsstes.exhibitionDarkMode,
    appAsstes.book_ClubDarkMode,
  ];
  var _formKey = GlobalKey<FormState>();

  String selectedEventsImage = '';/// todo : image

  String selectedEventsName = ''; /// todo : Name
  ///
  String title = ''; /// todo : Tilte
  ///
  String description = ''; /// todo : Description
  ///
  DateTime? selectedDate;

  String formatDate = '';

  TimeOfDay? selectedTime;

  String formatTime = '';
  late Eventlistprovider eventListProvider ;
  late Userprovider userProvider ;
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var themeProvider = Provider.of<appThemeProvider>(context);
    eventListProvider = Provider.of<Eventlistprovider>(context);
    userProvider = Provider.of<Userprovider>(context);
    enevntNamesList=[
      AppLocalizations.of(context)!.birthDay,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.exhibtion,
      AppLocalizations.of(context)!.bookClub,

    ];
    selectedEventsImage = themeProvider.isDark()
        ?eventsImageDarkMode[selectedindex]
        :eventsImageLighteMode[selectedindex];
    selectedEventsName = enevntNamesList[selectedindex];
    return Scaffold(
      appBar: AppBar(
        leading: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            iconSize: 20,
            iconColor: themeProvider.isDark()
                ? appcolorDrakeMode.lightBlueColorDarkMode
                : appcolorDrakeMode.StrokeColorDarkMode,
            backgroundColor: themeProvider.isDark()
                ? Colors.transparent
                : Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
              side: BorderSide(width: 1, color: Theme.of(context).dividerColor),
            ),
          ),
          child: Icon(Icons.arrow_back_ios, fontWeight: FontWeight.w800),
        ),
        title: Text(
          AppLocalizations.of(context)!.add_event,
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: size.height * 0.03,
          horizontal: size.width * 0.02,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Theme.of(context).dividerColor,
                      width:1
                    )
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                      child: Image.asset(selectedEventsImage)
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Container(
                  child: DefaultTabController(
                    length: enevntNamesList.length,
                    child: TabBar(
                      dividerColor: Colors.transparent,
                      labelPadding: EdgeInsets.zero,
                      tabAlignment: TabAlignment.center,
                      isScrollable: true,
                      indicatorColor: Colors.transparent,
                      onTap: (index) {
                        selectedindex = index;
                        setState(() {});
                      },
                      tabs: enevntNamesList.map((eventName) {
                        return Tabitem(
                          text: eventName,
                          isSelecetd:
                              selectedindex == enevntNamesList.indexOf(eventName),
                          selected: themeProvider.isDark()
                              ? appcolorDrakeMode.lightBlueColorDarkMode
                              : appcolorLightMode.mainColorLightMode,
                          Unselected: Colors.transparent,
          
                          selectedBorder: Colors.transparent,
                          UnselectedBorder: themeProvider.isDark()
                              ? appcolorDrakeMode.StrokeColorDarkMode
                              : appcolorLightMode.InputsColorLightMode,
                          selectedTextStyle: TextStyle(
                            color: themeProvider.isDark()
                                ? appcolorLightMode.BackgroundColorLightMode
                                : appcolorLightMode.BackgroundColorLightMode,
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                          ),
                          UnselectedTextStyle: TextStyle(
                            color: themeProvider.isDark()
                                ? appcolorDrakeMode.DisableColorDrakeMode
                                : appcolorLightMode.mainTextColorLightMode,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          borderRadius: 25,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SizedBox(height: size.height * 0.02),
                Text(
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),///Title
                Coustomtxtitem(
          
                  hintStyle: appstyle.regular14Gray,
                  lableStyle: appstyle.regular14Gray,
                  hintText: AppLocalizations.of(context)!.event_Title,
                  labelText: AppLocalizations.of(context)!.event_Title,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? Colors.transparent
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark ? false : true,
                  onChanged: (text) {
                    title = text;
                  },
                  validation: (text) {
                    if(text == null || text.trim().isEmpty){
                      return 'please Enter Title';
                    }return null;
                  },
                ),///Textformfield Title
                SizedBox(height: size.height * 0.02),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),///description
                Coustomtxtitem(
          
                  maxLines: 5,
                  hintStyle: appstyle.regular14Gray,
                  lableStyle: appstyle.regular14Gray,
                  hintText: AppLocalizations.of(context)!.event_description,
                  labelText: AppLocalizations.of(context)!.event_description,
                  borderColor: themeProvider.appTheme == ThemeMode.dark
                      ? appcolorDrakeMode.StrokeColorDarkMode
                      : appcolorDrakeMode.DisableColorDrakeMode,
                  fillColor: themeProvider.appTheme == ThemeMode.dark
                      ? Colors.transparent
                      : appcolorLightMode.InputsColorLightMode,
                  filled: themeProvider.appTheme == ThemeMode.dark ? false : true,
                  onChanged: (text) {
                    description = text;
                  },
                  validation: (text) {
                    if(text == null || text.trim().isEmpty){
                      return 'please Enter Description';
                    }return null;
                  },
                ),///Textformfield Title
                SizedBox(height: size.height * 0.02),
                eventdateortime(
                  iconsDateOrTime: Icon(
                    Icons.calendar_month,
                    color: Theme.of(context).canvasColor,
                    size: 35,
                  ),
                  DateOrTimeEvent: AppLocalizations.of(context)!.event_date,
                  chooseDateOrTime:selectedDate == null ? AppLocalizations.of(context)!.choose_date : formatDate,
                  OnTextDateOrTimeFun: chooseDate,
                ),
                eventdateortime(
                  iconsDateOrTime: Icon(
                    Icons.access_time_outlined,
                    color: Theme.of(context).canvasColor,
                    size: 35,
                  ),
                  DateOrTimeEvent: AppLocalizations.of(context)!.event_Time,
                  chooseDateOrTime:selectedTime == null ? AppLocalizations.of(context)!.choose_time:formatTime,
                  OnTextDateOrTimeFun: chooseTime,
                ),
                SizedBox(height: size.height * 0.06),
                Customebotton(
                    text: AppLocalizations.of(context)!.add_event,
                    addEventAction:addEventAction ,
                ),///addEvent Button
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate()async{
  var chooseDate= await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate:DateTime(2030)
    );
  selectedDate = chooseDate;
  if(selectedDate != null) {
    formatDate = DateFormat('MMM d , yyyy').format(selectedDate!);
    setState(() {

    });
  }
  }
  void chooseTime()async{
   var chooseTiime = await showTimePicker(context: context,
        initialTime: TimeOfDay.now()
    );
   selectedTime = chooseTiime;
   if(selectedTime != null) {
     formatTime = selectedTime!.format(context);
   }
   setState(() {

   });
  }
  void addEventAction(){
    if(_formKey.currentState?.validate() == true){
      /// todo : add Event
      Event event = Event(
          eventName: selectedEventsName,
          eventImg: selectedEventsImage,
          eventTitle: title,
          eventDescription: description,
          eventDate: selectedDate! ,
          eventTime: formatTime
      );
      FirebaseUtils.addeventToFireStore(event , userProvider.currentUser!.id)
          .then((value) =>  toastutils.flutterToast(///online
        msg: 'Events Add Successfully',
        BackgroundColor: appcolorDrakeMode.StrokeColorDarkMode,
        textColor: appcolorDrakeMode.mainTextColorDarkMode,
      ));
      ///todo :get data from fire store
      eventListProvider.getAllEventsFromFireStore(userProvider.currentUser!.id);
      Navigator.pop(context);
      //     .timeout(Duration(seconds: 1),
      //   onTimeout: () => toastutils.flutterToast(
      //     msg: 'Events Add Successfully',
      //     BackgroundColor: appcolorDrakeMode.StrokeColorDarkMode,
      //     textColor: appcolorDrakeMode.mainTextColorDarkMode,
      //   ));
      // ///todo :get data from fire store
      // eventListProvider.getAllEventsFromFireStore();
      // Navigator.pop(context);
    }
  }
}
/// then online
/// timeout offline
/// catchError () obj error
/// onError ()stack trace obj error
/// one Time read
/// Real Time Changes