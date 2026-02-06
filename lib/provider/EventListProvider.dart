import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:evently_app/util/toastUtils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

class Eventlistprovider extends ChangeNotifier {
  /// todo : data
  List<Event> eventList = [];
  List<Event> fillterList = [];
  List<String> enevntNamesList = [];
  List<Event> FavList = [];
  int selectedIndex = 0;
  List<String> getEventList(BuildContext context) {
    return enevntNamesList = [
      AppLocalizations.of(context)!.all,
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthDay,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workShop,
      AppLocalizations.of(context)!.bookClub,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
  }

  /// todo : function
  void getAllEventsFromFireStore() async {
    ///todo : get alla events
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection().get();
    eventList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    fillterList = eventList;

    /// todo : sorting Events
    eventList.sort((event1, event2) {
      return event1.eventDate.compareTo(event2.eventDate);
    });
    notifyListeners();
  }

  void getFillterEventsFromFireStore() async {
    ///List<Event>
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection().get();
    eventList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();

    ///filtter List<Event>
    fillterList = eventList.where((event) {
      return event.eventName == [selectedIndex];
    }).toList();
    notifyListeners();
  }

  /// by fireStore bulid in function flittring
  void getFillterEventsFromFireStore1() async {
    ///List<Event>
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection()
            .orderBy('event_date')
            .where('event_name', isEqualTo: enevntNamesList[selectedIndex])
            .get();
    fillterList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();

    notifyListeners();
  }

  void changeSelectedIndex(int newIndex) {
    selectedIndex = newIndex;
    selectedIndex == 0
        ? getAllEventsFromFireStore()
        : getFillterEventsFromFireStore1();
  }

  void UpdateIsFav(Event event) {
    FirebaseUtils.getEventsCollection()
        .doc(event.id)
        .update({'is_fav': !event.isfav})
        .timeout(
          /// one time read offlinew
          Duration(milliseconds: 500),
          onTimeout: () {
            toastutils.flutterToast(
              msg: 'Events Updated Successfully',
              BackgroundColor: appcolorDrakeMode.StrokeColorDarkMode,
              textColor: appcolorDrakeMode.mainTextColorDarkMode,
            );
            selectedIndex == 0
                ? getAllEventsFromFireStore()
                : getFillterEventsFromFireStore1();
            getFavEvents();

            /// todo :update delete un favourite
          },
        );
  }

  void getFavEvents() async {
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection()
            .orderBy('event_date')
            .where('is_fav', isEqualTo: true)
            /// filtter buit in function firebase
            .get();
    FavList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    notifyListeners();
  }
}
