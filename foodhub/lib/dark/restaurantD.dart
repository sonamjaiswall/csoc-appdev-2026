import 'package:flutter/material.dart';
import 'package:foodhub/dark/cartD.dart';
import '../widgets/menuD.dart';
import '../widgets/loadD.dart';
import 'package:foodhub/models/menu.dart';
import 'package:foodhub/service.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RestaurantDark extends StatefulWidget {
  final String restaurant_id;
  final String user_name;
  const RestaurantDark({required this.user_name,required this.restaurant_id,super.key});

  @override
  State<RestaurantDark> createState()=> _RestaurantDarkState();
}

class _RestaurantDarkState extends State<RestaurantDark> {
  List<mnu>? Menus;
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
  Future<void> addFav() async {
    final res = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/favorites'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"name":widget.user_name,"id":widget.restaurant_id}),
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
        "id": widget.restaurant_id,
        "name": widget.user_name,}),);
      final body= jsonDecode(res.body);
    if (res.statusCode == 200) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(body["message"])));
      });}
  }
  getMenu() async{
    Menus= await MenuService().getMenu(widget.restaurant_id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 29, 28, 28),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 27, 26, 26),
        foregroundColor: const Color.fromARGB(255, 254, 189, 104),
        title: Text('CraveDelivery',
        style: TextStyle(fontWeight: FontWeight.bold),
        ),),
      body: Column(
        children: [ Expanded(
            child: ListView(
              children: [Padding(padding: EdgeInsetsGeometry.symmetric(horizontal: 25),child:
              Text(isloading?Menus![0].restname:'...',
              style: TextStyle(fontSize: 44,fontWeight: FontWeight.bold,color: Colors.white)),),
                 Container(
                  height: 129,
                  width: double.infinity,
                  color: const Color.fromARGB(255, 27, 26, 26),
                  child: Image.asset("assets/dark.png"),),
                SizedBox(height:10),
                Padding(padding: EdgeInsetsGeometry.symmetric(horizontal:12),child:Card(
                  color: const Color.fromARGB(255, 34, 34, 34),
                  child: Row(children: [SizedBox(width: 20,),Text("Favorites",
                style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
                Spacer(),IconButton(onPressed:(){addFav();},icon:Icon(Icons.favorite,color: Colors.red,size: 18,)),
                IconButton(onPressed: (){deleteFav();}, icon: Icon(Icons.remove,size:18,color:Colors.white,))]),),),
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
                      color: Colors.white
                    ),
                  ),
                ),
                isloading ? ListView.builder(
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
                            });}
                          );
                        },
                    ): ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 3, 
                        itemBuilder: (context, index) => MenuLoad(),),
                SizedBox(height: 8),
              ],
            )
          ),
          Container(
            width: double.infinity,
            color: const Color.fromARGB(137, 41, 41, 41),
            padding: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) => CartDark(cartItems: cartItems),
              ));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 218, 119, 43),
                foregroundColor: const Color.fromARGB(255, 22, 22, 22),
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text(
                'View Basket (${quantity.toInt()})',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white )),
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
        color: isSelected ? const Color.fromARGB(255, 247, 179, 77) : const Color.fromARGB(221, 41, 41, 41),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color.fromARGB(255, 254, 192, 99) : const Color.fromARGB(221, 37, 37, 37),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.black87 : Colors.white70,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}