import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CartDark extends StatefulWidget {
  final List cartItems;
  const CartDark({required this.cartItems, super.key});

  @override
  State<CartDark> createState() => _CartDarkState();
}

class _CartDarkState extends State<CartDark> {
  String user_name = '';
  bool isitnotempty= false;
  @override
  void initState() {
    super.initState();
    getUser();
  }

  Future<void> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');  
    final res = await http.get(
      Uri.parse('http://127.0.0.1:8000/api/me?token=$token'),
    );
    final body = jsonDecode(res.body);
    setState(() {
      user_name = body['name'];
    });
  }

  Future<void> placeOrder() async {
    double subtotal = 0;
    for (var item in widget.cartItems) {
      subtotal += ((double.parse(item['price'].toString()))*(double.parse(item['quantity'].toString())));
    }
    double tax = subtotal * 0.05;
    double delivery = 2.00;
    String total = (subtotal + tax + delivery -5).toStringAsFixed(2);
    final res = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/orders'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({"name":user_name,"det":{"items": widget.cartItems, "total": total, "status": "Placed"}}),
    );
    final body = jsonDecode(res.body);
    if (body['message'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Order placed!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    if(widget.cartItems.isNotEmpty) isitnotempty=true;
    double subtotal = 0;
    for (var item in widget.cartItems) {
      subtotal += ((double.parse(item['price'].toString()))*(double.parse(item['quantity'].toString())));
    }
    double tax = subtotal * 0.05;
    double delivery = 2.00;
    double total = subtotal + tax + delivery-5;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 26, 25, 25),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 27, 26, 26),
        leading: BackButton(color: Colors.white),
        title: Text('Your Cart', style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
      ),
      body:  isitnotempty? Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                Text('Order Items', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white)),
                SizedBox(height: 10),
                for (var item in widget.cartItems)
                  Column(children:[Card(
                    color: const Color.fromARGB(255, 53, 53, 53),
                    child: ListTile(
                      leading: Icon(Icons.fastfood, color: Colors.orangeAccent,size:32),
                      title: Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
                      subtitle: Row(children: [
                        IconButton(onPressed: (){
                          setState(() {
                            item['quantity']-=1;
                            if(item['quantity']==0){
                              widget.cartItems.remove(item);
                            }
                            if(widget.cartItems.length==0){
                              isitnotempty=false;
                            }
                          });
                        }, icon: Text('-',style:TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white70))),
                        Text('${item["quantity"]}',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14,color: Colors.white70),),
                        IconButton(onPressed: (){
                          setState(() {
                            item['quantity']+=1;
                          });
                        }, icon: Text('+',style:TextStyle(fontSize: 14,fontWeight: FontWeight.bold,color: Colors.white70))),
                      ],),
                    trailing: Text('\$${item['price']}', style: TextStyle(color: Colors.orange,fontSize: 15,fontWeight: FontWeight.bold,)),
                    ),
                  ),SizedBox(height:7)]),
                SizedBox(height:5),
                Card(
                  color: const Color.fromARGB(255, 53, 53, 53),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[Container(child:TextField(
                      decoration: InputDecoration(
                      hintText:'APPLY COUPON',
                      hintStyle: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      prefixIcon: Icon(Icons.discount_outlined,color: Colors.orangeAccent,),
                    ),),),
                    Row(
                      children: [
                        Container(
                          width: 240,
                          height: 50,
                          alignment: Alignment.center,
                          margin: EdgeInsets.only(left: 10,top:15,bottom:5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: const Color.fromARGB(255, 90, 90, 90),
                            border:BoxBorder.all(color:const Color.fromARGB(255, 59, 59, 59))                          ),
                          child: Text('Enter the promo code here',
                        style: TextStyle( fontSize: 16,color: Colors.white70),
                        ),),
                        Spacer(),
                        Container(
                          width: 90,
                          height:50,
                          margin: EdgeInsets.only(right: 10,top:15,bottom:5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),
                          color: Colors.blueGrey,),
                          alignment: Alignment.center,
                          child: Text('Apply',
                        style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold,color: Colors.white70)),),
                      ]                      
                    ),
                    Container(
                      height: 40,
                      margin: EdgeInsets.all(10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 91, 87, 87),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Text('CRAVE2026 applied! You save \$5.00',
                      style: TextStyle(fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 255, 238, 212)),
                      ),
                    )
                    ]
                ),),
                SizedBox(height: 16,),
                    Card(
                  color:Color.fromARGB(255, 47, 47, 47),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      children: [
                        billing('Subtotal', '\$${subtotal.toStringAsFixed(2)}', false),
                        SizedBox(height: 8),
                        billing('Tax (5%)', '\$${tax.toStringAsFixed(2)}', false),
                        SizedBox(height: 8),
                        billing('Discounts', '\$5.00', false),
                        SizedBox(height: 8),
                        billing('Delivery Fee', '\$${delivery.toStringAsFixed(2)}', false),
                        Divider(height: 20),
                        billing('Total', '\$${total.toStringAsFixed(2)}', true),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            color: Color.fromARGB(255, 211, 115, 42),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: GestureDetector(
              onTap: placeOrder,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('\$${total.toStringAsFixed(2)}', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  Text('Place Order →', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ):Center(child: Image.asset('assets/cartD.png'))
    );
  }

  Widget billing(String label, String value, bool isBold) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: isBold ? Colors.white : Colors.white70)),
        Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: isBold ? Colors.white : Colors.white70)),
      ],
    );
  }
}