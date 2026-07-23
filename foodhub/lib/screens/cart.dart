import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class CartScreen extends StatefulWidget {
  final List cartItems;
  const CartScreen({required this.cartItems, super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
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
    double total = subtotal + tax + delivery -5;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: BackButton(color: Colors.black),
        title: Text('Your Cart', style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold)),
      ),
      body:isitnotempty? Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.all(16),
              children: [
                Text('Order Items', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                for (var item in widget.cartItems)
                  Column(children:[Card(
                    child: ListTile(
                      leading: Icon(Icons.fastfood, color: Colors.orange,size:32),
                      title: Text(item['name'], style: TextStyle(fontWeight: FontWeight.bold,)),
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
                        }, icon: Text('-',style:TextStyle(fontSize: 16,fontWeight: FontWeight.bold))),
                        Text('${item["quantity"]}',style: TextStyle(fontWeight: FontWeight.bold,fontSize: 14),),
                        IconButton(onPressed: (){
                          setState(() {
                            item['quantity']+=1;
                          });
                        }, icon: Text('+',style:TextStyle(fontSize: 14,fontWeight: FontWeight.bold))),
                      ],),
                    trailing: Text('\$${item['price']}', style: TextStyle(color: Colors.deepOrange,fontSize: 15,fontWeight: FontWeight.bold)),
                    ),
                  ),SizedBox(height:7)]),
                SizedBox(height:5),
                Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:[Container(child:TextField(
                      decoration: InputDecoration(
                      hintText:'APPLY COUPON',
                      hintStyle: TextStyle(fontWeight: FontWeight.bold),
                      prefixIcon: Icon(Icons.discount_outlined,color: const Color.fromARGB(255, 181, 71, 37),),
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
                            color: const Color.fromARGB(255, 241, 241, 241),
                            border:BoxBorder.all(color:Color.fromARGB(255, 216, 187, 181))                          ),
                          child: Text('Enter the promo code here',
                        style: TextStyle( fontSize: 16,color: const Color.fromARGB(255, 180, 148, 131)),
                        ),),
                        Spacer(),
                        Container(
                          width: 90,
                          height:50,
                          margin: EdgeInsets.only(right: 10,top:15,bottom:5),
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14),
                          color: const Color.fromARGB(255, 215, 229, 243)),
                          alignment: Alignment.center,
                          child: Text('Apply',
                        style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold)),),
                      ]                      
                    ),
                    Container(
                      height: 40,
                      margin: EdgeInsets.all(10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 242, 224, 210),
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: Text('CRAVE2026 applied! You save \$5.00',
                      style: TextStyle(fontWeight: FontWeight.bold,color: const Color.fromARGB(255, 149, 89, 69)),
                      ),
                    )
                    ]
                ),),
                SizedBox(height: 16),
                Card(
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
            color: Colors.deepOrange,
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
      ):Center(child: Image.asset('assets/cart.png')),
    );
  }

  Widget billing(String label, String value, bool isBold) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: isBold ? Colors.black : Colors.grey.shade600)),
        Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, color: isBold ? Colors.black : Colors.grey.shade600)),
      ],
    );
  }
}