import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}
class _LoginScreenState extends State<LoginScreen> {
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
      Navigator.pushReplacementNamed(context, '/home');
    } else {ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Login failed: ${body['error']}'),
        ),
      );}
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
        SizedBox( height: 36,),
        Container(child: Text('Sign In', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 40),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 20,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController, decoration:InputDecoration(
                hintText:'Enter your email here',
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),)
            ),
            SizedBox(height: 10,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: passwordController,decoration: InputDecoration(
                hintText:'Enter Password',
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
                  backgroundColor:Colors.orange,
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