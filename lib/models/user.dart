import 'dart:convert';

class User{
  final String id;
  final String fullName;
  final String email;
  final String state;
  final String city;
  final String locality;
  final String password;
  final String token;

  User({
    required this.id,
    required this.fullName,
    required this.email,
    required this.state,
    required this.city,
    required this.locality,
    required this.password,
    required this.token,
});

  //serialization: convert user objects to a map (whic is collections of key value pairs) the reason is it is an intermediate step that makes it easier to sericalize the objects to formated like json for storage or tansmission
  Map<String,dynamic> toMap(){
    return <String,dynamic>{
      "id":id,
      "fullName":fullName,
      "email":email,
      "state":state,
      "city":city,
      "locality":locality,
      "password":password,
      "token":token,
    };
  }

  //convert map to json string which directly encodes the data from the map into a json string
   String toJson()=> json.encode(toMap());


  //Deserilization : convert map to a user objects

// factory constructor takes a map and convert it into a user object, this constructor take a map<String,dynamic> and convertsin to a user object
  // ut us ysefk when you already have the data in map input
  factory User.fromMap(Map<String,dynamic> map){
    return User(
        id: map['id'] as String? ??"",
        fullName: map['fullName'] as String? ??"",
        email: map['email']as String? ??"",
        state: map['state'] as String? ??"",
        city: map['city'] as String? ??"",
        locality: map['locality'] as String? ??"",
        password: map['password'] as String? ??"",
        token:map['token'] as String? ??" ",
    );
  }


  factory User.fromJSon(String source){
   return User.fromMap(json.decode(source) as Map<String,dynamic>);
  }
}