import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:evently_app/model/myUser.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseUtils {
  /// todo: create collection

  static CollectionReference<myUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(myUser.collectionName)
        .withConverter<myUser>(
          fromFirestore: (snapshot, options) =>
              myUser.fromjson(snapshot.data()!),
          toFirestore: (user, options) => user.tojson(),
        );

    ///
  }

  ///create collection user
  static Future<void> addUserToFireStore(myUser myUser) {
    return getUsersCollection().doc(myUser.id).set(myUser);
  }

  /// added user in collection
  static Future<myUser?> readUserFromFireStore(String uId) async {
    DocumentSnapshot<myUser> snapshot = await getUsersCollection()
        .doc(uId)
        .get();
    return snapshot.data();
  }

  ///read user from FirebaseFireStore

  static CollectionReference<Event> getEventsCollection(String uId) {
    return getUsersCollection()
        .doc(uId)
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromFireStore(snapshot.data()!),

          /// read
          toFirestore: (event, options) => event.toFireStore(),

          /// write
        );
  }

  static Future<void> addeventToFireStore(Event event, String uId) {
    var collectionRef = getEventsCollection(uId);

    /// todo : create collection
    DocumentReference document = collectionRef.doc();
    event.id = document.id;

    /// todo : auto id
    return document.set(event);
  }

  static Future<void> updateEvent({
    required String eventId,
    required DateTime eventDate,
    required String eventTilte,
    required String eventDesc,
    required String eventImage,
  }) async {
    try {
      getEventsCollection(eventId);
      Map<String, dynamic> updateData = {};
      if (eventDate != null) updateData['event_date'] = eventDate;
      if (eventTilte != null) updateData['event_title'] = eventTilte;
      if (eventDesc != null) updateData['event_description'] = eventDesc;
      if (eventImage != null) updateData['event_img'] = eventImage;
      await getEventsCollection(eventId).doc(eventId).update(updateData);
      print("Event Updated Successfully");

    }
    catch (e) {
      print("Failed to update event: $e");
      rethrow;
    }
  }
  // static void
}


///firebase = json => map
/// json => object form firebase to flutter
/// object => json from flutter to firebase
