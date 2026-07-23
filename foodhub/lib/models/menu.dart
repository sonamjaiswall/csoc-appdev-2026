import 'dart:convert';
List<mnu> restaurantFromJson(String str) => List<mnu>.from(json.decode(str).map((x) => mnu.fromJson(x)));
String restaurantToJson(List<mnu> data) => json.encode(data.map((x) => x.toJson()).toList());
class mnu{
  mnu({
    required this.name,
    required this.description,
    required this.price,
    required this.restaurant_id,
    required this.restname,
  });

String name;
String description;
String price;
String restaurant_id;
String restname;

factory mnu.fromJson(Map<String, dynamic> json) => mnu(
  name: json["name"] ?? "",
  description: json["description"] ?? "",
  price: json["price"] ?? "",
  restaurant_id: json["restaurant_id"] ?? "",
  restname: json["restname"]??"",
);

Map<String,dynamic>toJson()=>{
  "name":name,
  "description":description,
  "price": price,
  "restaurant_id": restaurant_id,
  "restname":restname,
};
}