import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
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
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        toolbarHeight: 18,
        backgroundColor: const Color.fromARGB(255, 212, 136, 21),
      ),
      body: Column( children: [
        Container(
          height: 450,
          width: 540,
          child: Image.asset('assets/register.png',
          fit:BoxFit.fill)
        ),
        SizedBox( height: 20,),
        Container(child: Text('Create New Account', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 30),),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 20,),
            Container(
              height: 35,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: nameController,
                decoration:InputDecoration(
                hintText:'Full Name',
                prefixIcon: Icon(Icons.person_outline),
              ),)
            ),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: emailController,
                decoration:InputDecoration(
                hintText:'Enter your email',
                prefixIcon: Icon(Icons.attach_email_outlined),
              ),)
            ),
            SizedBox(height: 10,),
            Container(
              height: 40,
              margin: EdgeInsets.only(left:15,right:15),
              child:TextField(controller: passwordController,
                decoration:InputDecoration(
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