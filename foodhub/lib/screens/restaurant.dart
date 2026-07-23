import 'package:flutter/material.dart';
import '../widgets/menu.dart';
import 'package:foodhub/models/menu.dart';
import 'package:foodhub/service.dart';
import 'package:foodhub/screens/cart.dart';
import 'package:http/http.dart' as http;
import '../widgets/load.dart';
import 'dart:convert';

class RestaurantScreen extends StatefulWidget {
  final String restaurant_id;
  final String user_name;
  const RestaurantScreen({required this.user_name,required this.restaurant_id,super.key});

  @override
  State<RestaurantScreen> createState()=> _RestaurantScreenState();
}

class _RestaurantScreenState extends State<RestaurantScreen> {
  List<mnu>? Menus;
  bool isLoaded= false;
  List cartItems = [];
  late bool isloading;
  double quantity=0;

  @override
  void initState (){
    isloading=false;
    Future.delayed(const Duration(seconds: 2),(){
      setState(() {
        isloading=true;
      });
    });
    super.initState();
    getMenu();
  }
  getMenu() async{
    Menus= await MenuService().getMenu(widget.restaurant_id);
  }
  Future<void> addFav() async {
    final res = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/favorites'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"name":widget.user_name,"rest_id":widget.restaurant_id}),
    );
    final body = jsonDecode(res.body);
    if (body['message'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(body["message"])));
    }
  }
Future<void> deleteFav() async {
    final res = await http.delete(
      Uri.parse('http://127.0.0.1:8000/api/favorites'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "rest_id": widget.restaurant_id,
        "name": widget.user_name,}),);
      final body= jsonDecode(res.body);
    if (res.statusCode == 200) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(body["message"])));
      });}
  }
  Future<void> refreshPage() async {
    await getMenu();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        toolbarHeight: 32,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Column(
        children: [ Expanded(
            child: RefreshIndicator(onRefresh: refreshPage,child: ListView(
              children: [Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 25),child:
              Text(isloading?Menus![0].restname:'...',
              style: TextStyle(fontSize: 44,fontWeight: FontWeight.bold)),),
                 Container(
                  height: 130,
                  width: double.infinity,
                  color: Colors.orange.shade300,
                  child: Image.asset("assets/profile.png"),),
                SizedBox(height:10),
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal:12),child:Card(child: Row(children: [SizedBox(width: 20,),Text("Favorites",
                style: TextStyle(color: Colors.black87,fontWeight: FontWeight.bold)),
                Spacer(),IconButton(onPressed:(){addFav();},icon:Icon(Icons.favorite,color: Colors.red,size: 18,)),
                IconButton(onPressed: (){deleteFav();}, icon: Icon(Icons.remove,size:18))]),),),
                SizedBox(height:15),
                SizedBox(
                  height: 46,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      box('Recommended', true),
                      box('Burgers', false),
                      box('Steaks', false),
                      box('All Day', false),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                Padding(
                  padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Text(
                    'Recommended Items',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                isloading? ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: Menus!.length,
                        itemBuilder: (context, index) {
                          return MenuItemCard(
                            name: Menus![index].name,
                            description: Menus![index].description,
                            price: Menus![index].price,
                            onAdd: () {
                              bool found = false;
                              setState(() {
                                for (var item in cartItems) {
                                  if (item["name"] == Menus![index].name) {
                                    item["quantity"] += 1;
                                    found = true;
                                    break;
                                  }
                                }
                                if (!found) {
                                  cartItems.add({
                                    "name": Menus![index].name,
                                    "price": Menus![index].price,
                                    "quantity": 1,
                                  });
                                }
                                quantity=0;
                                for(var item in cartItems){
                                  quantity+=item['quantity'];}
                              });
                        });
                        },
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3, 
                        itemBuilder: (context, index) => MenuLoad(),),
                SizedBox(height: 8),
              ],
            ),
          ),),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => CartScreen(cartItems: cartItems),
              ));
            },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                'View Basket (${quantity.toInt()})',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),],
      ),
    );
  }

  Widget box(String label, bool isSelected) {
    return Container(
      margin: EdgeInsets.only(right: 8),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? Colors.deepOrange : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? Colors.deepOrange : Colors.grey.shade300,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
