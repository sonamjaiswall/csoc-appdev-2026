import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterDark extends StatefulWidget {
  const RegisterDark({super.key});

  @override
  State<RegisterDark> createState() => _RegisterDarkState();
}

class _RegisterDarkState extends State<RegisterDark> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> register() async {
    final res = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': nameController.text,
        'email': emailController.text,
        'password': passwordController.text,
      }),
    );
    final body = jsonDecode(res.body);

    if (body['message'] != null) {
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(body['error'])),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 29, 28, 28),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor:const Color.fromARGB(255, 29, 28, 28)
      ),
      body: Column( children:[
        Container(
          height: 300,
          width: 540,
          child: Image.asset('assets/logind.png',
          fit:BoxFit.fill)
        ),
        SizedBox( height: 30,),
        Container(child: Text('Create New Account', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color:Colors.white),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 20,),
            Container(
              height: 35,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: nameController,style: TextStyle(color: Colors.white),
                decoration:InputDecoration(
                hintText:'Full Name',hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIconColor: Colors.grey.shade500,
                prefixIcon: Icon(Icons.person_outline),
              ),)
            ),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController,style: TextStyle(color: Colors.white),
                decoration:InputDecoration(
                hintText:'Enter your email',hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIconColor: Colors.grey.shade500,
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),)
            ),
            SizedBox(height: 10,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: passwordController,style: TextStyle(color: Colors.white),
                decoration:InputDecoration(
                hintText:'Enter Password',hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIconColor: Colors.grey.shade500,
                suffixIconColor: Colors.grey.shade500,
                prefixIcon: Icon(Icons.lock_outline),
                suffixIcon: Icon(Icons.remove_red_eye_outlined)
              ),)
            ),
            SizedBox(height:32),
            Container(
              margin: EdgeInsets.only(left:15,right:15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: register,
                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.orange,
                ),
                child:Text('Register',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 18),),),
            ),
            ],
          )
        ],
      ),
    );
  }
}