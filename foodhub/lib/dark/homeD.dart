import 'package:flutter/material.dart';
import 'package:foodhub/models/list.dart';
import 'package:foodhub/dark/ordersD.dart';
import 'package:foodhub/dark/favD.dart';
import 'package:foodhub/dark/restaurantD.dart';
import 'package:foodhub/service.dart';
import 'package:foodhub/dark/searchD.dart';
import '../widgets/listD.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/loadD.dart';
import 'dart:convert';

class HomeDark extends StatefulWidget {
  const HomeDark({super.key});
  @override
  State<HomeDark> createState() => _HomeDarkState();
}

class _HomeDarkState extends State<HomeDark> {
  final SearchController = TextEditingController();
  int selectedidx=0;
  List<lst>? lsts;
  List<lst>? sorted_list;
  String username='';
  late bool isLoading;
  bool sorted=false;

  List<lst> get newLsts {
  if (lsts == null) return [];
  List<lst> data = sorted ? sorted_list! : lsts!;
  if (selectedidx == 0) return data; 
  String selected = categories[selectedidx]['name'];
  return data.where((item) => item.category == selected).toList();
}
  bool isLoaded= false;

  void initState (){
    isLoading=false;
    Future.delayed(const Duration(seconds: 2),(){
      setState(() {
        isLoading=true;
      });
    });
    super.initState();
    getUser();
    getData();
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
  Future<void> sortby() async {
    final res = await http.get(
      Uri.parse('http://127.0.0.1:8000/api/restaurants/sortby'),
    );
    setState(() {
    sorted_list = (jsonDecode(res.body) as List)
        .map((e) => lst.fromJson(e))
        .toList();
      sorted=true;
    });
  }
  getData() async{
    lsts= await ApiService().getLsts();
    if(lsts!=null){
      setState((){
        isLoaded=true;
      });
    }
  }
  final List<Map<String, dynamic>> categories = const [
    {'name':'All','icon':Icons.food_bank_outlined},
    {'name':'Fast Food','icon':Icons.fastfood},
    {'name':'Healthy','icon':Icons.spa},
    {'name':'Indian','icon':Icons.rice_bowl},
    {'name':'Desserts','icon':Icons.icecream},
    {'name':'Chinese','icon':Icons.ramen_dining},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 26, 26),
      appBar: AppBar(
        leading: Text(''),
        backgroundColor: const Color.fromARGB(255, 27, 26, 26),
        foregroundColor: Colors.white,
        title: Row(
          children: [
            CircleAvatar(
              radius: 17,
              backgroundColor: const Color.fromARGB(255, 255, 201, 131),
              child: Icon(Icons.person, color: const Color.fromARGB(255, 43, 39, 39), size: 20),
            ),
            SizedBox(width: 10),
            Text(
              'CraveDelivery',
              style: TextStyle(
                color: const Color.fromARGB(255, 254, 189, 104),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Spacer(),
            Icon(Icons.notifications_outlined, color: const Color.fromARGB(255, 255, 255, 255)),
            SizedBox(width: 8),
          ],
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [Padding(
            padding: EdgeInsets.all(15),
            child: TextField(style: TextStyle(color: Colors.white),controller: SearchController,
              decoration: InputDecoration(
                hintText: 'Search for restaurants, cuisines...',
                hintStyle: TextStyle(color: Colors.white),
                suffixIcon: IconButton(onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: 
                  (context)=>SearchDark(searched: SearchController.text)));},
                  icon: Icon(Icons.search,color: Colors.white,)),
                filled: true,
                fillColor: const Color.fromARGB(255, 44, 44, 44),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.only(left: 16, bottom: 8),
            child: Text(
              'Explore Categories',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white
              ),
            ),
          ),
                SizedBox(
                  height: 100,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected=index==selectedidx;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Column(
                          children: [
                            Container(
                              width:75,
                              height:75,
                              decoration: BoxDecoration(
                                color: isSelected ? Colors.orangeAccent
                                    : const Color.fromARGB(179, 68, 68, 68),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: IconButton(
                                icon:Icon(categories[index]['icon'] as IconData),
                                color: isSelected ? const Color.fromARGB(255, 61, 61, 61) : Colors.white,
                                iconSize: 28,
                                onPressed: (){ setState(() {
                                  selectedidx=index;
                                });}),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              categories[index]['name'] as String,
                              style: const TextStyle(fontSize: 11, color: Colors.white),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
          SizedBox(height: 12),

          Padding(
            padding: EdgeInsets.only(left: 16, bottom: 6),
            child: Row(children:[Text(
              'Popular Near You',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade50
            ),),Spacer(),IconButton(onPressed: (){ sortby();},
                onLongPress: () {setState(() { sorted=false;});}, 
                icon: Icon(Icons.sort,color: (sorted?Colors.orangeAccent:Colors.grey.shade50),)),
                SizedBox(width: 6,)])
          ),
          Expanded(
            child: isLoaded ? isLoading? ListView.builder(
              itemCount: newLsts.length,
              itemBuilder: (context, index) {
                return RestaurantCard(
                  img: newLsts[index].img,
                  name: newLsts[index].name,
                  cuisine: newLsts[index].cuisine,
                  rating: newLsts[index].rating,
                  time: newLsts[index].time,
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) => RestaurantDark(user_name:username,restaurant_id: newLsts[index].rest_id),
                    ));
                  }
                );
              },
            ):ListView.builder(
                itemCount: 3,
                itemBuilder: ((context, index)=> const CardLoad())
            ): Center(child:CircularProgressIndicator())
      )],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.black87,
        selectedItemColor: Colors.orangeAccent,
        unselectedItemColor: const Color.fromARGB(255, 255, 240, 240),
        currentIndex: 0,
        onTap: (index) {
          setState(() {
            if(index==1){
              Navigator.push(context,MaterialPageRoute(
              builder: (context) => FavScreen(user_name: username)));
            }
            else if(index==2){
              Navigator.push(context,MaterialPageRoute(
              builder: (context) => OrderScreen(user_name: username)));
            }
            else if(index==3)Navigator.pushNamed(context,'/profileD');
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_border), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Orders'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}