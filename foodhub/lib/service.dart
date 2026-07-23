import 'package:foodhub/models/list.dart';
import 'package:foodhub/models/menu.dart';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';

var _uri="http://127.0.0.1:8000";

class ApiService {
  Future<List<lst>?> getLsts() async{
    var box = Hive.box("foodhub");
    try {final response = await http.get(Uri.parse(_uri+'/api/restaurants'));
        final jsonData = jsonDecode(response.body);
        box.put("restaurants", jsonData);
        return (jsonData as List).map((e) => lst.fromJson(e)).toList();
    }catch (e) {
      final cache = box.get("restaurants", defaultValue: []);
      return (cache as List).map((e) => lst.fromJson(e)).toList();
    }
  }
}

class MenuService {
  Future<List<mnu>?> getMenu(String restaurant_id) async {
    var box = Hive.box("foodhub");
    try {final response = await http.get(
      Uri.parse(_uri + '/api/restaurants/$restaurant_id/menu'),);
        final jsonData = jsonDecode(response.body);
      box.put("menu_$restaurant_id", jsonData);
      return (jsonData as List)
          .map((e) => mnu.fromJson(e))
          .toList();
    } catch (e) {
      final cache = box.get("menu_$restaurant_id", defaultValue: []);
      return (cache as List).map((e) => mnu.fromJson(e)).toList();
    }
  }
}