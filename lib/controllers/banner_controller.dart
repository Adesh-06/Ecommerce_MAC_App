import 'dart:convert';
import 'package:http/http.dart' as http;

import '../global_variables.dart';
import '../models/banner.dart';

class BannerController{

  //fetch banners
  Future<List<BannerModel>> loadBanners ()async{
    try{
      http.Response response=await http.get(Uri.parse('$uri/api/banner'),
          headers:<String,String> {
            "Content-Type":'application/json; charset=UTF-8'
          }
      );
      print(response.body);
      if(response.statusCode==200){
        List<dynamic> data= jsonDecode(response.body);
        List<BannerModel> banners=data.map((banner)=> BannerModel.fromMap(banner as Map<String,dynamic>)).toList();
        return banners;
      }else{
        throw Exception('Faied to load b anners');
      }
    }catch(e){
      throw Exception('Erroe  :$e');
    }
  }

}