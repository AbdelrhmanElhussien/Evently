import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/model/eventModel.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseUtils {
/// todo: create collection
  static CollectionReference<Event> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
      fromFirestore: (snapshot, options) =>
          Event.fromFireStore(snapshot.data()!), /// read
      toFirestore: (event, options) => event.toFireStore(), /// write
    );
  }

  static Future<void> addeventToFireStore(Event event){
   var collectionRef =  getEventsCollection(); /// todo : create collection
   DocumentReference document = collectionRef.doc();
    event.id  = document.id; /// todo : auto id
    return document.set(event);
  }

}

///firebase = json => map
/// json => object form firebase to flutter
/// object => json from flutter to firebase
