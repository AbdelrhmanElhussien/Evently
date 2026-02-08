import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/provider/EventListProvider.dart';
import 'package:evently_app/provider/UserProvider.dart';
import 'package:evently_app/provider/app_theme_provider.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class eventitem extends StatelessWidget{
  final Event event;
  eventitem({super.key, required this.event});

  bool isActive = false;

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<appThemeProvider>(context);
    var eventPovider = Provider.of<Eventlistprovider>(context);
    var userprovider = Provider.of<Userprovider>(context);
    var size = MediaQuery.of(context).size;
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.008,
        horizontal: size.width * 0.008,
      ),
      margin: EdgeInsets.symmetric(
        vertical: size.height * 0.003,
        horizontal: size.width * 0.008,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(event.eventImg),
          fit: BoxFit.fill,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor, width: 2),
      ),
      child: Column(
        spacing: 150,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: themeProvider.isDark()
                  ? appcolorDrakeMode.bg
                  : appcolorLightMode.InputsColorLightMode,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Text(
              DateFormat('d MMM').format(event.eventDate),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: size.width * 0.007),
            decoration: BoxDecoration(
              color: themeProvider.isDark()
                  ? appcolorDrakeMode.bg
                  : appcolorLightMode.InputsColorLightMode,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Theme.of(context).dividerColor,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  event.eventTitle,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                IconButton(
                  onPressed: () {
                    ///todo : favourite
                    // isActive = !isActive;
                    eventPovider.UpdateIsFav(event,userprovider.currentUser!.id);
                  },
                  icon: Icon(
                    event.isfav  ? Icons.favorite : Icons.favorite_border_outlined,
                    color: themeProvider.isDark()
                        ? appcolorDrakeMode.lightBlueColorDarkMode
                        : appcolorLightMode.mainColorLightMode,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
