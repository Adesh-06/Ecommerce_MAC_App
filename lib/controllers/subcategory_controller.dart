
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mac_store_app/models/subcategory.dart';
import '../global_variables.dart';

class SubCategoryController {
  Future<List<Subcategory>> getSubCategoriesByCategoryName(String categoryName) async {
    try {
      final url = Uri.parse("$uri/api/category/$categoryName/subcategories");
      print("Fetching subcategories from: $url");

      http.Response response = await http.get(
        url,
        headers: <String, String>{
          "Content-Type": "application/json; charset=utf-8",
        },
      );

      print("Status: ${response.statusCode}");
      print("Response: ${response.body}");

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);

        List<dynamic> data;
        if (decoded is Map && decoded.containsKey('subcategories')) {
          data = decoded['subcategories'];
        } else if (decoded is List) {
          data = decoded;
        } else {
          data = [];
        }

        if (data.isNotEmpty) {
          final subcategories = data
              .map((subcategory) => Subcategory.fromMap(subcategory))
              .toList();
          print("Fetched ${subcategories.length} subcategories");
          return subcategories;
        } else {
          print("No subcategories found in response");
          return [];
        }
      } else if (response.statusCode == 404) {
        print('Subcategories not found (404)');
        return [];
      } else {
        print('Failed to fetch subcategories, status: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Error fetching subcategories: $e');
      return [];
    }
  }
}
