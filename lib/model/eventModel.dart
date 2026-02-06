import 'package:cloud_firestore/cloud_firestore.dart';

class Event { /// data class
  static const collectionName = 'Event';

   ///attributes
  String id;
  String eventImg;
  String eventName;
  String eventTitle;
  String eventDescription;
  DateTime eventDate;
  String eventTime;
  bool isfav;

  Event({
    this.id = '',
    required this.eventName,
    required this.eventImg,
    required this.eventTitle,
    required this.eventDescription,
    required this.eventDate,
    required this.eventTime,
    this.isfav = false
  });
 ///json => object
  Event.fromFireStore(Map<String, dynamic> data):this(
    id: data['id'],
    eventName: data['event_name'],
    eventImg:data['event_img'],
    eventTitle:data['event_title'],
    eventDescription: data['event_description'],
    eventDate: (data['event_date'] as Timestamp).toDate(),
    eventTime: data['event_time'],
    isfav: data['is_fav'] ?? false,
  );
///object => json(map)
Map<String,dynamic>toFireStore(){
  return {
    'id' : id,
    'event_name' : eventName,
    'event_img' : eventImg,
    'event_title' : eventTitle,
    'event_description' : eventDescription,
    'event_date' : eventDate,
    'event_time' : eventTime,
    'is_fav' : isfav,
  };
}

}
