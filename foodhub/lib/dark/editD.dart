import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EditDark extends StatefulWidget {
  final String oldemail;
  const EditDark({required this.oldemail,super.key});

  @override
  State<EditDark> createState() => _EditDarkState();
}
class _EditDarkState extends State<EditDark> {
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
      backgroundColor:const Color.fromARGB(255, 29, 28, 28),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 29, 28, 28),
      ),
      body: Column( children: [
        Container(
          height: 310,
          width: 540,
          child: Image.asset('assets/logind.png',
          fit:BoxFit.fill)
        ),
        SizedBox( height: 20,),
        Container(child: Text('EDIT PROFILE', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 38,color: Colors.white),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 50,),
            Container(
              padding: EdgeInsets.all(8),
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: nameController,style: TextStyle(color: Colors.white),
              decoration:InputDecoration(hintText:'Enter Name',hintStyle: TextStyle(color: Colors.grey.shade500)))
            ),
            SizedBox(height: 10,),
            Container(
              padding: EdgeInsets.all(8),
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController,style: TextStyle(color: Colors.white),
              decoration:InputDecoration(hintText:'Enter email',hintStyle: TextStyle(color: Colors.grey.shade500)),)
            ),
            SizedBox(height:30),
            Container(
              margin: EdgeInsets.only(left:15,right:15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){editUser(widget.oldemail);},
                style: ElevatedButton.styleFrom(
                  backgroundColor:const Color.fromARGB(255, 211, 109, 30),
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