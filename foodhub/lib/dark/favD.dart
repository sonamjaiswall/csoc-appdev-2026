import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodhub/dark/restaurantD.dart';
import '../widgets/listD.dart';
import '../widgets/loadD.dart';
import 'dart:convert';

class FavScreen extends StatefulWidget {
  final String user_name;
  const FavScreen({required this.user_name,super.key});
  @override
  State<FavScreen> createState() => _FavScreenState();
}

class _FavScreenState extends State<FavScreen> {
  List fav=[];
  int selectedidx=0;
  String username='';
  bool isLoaded= false;
  bool havefav=false;
  @override
  void initState (){
    Future.delayed(const Duration(seconds: 2),(){
      setState(() {
        isLoaded=true;
      });
    });
    super.initState();
    getUser();
    getFav(widget.user_name);
  }

  Future<void> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');  
    final res = await http.get(
      Uri.parse('http://127.0.0.1:8000/api/me?token=$token'),
    );
    final body = jsonDecode(res.body);
    setState(() {
      username = body['name'];
    });
  }
  Future<void> getFav(String username) async {
    var box = Hive.box("foodhub");
    try {final res = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/$username/favorites'),);
      fav = jsonDecode(res.body);
      box.put("favorites_$username", fav);
    } catch (e) {
      fav = box.get("favorites_$username", defaultValue: []);}
    setState(() {
      havefav = fav.isNotEmpty;
    });
  }
  Future<void> refreshPage() async {
    await getFav(username);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 26, 25, 25),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor:const Color.fromARGB(255, 27, 26, 26),
        title:Text('My Favorites', style: TextStyle(
                color: Colors.orangeAccent,
                fontWeight: FontWeight.bold,
                fontSize: 25,
              ),
            ),
      ),
      body: havefav? isLoaded ? RefreshIndicator(onRefresh: refreshPage,child: ListView.builder(
              itemCount: fav.length,
              itemBuilder: (context, index) {
                return Column(children: [SizedBox(height: 13,),RestaurantCard(
                  img: fav[index]["img"],
                  name: fav[index]['name'],
                  cuisine: fav[index]['cuisine'],
                  rating: fav[index]['rating'],
                  time: fav[index]['time'],
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => RestaurantDark(user_name:username,restaurant_id: fav[index]["rest_id"]),
                    ));
                  }
                )]);
              },
      )): ListView.builder(
                itemCount: 4,
                itemBuilder: ((context, index)=> const CardLoad())
    ):Center(child: Image.asset('assets/favD.png')),
  );}
}