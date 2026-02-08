class myUser {
  static const String collectionName = 'myUser';
  String id;
  String name;
  String email;
  myUser({required this.id , required this.name , required this.email});


///todo : obj =>json
Map<String,dynamic> tojson(){
 return {
   'id':id,
   'name':name,
   'email':email,
  };
}
///todo : json => obj
myUser.fromjson(Map<String,dynamic> data):this(
  id: data['id'],
  name: data['name'],
  email: data['email'],
);
}