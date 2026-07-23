import 'package:flutter/material.dart';
import 'package:foodhub/screens/home.dart';
import 'package:foodhub/dark/homeD.dart';
import 'package:foodhub/screens/first.dart';
import 'package:foodhub/dark/firstD.dart';
import 'package:foodhub/screens/login.dart';
import 'package:foodhub/dark/loginD.dart';
import 'package:foodhub/screens/register.dart';
import 'package:foodhub/dark/registerD.dart';
import 'package:foodhub/screens/profile.dart';
import 'package:foodhub/dark/profileD.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  await Hive.openBox("foodhub");

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => FirstScreen(),
        '/firstD': (context) => FirstDark(),
        '/login':(context) => LoginScreen(),
        '/loginD':(context) => LoginDark(),
        '/register': (context) => RegisterScreen(),
        '/registerD': (context) => RegisterDark(),
        '/home': (context) => HomeScreen(),
        '/homeD': (context) => HomeDark(),
        '/profile': (context) => ProfileScreen(),
        '/profileD': (context) => ProfileDark(),
      },
    );
  }
}