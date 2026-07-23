import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditScreen extends StatefulWidget {
  final String oldemail;
  const EditScreen({required this.oldemail,super.key});

  @override
  State<EditScreen> createState() => _EditScreenState();
}
class _EditScreenState extends State<EditScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();

  Future<void> editUser(String oldemail) async {
    await http.put(
      Uri.parse('http://127.0.0.1:8000/api/me/edit/${oldemail}'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        'name': nameController.text,
        'email': emailController.text,})
    );
    Navigator.pop(context);
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Column( children: [
        Container(
          height: 310,
          width: 540,
          child: Image.asset('assets/login.png',
          fit:BoxFit.fill)
        ),
        SizedBox( height: 20,),
        Container(child: Text('EDIT PROFILE', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 38),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 50,),
            Container(
              padding: EdgeInsets.all(8),
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: nameController,decoration:InputDecoration(hintText:'Enter Name'))
            ),
            SizedBox(height: 10,),
            Container(
              padding: EdgeInsets.all(8),
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController,decoration:InputDecoration(hintText:'Enter email'),)
            ),
            SizedBox(height:30),
            Container(
              margin: EdgeInsets.only(left:15,right:15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){editUser(widget.oldemail);},
                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.orange,
                ),
                child:Text('SAVE CHANGES',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 18),),),
            ),
            ],
          )
        ],
      ),
    );
  }
}