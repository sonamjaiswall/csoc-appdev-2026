import 'package:flutter/material.dart';
import 'package:foodhub/screens/orders.dart';
import 'package:foodhub/screens/edit.dart';
import 'package:foodhub/screens/fav.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';
import 'dart:io';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}
class _ProfileScreenState extends State<ProfileScreen> {
  File? image;
  final picker = ImagePicker();
  String name = '';
  String email = '';
  String theme= 'Dark';
  @override
  void initState() {
    super.initState();
    getUser();  
    getImage();
  }
  Future<void> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');  
    final res = await http.get(
      Uri.parse('http://127.0.0.1:8000/api/me?token=$token'),
    );
    final body = jsonDecode(res.body);
    setState(() {
      name = body['name'];
      email = body['email'];
    });
  }
  Future<void> getImage() async {
    final prefs= await SharedPreferences.getInstance();
    String? path= prefs.getString("image");
    if (path !=null) {
      File file= File(path);
      if (await file.exists()) {
        setState((){
          image= file;
        });
      } else{prefs.remove("image");}
    }
  }
  Future<void> pickImage() async {
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      image = File(picked.path);
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("image", picked.path);
      setState(() {});
    }
  }
  Future<void> refreshPage() async {
    await getUser();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: (){Navigator.pushNamed(context,'/home');},
        icon: const Icon(Icons.arrow_back_ios),),
        backgroundColor: Colors.white,
      ),
      body: RefreshIndicator(onRefresh: refreshPage,child: ListView ( children: [
        GestureDetector(onTap: pickImage,
          child: CircleAvatar(
          radius: 70,
          child: image==null?Icon(Icons.person,size: 55):null,
          backgroundImage: image!=null ? FileImage(image!):null,
          backgroundColor: Colors.orange.shade100,
          foregroundColor: Colors.black87,
        ),),
        Column(
          children: [
          Padding(padding: EdgeInsetsGeometry.all(10)),
            SizedBox(width: 10,),
            Container(
              alignment: Alignment.center,
              padding: EdgeInsets.all(8),
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16)),
              child:Text('$name ',style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold))
            ),
            Container(
              padding: EdgeInsets.all(8),
              alignment: Alignment.center,
              height: 40,
              width: double.infinity,
              margin: EdgeInsets.only(left:15,right:15),
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16)),
              child:Text('$email ',style: TextStyle(fontSize: 18)),
            ),
            Image.asset("assets/profile.png"),
            SizedBox(height:30),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Edit Profile"),
              trailing: Icon(Icons.edit),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: 
                (context)=> EditScreen(oldemail: email)));
              }
            ),
            ListTile(
              leading: Icon(Icons.palette),
              title: Text("Appearance"),
              trailing: Text('switch to $theme'),
              onTap: (){
                Navigator.pushNamed(context, '/profileD');
              }
            ),
            ListTile(
              leading: Icon(Icons.history),
              title: Text("My Orders"),
              trailing: Icon(Icons.navigate_next_outlined),
              onTap: (){
                Navigator.push(context,MaterialPageRoute(builder: 
                (context) =>OrderScreen(user_name: name)));
              },
            ),
            ListTile(
              leading: Icon(Icons.favorite_border),
              title: Text("Favorites"),
              trailing: Icon(Icons.navigate_next_outlined),
              onTap: (){
              Navigator.push(context,MaterialPageRoute(
              builder: (context) => FavScreen(user_name: name)));
            },
            ),
            SizedBox(height: 50,),
            Container(
              margin: EdgeInsets.only(left:15,right:15),
              height: 50,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){
                Navigator.pushNamed(context, '/');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:Colors.orange,
                ),
                child:Text('LOGOUT',style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white,fontSize: 18),),),
            ),
            ],
          )
        ],
      ),
    ));
  }
}