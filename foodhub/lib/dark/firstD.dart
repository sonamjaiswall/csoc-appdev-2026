import 'package:flutter/material.dart';

class FirstDark extends StatelessWidget {
  const FirstDark({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 27, 26, 26),
      body:Column(
        children: [
          SizedBox(height: 60,),
          Container(
            height:650,
            width: double.infinity,
            color: const Color.fromARGB(255, 27, 26, 26),
            child: Image.asset('assets/firstd.png',
              fit:BoxFit.fill)
          ),
          SizedBox(height: 11,),
          Container(
            width: double.infinity,
            color: const Color.fromARGB(255, 27, 26, 26),
            padding: EdgeInsets.all(15),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/loginD');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 211, 109, 30),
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
            color: const Color.fromARGB(255, 27, 26, 26),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/registerD');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 211, 109, 30),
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