import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mac_store_app/models/user.dart';
import 'package:http/http.dart' as http;
import 'package:mac_store_app/provider/user_provider.dart';
import 'package:mac_store_app/services/manage_http_response.dart';
import 'package:mac_store_app/views/screens/authentication_screens/login_screen.dart';
import 'package:mac_store_app/views/screens/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../global_variables.dart';

final providerContainer=ProviderContainer();
class AuthController{
  Future<void> singUpUSers({
    required context,
    required String email,
    required String fullName,
    required String password,
  }) async{
    try{
     User user=User(
          id: '',
          fullName: fullName,
          email: email,
          state: '',
          city: '',
          locality: '',
          password: password,
          token:'',
      );
    http.Response response=await http.post(Uri.parse('$uri/api/signup'),
       body:user.toJson(),
       headers:<String,String> {
          "Content-Type":"application/json; charset=UTF-8",
       }
     );
    manageHttpResponse(response: response, context: context, onSuccess: (){
      Navigator.push(context, MaterialPageRoute(builder: (context)=> LoginScreen()));
      showSnackBar(context, 'Accounts  has been created for you');
    });
    }catch(e){
      print("Error : $e");
    }
  }

  Future<void> singInUsers({
    required context,
    required String email,
    required String password
  }) async{
     try {
       http.Response response=await http.post(Uri.parse('$uri/api/signin'),
           body: jsonEncode({
             'email': email,
             'password': password,
           }),
           headers: <String, String>{
             "Content-Type": "application/json; charset=UTF-8",
           }
       );

       manageHttpResponse(response: response, context: context, onSuccess: () async{

         // access shared prefrences for token and user data storage
         SharedPreferences preferences=await SharedPreferences.getInstance();

         // extract the authnetication token from the response body
         String token=jsonDecode(response.body)['token'];

         //store the auh-token to the securely in shared prefrences
         await preferences.setString('auth_token', token);

         // encode the user data recivexd from
         final userJson=jsonEncode(jsonDecode(response.body)['user']);

         //update the application state with the user data using Riverpod
         providerContainer.read(userProvider.notifier).setUser(userJson);
         // store the data in shardPreference for future use
         await preferences.setString('user', userJson);

         Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> MainScreen()));
          showSnackBar(context,"Logged in ");
       });
     }catch(e){
       print("Error : $e");
     }
  }

  // signout
   Future<void> signOutUser({required context}) async{
     try{
       SharedPreferences preferences= await SharedPreferences.getInstance();
       // clear the token and user from sharedPrefernce
       await preferences.remove('auth_token');
       await preferences.remove('user');

       // clear the user state
       providerContainer.read(userProvider.notifier).signOut();
       // navigate the user back to the login screen
       Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context){
           return  LoginScreen();
       }), (route)=> false);
       showSnackBar(context, 'SingOut successfully !');
     }catch(e){
        showSnackBar(context, 'error signing out');
     }
   }
}