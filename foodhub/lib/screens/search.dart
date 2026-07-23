import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodhub/screens/restaurant.dart';
import '../widgets/list.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchScreen extends StatefulWidget {
  final String searched;
  const SearchScreen({required this.searched, super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  List Search_list=[];
  String username='';
  Future<void> searchRest(String search) async {
    final res = await http.get(
      Uri.parse('http://127.0.0.1:8000/api/restaurants/search?whatever=$search'),
    );
    setState(() {
      Search_list=jsonDecode(res.body);
    });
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
  @override
  void initState (){
    super.initState();
    getUser();
    searchRest(widget.searched);
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: (Search_list.isNotEmpty) ?Colors.grey.shade50:Colors.white,
      appBar: AppBar(backgroundColor: Colors.white,),
      body: (Search_list.isNotEmpty) ?Column(children:[
                Padding(
            padding: EdgeInsets.only(left: 16, bottom: 6),
            child: Text(
              'Search Results ',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),SizedBox(height: 10,),
            Expanded(child:ListView.builder(
              itemCount: Search_list.length,
              itemBuilder: (context, index) {
                return RestaurantCard(
                  img: Search_list[index]["img"],
                  name: Search_list[index]["name"],
                  cuisine: Search_list[index]['cuisine'],
                  rating: Search_list[index]['rating'],
                  time: Search_list[index]['time'],
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => RestaurantScreen(user_name: username,restaurant_id: Search_list[index]["_id"]),
                    ));
                });
              },
      ))]):Center(child: Image.asset('assets/search.png'))
    );
  }
}
  
  
