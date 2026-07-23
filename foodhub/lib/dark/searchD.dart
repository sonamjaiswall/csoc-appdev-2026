import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:foodhub/screens/restaurant.dart';
import '../widgets/listD.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class SearchDark extends StatefulWidget {
  final String searched;
  const SearchDark({required this.searched, super.key});

  @override
  State<SearchDark> createState() => _SearchDarkState();
}

class _SearchDarkState extends State<SearchDark> {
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 28, 27, 27),
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 30, 29, 29),
      foregroundColor: Colors.white),
      body: (Search_list.isNotEmpty)?Column(children:[Padding(
            padding: EdgeInsets.only(left: 16, bottom: 6),
            child: Text(
              'Search Results',
              style: TextStyle(
                fontSize: 18,
                color: Colors.white,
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
                      builder: (context) => RestaurantScreen(user_name: username,restaurant_id: Search_list[index]['_id']),
                    ));
                });
              },
      ))]):Center(child: Image.asset('assets/searchD.png'))
    );
  }
}
  