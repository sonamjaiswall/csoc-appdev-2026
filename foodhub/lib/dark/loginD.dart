import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginDark extends StatefulWidget {
  const LoginDark({super.key});

  @override
  State<LoginDark> createState() => _LoginDarkState();
}
class _LoginDarkState extends State<LoginDark> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  Future<void> login() async {
    final res = await http.post(
      Uri.parse('http://127.0.0.1:8000/api/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': emailController.text,
        'password': passwordController.text,
      }),
    ); 
    final body = jsonDecode(res.body);
    if (body['token'] != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', body['token']); 
      Navigator.pushReplacementNamed(context, '/homeD');
    } else {ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login failed: ${body['error']}'),),
      );}
    }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 29, 28, 28),
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor:const Color.fromARGB(255, 29, 28, 28)
      ),
      body: Column( children: [
        Container(
          height: 310,
          width: 540,
          child: Image.asset('assets/logind.png',
          fit:BoxFit.fill)
        ),
        SizedBox( height: 36,),
        Container(child: Text('Sign In', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40,color: Colors.white),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 20,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController,style: TextStyle(color: Colors.white), decoration:InputDecoration(
                hintText:'Enter your email here',hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIconColor: Colors.grey.shade500,
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),)
            ),
            SizedBox(height: 10,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: passwordController,style: TextStyle(color: Colors.white),decoration: InputDecoration(
                hintText:'Enter Password',hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIconColor: Colors.grey.shade500,
                suffixIconColor: Colors.grey.shade500,
                prefixIcon: Icon(Icons.lock_outline),
                suffixIcon: Icon(Icons.remove_red_eye_outlined)
              ),)
            ),
            SizedBox(height:30),
            Container(
              margin: EdgeInsets.only(left:15,right:15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 211, 109, 30),
                ),
                child:Text('Continue',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 18),),),
            ),
            ],
          )
        ],
      ),
    );
  }
}