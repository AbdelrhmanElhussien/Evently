import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/home_screen/opretionScreens/detailedScreen.dart';
import 'package:evently_app/home_screen/taps/home/widget/TabItem.dart';
import 'package:evently_app/home_screen/taps/home/widget/eventItem.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/appStyle.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

class homeTap extends StatefulWidget {
  homeTap({super.key});
  @override
  State<homeTap> createState() => _homeTapState();
}

class _homeTapState extends State<homeTap> {
  late Eventlistprovider eventListProvider;
  late Userprovider userProvider;


  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      eventListProvider.getAllEventsFromFireStore(userProvider.currentUser!.id);
    });
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<appThemeProvider>(context);
    userProvider = Provider.of<Userprovider>(context);
    eventListProvider = Provider.of<Eventlistprovider>(context);
    eventListProvider.getEventList(context);

    var size = MediaQuery.of(context).size;
    List<IconData> iconList = [
      Icons.border_all_outlined,
      Icons.bike_scooter,
      LineAwesome.birthday_cake_solid,
      Icons.meeting_room_outlined,
      FontAwesome.gamepad_solid,
      Icons.work_outline_sharp,
      Icons.bookmark_add,
      Clarity.on_holiday_line,
      MingCute.fork_knife_line,
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: themeProvider.isDark()
            ? Colors.transparent
            : appcolorLightMode.mainColorLightMode,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: size.height * 0.003,
          children: [
            Text(
              AppLocalizations.of(context)!.welcome_back,
              style: appstyle.regular14DarkGray,
            ),
            Text(
              userProvider.currentUser?.name ?? '',
              style: themeProvider.isDark()
                  ? appstyle.mediume20white
                  : appstyle.mediume20white,
            ),
          ],
        ),
        actions: [
          Icon(
            themeProvider.isDark()
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined,
            color: themeProvider.isDark()
                ? appcolorDrakeMode.StrokeColorDarkMode
                : appcolorLightMode.BackgroundColorLightMode,
          ),
          Container(
            padding: EdgeInsets.symmetric(
              vertical: size.height * 0.005,
              horizontal: size.width * 0.01,
            ),
            margin: EdgeInsets.symmetric(horizontal: size.width * 0.02),
            decoration: BoxDecoration(
              color: themeProvider.isDark()
                  ? appcolorDrakeMode.StrokeColorDarkMode
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: themeProvider.isDark()
                    ? Colors.transparent
                    : appcolorLightMode.BackgroundColorLightMode,
                width: 1,
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.en,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: size.height * 0.10,
            decoration: BoxDecoration(
              color: themeProvider.isDark()
                  ? Colors.transparent
                  : appcolorLightMode.mainColorLightMode,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(30),
                bottomLeft: Radius.circular(30),
              ),
            ),
            child: DefaultTabController(
              length: eventListProvider.getEventList(context).length,
              child: TabBar(
                labelPadding: EdgeInsets.zero,
                tabAlignment: TabAlignment.center,
                isScrollable: true,
                indicatorColor: Colors.transparent,
                onTap: (index) {
                  eventListProvider.changeSelectedIndex(
                    index,
                    userProvider.currentUser!.id,
                  );
                },
                tabs: eventListProvider.getEventList(context).map((eventName) {
                  return Tabitem(
                    text: eventName,
                    isSelecetd:
                        eventListProvider.selectedIndex ==
                        eventListProvider
                            .getEventList(context)
                            .indexOf(eventName),
                    selected: themeProvider.isDark()
                        ? appcolorDrakeMode.lightBlueColorDarkMode
                        : appcolorLightMode.BackgroundColorLightMode,
                    Unselected: Colors.transparent,

                    selectedBorder: Colors.transparent,
                    UnselectedBorder: themeProvider.isDark()
                        ? appcolorDrakeMode.StrokeColorDarkMode
                        : appcolorLightMode.InputsColorLightMode,
                    selectedTextStyle: TextStyle(
                      color: themeProvider.isDark()
                          ? appcolorLightMode.BackgroundColorLightMode
                          : appcolorLightMode.mainColorLightMode,
                      fontSize: 25,

                      fontWeight: FontWeight.w800,
                    ),
                    UnselectedTextStyle: TextStyle(
                      color: themeProvider.isDark()
                          ? appcolorDrakeMode.DisableColorDrakeMode
                          : appcolorLightMode.BackgroundColorLightMode,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                    borderRadius: 16,
                  );
                }).toList(),
              ),
            ),
          ),
          SizedBox(height: size.height * 0.008),
          Expanded(
            child: eventListProvider.fillterList.isEmpty
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_event_yet,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      final Event event = eventListProvider.eventList[index];
                      return GestureDetector(
                        onTap: () {
                          /// todo: navigate to Event Detailed Screen
                          Navigator.pushReplacementNamed(
                            context,
                            detailedScreen.routName,
                              arguments:event,
                          );
                        },
                        child: eventitem(
                          event: eventListProvider.fillterList[index],
                        ),
                      );
                    },

                    separatorBuilder: (context, index) {
                      return SizedBox(height: size.height * 0.005);
                    },
                    itemCount: eventListProvider.fillterList.length,
                  ),
          ),
          SizedBox(height: size.height * 0.05),
        ],
      ),
    );
  }
}
