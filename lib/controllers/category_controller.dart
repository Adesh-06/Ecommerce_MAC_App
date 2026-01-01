import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import '../global_variables.dart';
import '../models/category.dart';

class CategoryController {
  // load the uploaded category
  Future<List<Category>> loadCategories() async{
    try{
      http.Response response=await http.get(Uri.parse('$uri/api/categories'),
          headers:<String,String> {
            "Content-Type":'application/json; charset=UTF-8'
          }
      );
      print(response.body);
      if(response.statusCode==200){
        List<dynamic> data= jsonDecode(response.body);
        List<Category> categories=data.map((banner)=> Category.fromMap(banner as Map<String,dynamic>)).toList();
        return categories;
      }else{
        throw Exception('Faied to load categories');
      }
    }catch(e){
      throw Exception('Error  :$e');
    }
  }
}
