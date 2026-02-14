import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/util/appColor.dart';
import 'package:evently_app/util/firebase_utils.dart';
import 'package:evently_app/util/toastUtils.dart';
import 'package:firebase_core/firebase_core.dart';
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
  void getAllEventsFromFireStore(String uId) async {
    ///todo : get alla events
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection(uId).get();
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

  ///getAllUpdatedEventsFromFireStore

  void getFillterEventsFromFireStore(String uId) async {
    ///List<Event>
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection(uId).get();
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
  void getFillterEventsFromFireStore1(String uId) async {
    ///List<Event>
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection(uId)
            .orderBy('event_date')
            .where('event_name', isEqualTo: enevntNamesList[selectedIndex])
            .get();
    fillterList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();

    notifyListeners();
  }

  void changeSelectedIndex(int newIndex, String uId) {
    selectedIndex = newIndex;
    selectedIndex == 0
        ? getAllEventsFromFireStore(uId)
        : getFillterEventsFromFireStore1(uId);
  }

  void UpdateIsFav(Event event, String uId) {
    FirebaseUtils.getEventsCollection(
      uId,
    ).doc(event.id).update({'is_fav': !event.isfav}).then((value) {
      toastutils.flutterToast(
        msg: 'Events Updated Successfully',
        BackgroundColor: appcolorDrakeMode.StrokeColorDarkMode,
        textColor: appcolorDrakeMode.mainTextColorDarkMode,
      );
      selectedIndex == 0
          ? getAllEventsFromFireStore(uId)
          : getFillterEventsFromFireStore1(uId);
      getFavEvents(uId);
    });
    //   .timeout(/// one time read offlinew
    // Duration(milliseconds: 500),
    //     onTimeout: () {
    //       toastutils.flutterToast(
    //         msg: 'Events Updated Successfully',
    //         BackgroundColor: appcolorDrakeMode.StrokeColorDarkMode,
    //         textColor: appcolorDrakeMode.mainTextColorDarkMode,
    //       );
    //       selectedIndex == 0
    //           ? getAllEventsFromFireStore()
    //           : getFillterEventsFromFireStore1();
    //       getFavEvents();
    //
    //       /// todo :update delete un favourite
    //     },
    //   );
  }

  void getFavEvents(String uId) async {
    QuerySnapshot<Event> querySnapshot =
        await FirebaseUtils.getEventsCollection(uId)
            .orderBy('event_date')
            .where('is_fav', isEqualTo: true)
            /// filtter buit in function firebase
            .get();
    FavList = querySnapshot.docs.map((doc) {
      return doc.data();
    }).toList();
    notifyListeners();
  }

  Future<void> updateEvent(Event event, String userId) async {
    var collection = FirebaseUtils.getEventsCollection(userId);

    ///collection
    await collection
        .doc(event.id)
        .update(event.toFireStore())
        .then(
          (value) => selectedIndex == 0
              ? getAllEventsFromFireStore(userId)
              : getFillterEventsFromFireStore1(userId),
        )
        .catchError((error) {
          print('Update failed: $error');
        });
  }

  Future<void> deleteEvent(String eventId, String uId) async {
    var collection = await FirebaseUtils.getEventsCollection(uId);
    await collection
        .doc(eventId)
        .delete()
        .then(
          (value) => selectedIndex == 0
              ? getAllEventsFromFireStore(uId)
              : getFillterEventsFromFireStore1(uId),
        );
  }
}
