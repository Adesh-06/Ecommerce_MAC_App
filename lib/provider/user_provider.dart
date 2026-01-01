import 'package:flutter_riverpod/legacy.dart';
import 'package:mac_store_app/models/user.dart';

class UserProvider extends StateNotifier<User?>{
  // constructor initializing with default user object
  // purpose manage the state of the user object allowing updates
  // UserProvider(): super(
  //     User(id: '',
  //         fullName: '',
  //         email: '',
  //         state: '',
  //         city: '',
  //         locality: '',
  //         password:'',
  //         token: '')
  // );

  UserProvider() : super(null);

  // getter method to extract the value from an object
  User? get user=> state;

  // method to set user state from json
  // purpose :updates the user state base on json string represntation of user object

  void setUser(String userJson){
    state=User.fromJSon(userJson);
  }

  // Method to clear user state
  void signOut(){
    state=null;
  }
}

//make the data accesible within the application
final userProvider=StateNotifierProvider<UserProvider,User?>((ref) => UserProvider());