import 'dart:convert';
List<lst> restaurantFromJson(String str) => List<lst>.from(json.decode(str).map((x) => lst.fromJson(x)));
String restaurantToJson(List<lst> data) => json.encode(data.map((x) => x.toJson()).toList());
class lst{
  lst({
    required this.img,
    required this.id,
    required this.name,
    required this.cuisine,
    required this.rating,
    required this.time,
    required this.category,
    required this.rest_id,
  });

String img;
String id;
String name;
String cuisine;
String rating;
String time;
String category;
String rest_id;

factory lst.fromJson(Map<String, dynamic> json) => lst(
  img: json["img"] ?? "",
  id: json["_id"] ?? "",
  name: json["name"] ?? "",
  cuisine: json["cuisine"] ?? "",
  rating: json["rating"] ?? "",
  time: json["time"] ?? "",
  category: json["category"]??"",
  rest_id: json["rest_id"]??"",
);

Map<String,dynamic>toJson()=>{
  "img":img,
  "_id": id,
  "name":name,
  "cuisine":cuisine,
  "rating": rating,
  "time": time,
  "category": category,
  "rest_id":rest_id,
};
}