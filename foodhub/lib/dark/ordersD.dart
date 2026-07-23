import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:foodhub/widgets/loadD.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class OrderScreen extends StatefulWidget {
  final String user_name;
  const OrderScreen({required this.user_name, super.key});
  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  List orders=[];
  bool isLoaded = false;
  bool gotOrders= false;

  Future<void> getOrders(String username) async {
    var box = Hive.box("foodhub");
    try {
      final res = await http.get(Uri.parse('http://127.0.0.1:8000/api/$username/orders'),);
      orders = jsonDecode(res.body);
      box.put("orders_$username", orders);
    } catch (e) {
      orders = box.get("orders_$username", defaultValue: []);}
    setState(() {
      gotOrders = orders.isNotEmpty;
    });
  }

  @override
  void initState() {
    Future.delayed(const Duration(seconds: 2),(){
      setState(() {
        isLoaded=true;
      });
    });
    super.initState();
    getOrders(widget.user_name);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color.fromARGB(255, 28, 28, 27),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 27, 26, 26),
        title: Text('Orders', style: TextStyle(fontSize: 22, color: Colors.deepOrange.shade600,fontWeight: FontWeight.bold),),
      ),
      body: gotOrders?  (isLoaded
          ? ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                return Card(
                  color: const Color.fromARGB(255, 59, 59, 59),
                  margin: EdgeInsets.all(10),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Items:', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
                        Card(
                          color: const Color.fromARGB(255, 63, 63, 63),
                          child:ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.all(10),
                            itemCount: orders[index]["det"]["items"].length,
                            itemBuilder: (context, itemIndex){
                              return Row(children: [
                               Text(orders[index]["det"]["items"][itemIndex]["name"],style:TextStyle(color: Colors.white)),
                               Spacer(),
                               Text('\$${orders[index]["det"]["items"][itemIndex]["price"]} (${orders[index]["det"]["items"][itemIndex]["quantity"]})',
                               style:TextStyle(color: Colors.white)),
                               ]);
                            },
                          )),
                        Text('Total Cost: \$${orders[index]["det"]["total"]}', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
                        Text('Status: ${orders[index]["det"]["status"]}', style: TextStyle(color: Colors.green)),
                      ],
                    ),
                ),);
              },
            )
          :ListView.builder(itemCount: 4,
            itemBuilder: (context, index) => OrderLoad(),))
        :Center(child:Image.asset("assets/ordersD.png"))
    );
  }
}
