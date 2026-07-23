import 'dart:convert';
List<ordr> restaurantFromJson(String str) => List<ordr>.from(json.decode(str).map((x) => ordr.fromJson(x)));
String restaurantToJson(List<ordr> data) => json.encode(data.map((x) => x.toJson()).toList());
class ordr{
  ordr({
    required this.name,
    required this.item,
  });

String name;
String item;

factory ordr.fromJson(Map<String, dynamic> json) => ordr(
  name: json["name"] ?? "",
  item: json["item"] ?? {},
);

Map<String,dynamic>toJson()=>{
  "name":name,
  "item":item,
};
}