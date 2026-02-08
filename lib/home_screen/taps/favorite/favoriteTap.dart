import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:provider/provider.dart';

import '../home/widget/eventItem.dart';
import '../profile_tap/widget/coustomTxtItem.dart';

class favoraitTap extends StatefulWidget {
  const favoraitTap({super.key});

  @override
  State<favoraitTap> createState() => _favoraitTapState();
}

class _favoraitTapState extends State<favoraitTap> {
  late Eventlistprovider eventlistprovider;
  late Userprovider userProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      eventlistprovider.getFavEvents(userProvider.currentUser!.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<appThemeProvider>(context);
    userProvider = Provider.of<Userprovider>(context);
    eventlistprovider = Provider.of<Eventlistprovider>(context);
    var size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: size.height * 0.05,
        backgroundColor: themeProvider.isDark()
            ? Colors.transparent
            : appcolorLightMode.mainColorLightMode,
      ),
      body: Column(
        children: [
          Container(
            height: size.height * 0.08,
            decoration: BoxDecoration(
              color: themeProvider.isDark()
                  ? Colors.transparent
                  : appcolorLightMode.mainColorLightMode,
              borderRadius: BorderRadius.only(
                bottomRight: Radius.circular(30),
                bottomLeft: Radius.circular(30),
              ),
            ),
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: size.width * 0.01),
              child: Coustomtxtitem(
                filled: themeProvider.isDark() ? false : true,
                fillColor: themeProvider.isDark()
                    ? Colors.transparent
                    : appcolorLightMode.BackgroundColorLightMode,
                borderColor: themeProvider.isDark()
                    ? appcolorDrakeMode.lightBlueColorDarkMode
                    : Colors.transparent,
                hintText: AppLocalizations.of(context)!.searche_for_event,
                labelText: AppLocalizations.of(context)!.searche_for_event,
                hintStyle: TextStyle(
                  color: themeProvider.isDark()
                      ? appcolorLightMode.BackgroundColorLightMode
                      : appcolorLightMode.DisableColorLightMode,
                ),
                lableStyle: TextStyle(
                  color: themeProvider.isDark()
                      ? appcolorDrakeMode.lightBlueColorDarkMode
                      : appcolorLightMode.DisableColorLightMode,
                ),
                SuffixIcon: Icon(
                  Bootstrap.search,
                  color: themeProvider.isDark()
                      ? appcolorDrakeMode.lightBlueColorDarkMode
                      : appcolorLightMode.DisableColorLightMode,
                ),
              ),
            ),
          ),
          Expanded(
            child: eventlistprovider.FavList.isEmpty
                ? Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_event_yet,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  )
                : ListView.separated(
                    itemBuilder: (context, index) {
                      return eventitem(event: eventlistprovider.FavList[index]);
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(height: size.height * 0.005);
                    },
                    itemCount: eventlistprovider.FavList.length,
                  ),
          ),
        ],
      ),
    );
  }
}
