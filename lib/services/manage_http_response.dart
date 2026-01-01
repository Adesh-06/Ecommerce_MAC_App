import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
void manageHttpResponse({
  required http.Response response, // http response from request
  required BuildContext context, // the context is to show snackbar
  required VoidCallback onSuccess,  // the callback to execute on a successful response
}){
  // switch statements to handle different https status codes
   switch(response.statusCode){
     case 200: // successfull request
       onSuccess();
       break;
     case 400:
       // indicate bad request
       showSnackBar(context,json.decode(response.body)['msg']);
       break;
     case 500:
       // indicates server error
       showSnackBar(context, json.decode(response.body)['error']);
       break;
     case 201:
       // a resource was created successfully
       onSuccess();
       break;
   }
 }

 void showSnackBar(BuildContext context,String title){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(title)));
 }