import 'package:evently_app/home_screen/addEvent/eventDateOrTime.dart';
import 'package:evently_app/home_screen/opretionScreens/detailedScreen.dart';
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
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../taps/home/widget/TabItem.dart';

class editScreen extends StatefulWidget {
  static const String routeName = 'editScreen';
  editScreen({super.key});

  @override
  State<editScreen> createState() => _editScreenState();
}

class _editScreenState extends State<editScreen> {
  int selectedindex = 0;
  List<String> enevntNamesList = [];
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

  String selectedEventsImage = '';

  /// todo : image

  String selectedEventsName = '';

  /// todo : Name
  ///
  String title = '';

  /// todo : Tilte
  ///
  String description = '';

  /// todo : Description
  ///
  DateTime? selectedDate;

  String formatDate = '';

  TimeOfDay? selectedTime;

  String formatTime = '';

  late Eventlistprovider eventListProvider;

  late Userprovider userProvider;

  late Event event;

  @override
  Widget build(BuildContext context) {

    final event = ModalRoute.of(context)!.settings.arguments as Event;

    final TextEditingController titleController = TextEditingController();

    final TextEditingController descriptionController = TextEditingController();

    var size = MediaQuery.of(context).size;

    var themeProvider = Provider.of<appThemeProvider>(context);

    eventListProvider = Provider.of<Eventlistprovider>(context);

    userProvider = Provider.of<Userprovider>(context);

    enevntNamesList = [
      AppLocalizations.of(context)!.birthDay,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.exhibtion,
      AppLocalizations.of(context)!.bookClub,
    ];
    selectedEventsImage = themeProvider.isDark()
        ? eventsImageDarkMode[selectedindex]
        : eventsImageLighteMode[selectedindex];

    selectedEventsName = enevntNamesList[selectedindex];

    return Scaffold(
      appBar: AppBar(
        leading: ElevatedButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
                context,
                detailedScreen.routName,
                arguments: event ,
            );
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
          AppLocalizations.of(context)!.edit_event,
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
                      width: 1,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(event.eventImg),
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
                          text: event.eventName,
                          isSelecetd:
                              selectedindex ==
                              enevntNamesList.indexOf(eventName),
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
                  ///Title
                  AppLocalizations.of(context)!.title,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Coustomtxtitem(
                  controller: titleController,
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
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  onChanged: (text) {
                    title = event.eventTitle;
                  },
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please Enter Title';
                    }
                    return null;
                  },
                ),

                ///Textformfield Title
                SizedBox(height: size.height * 0.02),
                Text(
                  AppLocalizations.of(context)!.description,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),

                ///description
                Coustomtxtitem(
                  controller: descriptionController,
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
                  filled: themeProvider.appTheme == ThemeMode.dark
                      ? false
                      : true,
                  onChanged: (text) {
                    description = event.eventDescription;
                  },
                  validation: (text) {
                    if (text == null || text.trim().isEmpty) {
                      return 'please Enter Description';
                    }
                    return null;
                  },
                ),

                ///Textformfield Title
                SizedBox(height: size.height * 0.02),
                eventdateortime(
                  iconsDateOrTime: Icon(
                    Icons.calendar_month,
                    color: Theme.of(context).canvasColor,
                    size: 35,
                  ),
                  DateOrTimeEvent: AppLocalizations.of(context)!.event_date,
                  chooseDateOrTime: selectedDate == null
                      ? DateFormat('d MMMM').format(event.eventDate)
                      : DateFormat('d MMMM').format(selectedDate!),
                  OnTextDateOrTimeFun: chooseDate,
                ),
                eventdateortime(
                  iconsDateOrTime: Icon(
                    Icons.access_time_outlined,
                    color: Theme.of(context).canvasColor,
                    size: 35,
                  ),
                  DateOrTimeEvent: AppLocalizations.of(context)!.event_Time,
                  chooseDateOrTime: selectedTime == null
                      ? selectedTime!.format(context)
                      : event.eventTime,
                  // OnTextDateOrTimeFun: chooseTime,
                ),
                SizedBox(height: size.height * 0.06),
                Customebotton(
                  text: AppLocalizations.of(context)!.update,
                  onPressed: (){
                    String? uId = FirebaseAuth.instance.currentUser!.uid;
                    Event newEvent = Event(
                      id: event.id,
                        eventName: event.eventName,
                        eventImg: event.eventImg,
                        eventTitle: titleController.text,
                        eventDescription: descriptionController.text,
                        eventDate: selectedDate ?? event.eventDate,
                        eventTime:selectedTime!=null? selectedTime!.format(context):event.eventTime
                    );
                    if(_formKey.currentState!.validate()){
                      eventListProvider.updateEvent(newEvent,uId);
                      Navigator.popUntil(context, (route)=>route.isFirst);
                    }

                  },
                ),

                ///addEvent Button
              ],
            ),
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    selectedDate = chooseDate;
    if (selectedDate != null) {
      formatDate = DateFormat('MMM d , yyyy').format(selectedDate!);
      setState(() {});
    }
  }

  void chooseTime() async {
    var chooseTiime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    selectedTime = chooseTiime;
    if (selectedTime != null) {
      formatTime = selectedTime!.format(context);
    }
    setState(() {});
  }

  void updateEventAction() {

  }
}

/// then online
/// timeout offline
/// catchError () obj error
/// onError ()stack trace obj error
/// one Time read
/// Real Time Changes
