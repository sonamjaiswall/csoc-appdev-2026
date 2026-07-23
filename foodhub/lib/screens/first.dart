import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:Column(
        children: [
          SizedBox(height: 70,),
          Container(
            height:650,
            width: double.infinity,
            color: Colors.white,
            child: Image.asset('assets/first.png',
              fit:BoxFit.fill)
          ),
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.all(15),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text('Login',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(right:15,left:15,bottom:15),
            color: Colors.white,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: Text('Sign Up',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),)
        ],)
    );
  }
}